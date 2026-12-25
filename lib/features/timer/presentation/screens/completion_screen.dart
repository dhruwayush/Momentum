import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/momentum_button.dart';
import '../../../../shared/widgets/momentum_card.dart';
import '../../../stats/presentation/providers/stats_provider.dart';
import '../providers/timer_provider.dart';

class CompletionScreen extends ConsumerWidget {
  final String taskName;
  final int durationSeconds;
  final String starterAction;

  const CompletionScreen({
    super.key,
    required this.taskName,
    required this.durationSeconds,
    required this.starterAction,
  });

  Future<void> _handleChoice(
    BuildContext context,
    WidgetRef ref, {
    required bool continued,
  }) async {
    final notifier = ref.read(timerProvider(durationSeconds).notifier);
    await notifier.recordCompletion(
      taskName: taskName,
      starterAction: starterAction,
      continued: continued,
    );
    if (context.mounted) {
      context.go(AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(statsProvider);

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
                              Text(
                                '${durationSeconds ~/ 60}-Minute Micro-Commitment Met',
                                style: AppTypography.labelMedium(color: AppColors.primary)
                                    .copyWith(fontSize: 12, fontWeight: FontWeight.w700),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Title
                        Text(
                          'You started. 🔥',
                          style: AppTypography.displayMedium(color: AppColors.textPrimary)
                              .copyWith(fontSize: 32, fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'The hardest part is already behind you.',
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
                            '$taskName • ${durationSeconds ~/ 60}:00 completed',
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
                                '${durationSeconds}s',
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
                                '${stats.totalStarts + 1} Starts',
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
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.bolt_rounded, size: 18, color: AppColors.primary),
                                const SizedBox(width: 6),
                                Text(
                                  'Session Micro-Stats',
                                  style: AppTypography.headlineSmall(color: AppColors.textPrimary)
                                      .copyWith(fontSize: 14),
                                ),
                              ],
                            ),
                            Text('Real-time', style: AppTypography.bodySmall(color: AppColors.textSecondary)),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildStatRow('Activation speed', '12 seconds'),
                        const SizedBox(height: 8),
                        _buildStatRow('First action taken', starterAction),
                        const SizedBox(height: 8),
                        _buildStatRow('Starts today', '${stats.totalStarts + 1} registered'),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppSpacing.xl),

                  // Action Buttons (Stitch)
                  MomentumButton(
                    text: 'KEEP GOING (+10:00) — FLOW MODE',
                    icon: Icons.trending_up_rounded,
                    height: 58,
                    onPressed: () => _handleChoice(context, ref, continued: true),
                  ),

                  const SizedBox(height: AppSpacing.sm),

                  MomentumButton(
                    text: 'I\'M DONE FOR NOW',
                    icon: Icons.check_rounded,
                    variant: MomentumButtonVariant.outline,
                    height: 52,
                    onPressed: () => _handleChoice(context, ref, continued: false),
                  ),
                  const SizedBox(height: 6),
                  Center(
                    child: Text(
                      'That\'s okay. You started.',
                      style: AppTypography.bodySmall(color: AppColors.textDisabled),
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTypography.bodySmall(color: AppColors.textSecondary)),
          Flexible(
            child: Text(
              value,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.bodySmall(color: AppColors.textPrimary).copyWith(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
