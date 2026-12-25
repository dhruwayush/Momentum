import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/app_providers.dart';
import '../../../../core/storage/local_storage_service.dart';
import '../../../../core/utils/string_utils.dart';
import '../../../../types/index.dart';

/// All saved sessions, newest first. Every session write goes through this
/// notifier so that history and stats update straight away.
final historySessionsProvider = StateNotifierProvider<HistoryNotifier, List<SessionRecord>>((ref) {
  final storage = ref.watch(localStorageServiceProvider);
  return HistoryNotifier(storage);
});

/// The last few different tasks, newest first.
final recentTasksProvider = Provider<List<String>>((ref) {
  final seen = <String>{};
  return [
    for (final session in ref.watch(historySessionsProvider))
      if (session.taskName.trim().isNotEmpty && seen.add(session.taskName.trim().toLowerCase()))
        session.taskName.trim(),
  ].take(5).toList();
});

class HistoryNotifier extends StateNotifier<List<SessionRecord>> {
  final LocalStorageService _storage;

  HistoryNotifier(this._storage) : super([]) {
    refresh();
  }

  void refresh() {
    state = _storage.getSessions();
  }

  SessionRecord? find(String id) {
    for (final session in state) {
      if (session.id == id) return session;
    }
    return null;
  }

  /// Saves a finished timer and returns the session's id.
  ///
  /// Pass [sessionId] when the user kept going, so the extra time is added to
  /// that session instead of counting as another start. Pass [exitReason] when
  /// they left before finishing: it still counts as a start.
  Future<String> recordTimer({
    String? sessionId,
    required String taskName,
    required String starterAction,
    required DateTime startedAt,
    required int elapsedSeconds,
    String? exitReason,
  }) async {
    final now = DateTime.now();
    final existing = sessionId == null ? null : find(sessionId);
    final id = existing?.id ?? generateId();

    await _save(
      existing?.copyWith(
            endedAt: now,
            durationSeconds: existing.durationSeconds + elapsedSeconds,
          ) ??
          SessionRecord(
            id: id,
            taskId: id,
            taskName: taskName,
            starterAction: starterAction,
            startedAt: startedAt,
            endedAt: now,
            durationSeconds: elapsedSeconds,
            continued: false,
            completed: exitReason == null,
            exitReason: exitReason,
          ),
    );
    return id;
  }

  Future<void> markContinued(String sessionId) async {
    final session = find(sessionId);
    if (session != null) await _save(session.copyWith(continued: true));
  }

  /// Deletes [session], and the step remembered for its task once no other
  /// session has that task. Returns a function that undoes it.
  Future<Future<void> Function()> delete(SessionRecord session) async {
    final task = session.taskName;
    final step = _storage.getStep(task);
    await _storage.deleteSession(session.id);
    final isLast = !_storage
        .getSessions()
        .any((other) => normalizeTask(other.taskName) == normalizeTask(task));
    if (isLast) await _storage.setStep(task, null);
    refresh();
    return () async {
      if (isLast) await _storage.setStep(task, step);
      await _save(session);
    };
  }

  Future<void> deleteAll() async {
    await _storage.deleteHistory();
    refresh();
  }

  Future<void> _save(SessionRecord session) async {
    await _storage.saveSession(session);
    refresh();
  }
}
