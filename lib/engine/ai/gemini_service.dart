import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/app_constants.dart';
import '../../types/index.dart';

/// A Gemini failure with a message that is safe to show to the user.
class GeminiException implements Exception {
  final String message;

  const GeminiException(this.message);

  @override
  String toString() => message;
}

/// Gemini AI service for generating smallest physical actions.
///
/// Calls the REST API directly, because Google's Dart SDK is deprecated and its
/// replacement needs a Firebase project instead of the user's own API key.
///
/// Returns null when no key is set and throws [GeminiException] when a request
/// fails, so callers can fall back to local rules and still report the problem.
class GeminiService {
  static const String model = 'gemini-3.8-flash';
  static const String _baseUrl =
      'https://generativelanguage.googleapis.com/v1beta/models/$model';

  final String? apiKey;
  final http.Client _client;
  final Duration timeout;

  GeminiService({
    this.apiKey,
    http.Client? client,
    this.timeout = const Duration(milliseconds: AppConstants.maxStarterGenerationMs),
  }) : _client = client ?? http.Client();

  bool get isAvailable => apiKey != null && apiKey!.trim().isNotEmpty;

  /// Checks that the key is accepted and the model exists, without generating.
  Future<void> verifyKey() async {
    await _send((headers) => _client.get(Uri.parse(_baseUrl), headers: headers));
  }

  /// Generate smallest physical starter action for an ambiguous or complex task.
  ///
  /// [turnedDown] holds steps the user did not want.
  Future<StarterAction?> generateStarter(
    String task, {
    List<String> turnedDown = const [],
  }) async {
    if (!isAvailable) return null;

    return _generateAction(
      prompt: '''
You are Momentum — a behavioral anti-procrastination engine.
Given a task the user is avoiding, identify the single SMALLEST PHYSICAL FIRST ACTION to get started in under 30 seconds.

Rules:
1. Must be physically executable right now (e.g. "Open the document", "Put on running shoes", "Type one sentence").
2. No mental load, no planning questions, no deciding.
3. Takes under 30 seconds.
4. Exactly one action, as one short sentence.

User Task: "$task"
${turnedDown.isEmpty ? '' : 'The user did not want these steps, so give a clearly different one: ${turnedDown.map((step) => '"$step"').join(', ')}'}
''',
      starterType: 'ai_starter',
      defaultSeconds: 20,
      confidence: 0.95,
    );
  }

  /// Make an action even smaller when the user is stuck.
  Future<StarterAction?> makeSmaller(String currentAction, {String task = ''}) async {
    if (!isAvailable) return null;

    return _generateAction(
      prompt: '''
The user is stuck and cannot do this action: "$currentAction".
It is their first step towards this task: "$task".
Decompose it into a ridiculously tiny, micro-physical action that takes literally 5-10 seconds.
Examples:
- "Open laptop" -> "Place hand on laptop lid"
- "Put on shoes" -> "Locate where your shoes are"
- "Write first sentence" -> "Type single letter 'T'"
''',
      starterType: 'micro_action',
      defaultSeconds: 10,
      confidence: 0.98,
    );
  }

  Future<StarterAction> _generateAction({
    required String prompt,
    required String starterType,
    required int defaultSeconds,
    required double confidence,
  }) async {
    final body = jsonEncode({
      'contents': [
        {
          'parts': [
            {'text': prompt},
          ],
        },
      ],
      'generationConfig': {
        'thinkingConfig': {'thinkingLevel': 'low'},
        'responseFormat': {
          'text': {
            'mimeType': 'APPLICATION_JSON',
            'schema': {
              'type': 'object',
              'properties': {
                'action': {'type': 'string'},
                'estimatedSeconds': {'type': 'integer'},
              },
              'required': ['action', 'estimatedSeconds'],
            },
          },
        },
      },
    });

    final response = await _send(
      (headers) => _client.post(
        Uri.parse('$_baseUrl:generateContent'),
        headers: {...headers, 'Content-Type': 'application/json'},
        body: body,
      ),
    );

    try {
      final data = jsonDecode(_responseText(response)) as Map<String, dynamic>;
      final action = (data['action'] as String).trim();
      if (action.isEmpty) throw const FormatException('Empty action');
      return StarterAction(
        action: action,
        estimatedSeconds:
            (data['estimatedSeconds'] as num?)?.round() ?? defaultSeconds,
        starterType: starterType,
        confidence: confidence,
        isFromAI: true,
      );
    } catch (_) {
      throw const GeminiException('Gemini sent a reply Momentum could not read.');
    }
  }

  /// Joins the answer text, skipping any thought summaries.
  String _responseText(http.Response response) {
    final json = jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    final candidate = (json['candidates'] as List).first as Map<String, dynamic>;
    final parts = (candidate['content'] as Map<String, dynamic>)['parts'] as List;
    return parts
        .cast<Map<String, dynamic>>()
        .where((part) => part['thought'] != true)
        .map((part) => part['text'] as String? ?? '')
        .join();
  }

  Future<http.Response> _send(
    Future<http.Response> Function(Map<String, String> headers) request,
  ) async {
    final http.Response response;
    try {
      response = await request({'x-goog-api-key': apiKey!.trim()}).timeout(timeout);
    } on TimeoutException {
      throw const GeminiException('Gemini took too long to reply.');
    } catch (_) {
      throw const GeminiException('Could not reach Gemini. Check your connection.');
    }
    if (response.statusCode != 200) {
      throw GeminiException(_describeFailure(response));
    }
    return response;
  }

  static String _describeFailure(http.Response response) {
    // A bad key comes back as a 400, so the status code alone is not enough.
    if (response.statusCode == 401 ||
        response.statusCode == 403 ||
        response.body.contains('API_KEY_INVALID')) {
      return 'Gemini rejected this API key.';
    }
    switch (response.statusCode) {
      case 404:
        return 'The Gemini model $model is not available.';
      case 429:
        return 'The Gemini usage limit for this key has been reached.';
      default:
        return 'Gemini returned an error (${response.statusCode}).';
    }
  }
}
