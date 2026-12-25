import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/app_providers.dart';
import '../../../../types/index.dart';

final historySessionsProvider = StateNotifierProvider<HistoryNotifier, List<SessionRecord>>((ref) {
  final storage = ref.watch(localStorageServiceProvider);
  return HistoryNotifier(storage);
});

class HistoryNotifier extends StateNotifier<List<SessionRecord>> {
  final dynamic _storage;

  HistoryNotifier(this._storage) : super([]) {
    refresh();
  }

  void refresh() {
    state = _storage.getSessions();
  }
}
