import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import '../storage/local_storage_service.dart';
import '../../engine/ai/gemini_service.dart';
import '../../engine/generator/starter_generator.dart';
import '../../types/index.dart';

/// Provider for LocalStorageService (initialized in main.dart)
final localStorageServiceProvider = Provider<LocalStorageService>((ref) {
  throw UnimplementedError('localStorageServiceProvider must be initialized');
});

/// HTTP client used for Gemini requests.
final httpClientProvider = Provider<http.Client>((ref) {
  final client = http.Client();
  ref.onDispose(client.close);
  return client;
});

/// The saved Gemini API key. Services that depend on it rebuild when it changes.
final geminiApiKeyProvider =
    StateNotifierProvider<GeminiApiKeyNotifier, String?>((ref) {
  return GeminiApiKeyNotifier(ref.watch(localStorageServiceProvider));
});

class GeminiApiKeyNotifier extends StateNotifier<String?> {
  final LocalStorageService _storage;

  GeminiApiKeyNotifier(this._storage) : super(_storage.getApiKey());

  Future<void> save(String key) async {
    await _storage.setApiKey(key);
    state = _storage.getApiKey();
  }
}

/// The most recent Gemini failure, or null if the last request worked.
final geminiErrorProvider = StateProvider<String?>((ref) => null);

/// Provider for GeminiService
final geminiServiceProvider = Provider<GeminiService>((ref) {
  return GeminiService(
    apiKey: ref.watch(geminiApiKeyProvider),
    client: ref.watch(httpClientProvider),
  );
});

/// Provider for StarterGenerator with optional AI fallback
final starterGeneratorProvider = Provider<StarterGenerator>((ref) {
  final gemini = ref.watch(geminiServiceProvider);
  final lastError = ref.watch(geminiErrorProvider.notifier);

  // The generator falls back to local rules; Stats shows what went wrong.
  Future<StarterAction?> attempt(Future<StarterAction?> Function() request) async {
    try {
      final action = await request();
      lastError.state = null;
      return action;
    } on GeminiException catch (e) {
      lastError.state = e.message;
      return null;
    }
  }

  return StarterGenerator(
    aiGenerator: (task, turnedDown) =>
        attempt(() => gemini.generateStarter(task, turnedDown: turnedDown)),
    aiShrinker: (action, task) => attempt(() => gemini.makeSmaller(action, task: task)),
  );
});
