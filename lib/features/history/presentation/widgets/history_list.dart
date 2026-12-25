import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/time_utils.dart';
import '../../../../shared/widgets/momentum_card.dart';
import '../../../../types/index.dart';
import '../providers/history_provider.dart';

/// Past sessions, newest first. Tapping one starts that task again.
class HistoryList extends ConsumerStatefulWidget {
  const HistoryList({super.key});

  @override
  ConsumerState<HistoryList> createState() => _HistoryListState();
}

class _HistoryListState extends ConsumerState<HistoryList> {
  static const _step = 20;
  int _shown = 5;

  Future<void> _delete(SessionRecord session) async {
    final messenger = ScaffoldMessenger.of(context);
    final history = ref.read(historySessionsProvider.notifier);
    final undo = await history.delete(session);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: const Text('Deleted'),
        action: SnackBarAction(label: 'Undo', onPressed: undo),
      ));
  }

  Future<void> _deleteAll() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surfaceContainer,
        scrollable: true,
        title: Text(
          'Delete all history?',
          style: AppTypography.headlineMedium(color: AppColors.textPrimary),
        ),
        content: Text(
          'This removes every start and remembered step. You can\'t undo it.',
          style: AppTypography.bodyMedium(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel', style: TextStyle(color: AppColors.textSecondary)),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete all', style: TextStyle(color: AppColors.stuck)),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    // An earlier "Undo" would bring one session back.
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    await ref.read(historySessionsProvider.notifier).deleteAll();
  }

  @override
  Widget build(BuildContext context) {
    final sessions = ref.watch(historySessionsProvider);
    final hidden = sessions.length - _shown;

    return MomentumCard(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.xs, AppSpacing.md, AppSpacing.xxs),
            child: Text('History', style: AppTypography.headlineSmall(color: AppColors.textPrimary)),
          ),
          if (sessions.isEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, AppSpacing.xs),
              child: Text(
                'Everything you start shows up here.',
                style: AppTypography.bodySmall(color: AppColors.textSecondary),
              ),
            ),
          for (final session in sessions.take(_shown)) _buildSession(session),
          if (hidden > 0)
            TextButton(
              onPressed: () => setState(() => _shown += _step),
              child: const Text('Show more', style: TextStyle(color: AppColors.primary)),
            ),
          if (sessions.isNotEmpty)
            TextButton(
              onPressed: _deleteAll,
              child: const Text('Delete all', style: TextStyle(color: AppColors.textSecondary)),
            ),
        ],
      ),
    );
  }

  Widget _buildSession(SessionRecord session) {
    final details = [
      timeAgo(session.startedAt),
      if (session.durationSeconds > 0) formatDuration(session.durationSeconds),
      if (session.continued) 'kept going',
    ];
    return Semantics(
      button: true,
      child: InkWell(
        onTap: () => context.push(AppRoutes.starter, extra: {'task': session.taskName}),
        child: Padding(
          padding: const EdgeInsets.only(left: AppSpacing.md, right: AppSpacing.xxs),
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        session.taskName,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.bodyMedium(color: AppColors.textPrimary)
                            .copyWith(fontWeight: FontWeight.w600),
                      ),
                      Text(
                        details.join(' • '),
                        style: AppTypography.bodySmall(color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline_rounded, size: 20, color: AppColors.textSecondary),
                tooltip: 'Delete ${session.taskName}',
                onPressed: () => _delete(session),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
