import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/time_utils.dart';
import '../../../../shared/widgets/momentum_button.dart';
import '../../../../shared/widgets/momentum_card.dart';
import '../../../../shared/widgets/spread_row.dart';
import '../../../../types/index.dart';
import '../../../history/presentation/providers/history_provider.dart';
import '../../../stats/presentation/providers/stats_provider.dart';

class CompletionScreen extends ConsumerWidget {
  /// The session that was just saved by the timer screen.
  final String sessionId;

  /// Whether the timer ran out, rather than being ended early.
  final bool reachedEnd;

  const CompletionScreen({
    super.key,
    required this.sessionId,
    required this.reachedEnd,
  });

  Future<void> _keepGoing(
    BuildContext context,
    WidgetRef ref,
    SessionRecord session,
    int seconds,
  ) async {
    await ref.read(historySessionsProvider.notifier).markContinued(session.id);
    if (!context.mounted) return;
    context.pushReplacement(
      AppRoutes.timer,
      extra: {
        'starterAction': session.starterAction,
        'taskName': session.taskName,
        'durationSeconds': seconds,
        'sessionId': session.id,
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(statsProvider);
    ref.watch(historySessionsProvider);
    final session = ref.read(historySessionsProvider.notifier).find(sessionId);

    if (session == null) {
      return Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: MomentumButton(
              text: 'Back to home',
              onPressed: () => context.go(AppRoutes.home),
            ),
          ),
        ),
      );
    }

    return PopScope(
      // The system back button goes home instead of back to the starter.
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) context.go(AppRoutes.home);
      },
      child: _buildScreen(context, ref, stats, session),
    );
  }

  Widget _buildScreen(
    BuildContext context,
    WidgetRef ref,
    MomentumStats stats,
    SessionRecord session,
  ) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: AppSpacing.xl),

                  // Hero Celebration Card (Stitch)
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: AppColors.border),
                    ),
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: Column(
                      children: [
                        // Burning Ember Medallion
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primary.withValues(alpha: 0.15),
                            border: Border.all(color: AppColors.primary, width: 2),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x35F97316),
                                blurRadius: 20,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.local_fire_department_rounded,
                            size: 44,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Micro-commitment met badge
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: AppColors.primary.withValues(alpha: 0.25)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 6,
                                height: 6,
                                decoration: const BoxDecoration(
                                  color: AppColors.primary,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  reachedEnd
                                      ? '${formatDuration(session.durationSeconds)} Micro-Commitment Met'
                                      : 'First Step Taken',
                                  style: AppTypography.labelMedium(color: AppColors.primary)
                                      .copyWith(fontSize: 12, fontWeight: FontWeight.w700),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Title
                        Text(
                          'You started. 🔥',
                          textAlign: TextAlign.center,
                          style: AppTypography.displayMedium(color: AppColors.textPrimary)
                              .copyWith(fontSize: 32, fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'The hardest part is already behind you.',
                          textAlign: TextAlign.center,
                          style: AppTypography.bodyMedium(color: AppColors.textSecondary),
                        ),

                        const SizedBox(height: 16),

                        // Task Chip
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Text(
                            '${session.taskName} • ${formatTimer(session.durationSeconds)} completed',
                            textAlign: TextAlign.center,
                            style: AppTypography.bodySmall(color: AppColors.textPrimary)
                                .copyWith(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppSpacing.md),

                  // Dual Cards (Stitch)
                  Row(
                    children: [
                      Expanded(
                        child: MomentumCard(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'MOMENTUM SPARK',
                                style: AppTypography.labelMedium(color: AppColors.secondary)
                                    .copyWith(fontSize: 10, letterSpacing: 0.8),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                formatTimer(session.durationSeconds),
                                style: AppTypography.headlineLarge(color: AppColors.textPrimary),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Inertia dissolved',
                                style: AppTypography.bodySmall(color: AppColors.primary)
                                    .copyWith(fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: MomentumCard(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'TOTAL RHYTHM',
                                style: AppTypography.labelMedium(color: AppColors.secondary)
                                    .copyWith(fontSize: 10, letterSpacing: 0.8),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                '${stats.totalStarts} ${stats.totalStarts == 1 ? 'Start' : 'Starts'}',
                                style: AppTypography.headlineLarge(color: AppColors.textPrimary),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Zero pressure',
                                style: AppTypography.bodySmall(color: AppColors.textSecondary),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.md),

                  // Session Micro-Stats (Stitch)
                  MomentumCard(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        SpreadRow(
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.bolt_rounded, size: 18, color: AppColors.primary),
                                const SizedBox(width: 6),
                                Flexible(
                                  child: Text(
                                    'Session Micro-Stats',
                                    style: AppTypography.headlineSmall(color: AppColors.textPrimary)
                                        .copyWith(fontSize: 14),
                                  ),
                                ),
                              ],
                            ),
                            Text('Real-time', style: AppTypography.bodySmall(color: AppColors.textSecondary)),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildStatRow('First action taken', session.starterAction),
                        const SizedBox(height: 8),
                        _buildStatRow('Starts today', '${stats.startsToday} registered'),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppSpacing.xl),

                  // Action Buttons (Stitch)
                  MomentumButton(
                    text: 'KEEP GOING (+10:00)',
                    icon: Icons.trending_up_rounded,
                    height: 58,
                    onPressed: () => _keepGoing(
                      context,
                      ref,
                      session,
                      AppConstants.continueTimerSeconds,
                    ),
                  ),

                  const SizedBox(height: AppSpacing.sm),

                  MomentumButton(
                    text: 'GO DEEPER (+25:00)',
                    icon: Icons.rocket_launch_rounded,
                    variant: MomentumButtonVariant.outline,
                    height: 52,
                    onPressed: () => _keepGoing(
                      context,
                      ref,
                      session,
                      AppConstants.longContinueTimerSeconds,
                    ),
                  ),

                  const SizedBox(height: AppSpacing.sm),

                  MomentumButton(
                    text: 'I\'M DONE FOR NOW',
                    icon: Icons.check_rounded,
                    variant: MomentumButtonVariant.outline,
                    height: 52,
                    onPressed: () => context.go(AppRoutes.home),
                  ),
                  const SizedBox(height: 6),
                  Center(
                    child: Text(
                      'That\'s okay. You started.',
                      style: AppTypography.bodySmall(color: AppColors.textSecondary),
                    ),
                  ),

                  const SizedBox(height: AppSpacing.xxl),
                ],
              ),
            ),
          ),
        ),
      ),
      );
  }

  Widget _buildStatRow(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(10),
      ),
      child: SpreadRow(
        children: [
          Text(label, style: AppTypography.bodySmall(color: AppColors.textSecondary)),
          Text(
            value,
            style: AppTypography.bodySmall(color: AppColors.textPrimary)
                .copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
