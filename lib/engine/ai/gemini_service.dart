import 'dart:convert';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../../types/index.dart';

/// Gemini AI service for generating smallest physical actions.
class GeminiService {
  final String? apiKey;

  GeminiService({this.apiKey});

  bool get isAvailable => apiKey != null && apiKey!.trim().isNotEmpty;

  /// Generate smallest physical starter action for an ambiguous or complex task.
  Future<StarterAction?> generateStarter(String task) async {
    if (!isAvailable) return null;

    try {
      final model = GenerativeModel(
        model: 'gemini-1.5-flash',
        apiKey: apiKey!.trim(),
        generationConfig: GenerationConfig(
          responseMimeType: 'application/json',
          temperature: 0.2,
        ),
      );

      final prompt = '''
You are Momentum — a behavioral anti-procrastination engine.
Given a task the user is avoiding, identify the single SMALLEST PHYSICAL FIRST ACTION to get started in under 30 seconds.

Rules:
1. Must be physically executable right now (e.g. "Open the document", "Put on running shoes", "Type one sentence").
2. No mental load, no planning questions, no deciding.
3. Takes under 30 seconds.
4. Exactly one action.

User Task: "$task"

Respond with JSON:
{
  "action": "<The single smallest physical action sentence>",
  "estimatedSeconds": 20,
  "starterType": "ai_starter"
}
''';

      final response = await model.generateContent([Content.text(prompt)]);
      final text = response.text;
      if (text == null || text.trim().isEmpty) return null;

      final data = jsonDecode(text) as Map<String, dynamic>;
      final action = data['action'] as String?;
      if (action == null || action.trim().isEmpty) return null;

      return StarterAction(
        action: action.trim(),
        estimatedSeconds: (data['estimatedSeconds'] as int?) ?? 20,
        starterType: (data['starterType'] as String?) ?? 'ai_starter',
        confidence: 0.95,
        isFromAI: true,
      );
    } catch (_) {
      // Fallback to local offline rules gracefully
      return null;
    }
  }

  /// Make an action even smaller when the user is stuck.
  Future<StarterAction?> makeSmaller(String currentAction) async {
    if (!isAvailable) return null;

    try {
      final model = GenerativeModel(
        model: 'gemini-1.5-flash',
        apiKey: apiKey!.trim(),
        generationConfig: GenerationConfig(
          responseMimeType: 'application/json',
          temperature: 0.2,
        ),
      );

      final prompt = '''
The user is stuck and cannot do this action: "$currentAction".
Decompose it into a ridiculously tiny, micro-physical action that takes literally 5-10 seconds.
Examples:
- "Open laptop" -> "Place hand on laptop lid"
- "Put on shoes" -> "Locate where your shoes are"
- "Write first sentence" -> "Type single letter 'T'"

Respond with JSON:
{
  "action": "<Micro action>",
  "estimatedSeconds": 10,
  "starterType": "micro_action"
}
''';

      final response = await model.generateContent([Content.text(prompt)]);
      final text = response.text;
      if (text == null || text.trim().isEmpty) return null;

      final data = jsonDecode(text) as Map<String, dynamic>;
      final action = data['action'] as String?;
      if (action == null || action.trim().isEmpty) return null;

      return StarterAction(
        action: action.trim(),
        estimatedSeconds: (data['estimatedSeconds'] as int?) ?? 10,
        starterType: 'micro_action',
        confidence: 0.98,
        isFromAI: true,
      );
    } catch (_) {
      return null;
    }
  }
}
