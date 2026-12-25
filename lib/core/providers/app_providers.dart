import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../storage/local_storage_service.dart';
import '../../engine/ai/gemini_service.dart';
import '../../engine/generator/starter_generator.dart';

/// Provider for LocalStorageService (initialized in main.dart)
final localStorageServiceProvider = Provider<LocalStorageService>((ref) {
  throw UnimplementedError('localStorageServiceProvider must be initialized');
});

/// Provider for GeminiService
final geminiServiceProvider = Provider<GeminiService>((ref) {
  final storage = ref.watch(localStorageServiceProvider);
  final apiKey = storage.getApiKey();
  return GeminiService(apiKey: apiKey);
});

/// Provider for StarterGenerator with optional AI fallback
final starterGeneratorProvider = Provider<StarterGenerator>((ref) {
  final gemini = ref.watch(geminiServiceProvider);

  return StarterGenerator(
    aiGenerator: (task, category) async {
      return await gemini.generateStarter(task);
    },
  );
});
