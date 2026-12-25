import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/services/timer_alerts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/time_utils.dart';
import '../../../../shared/widgets/countdown_ring.dart';
import '../../../../shared/widgets/momentum_button.dart';
import '../../../../shared/widgets/momentum_card.dart';
import '../../../../shared/widgets/spread_row.dart';
import '../providers/starter_provider.dart';

class StarterScreen extends ConsumerStatefulWidget {
  final String task;

  /// Timer length chosen on the home screen.
  final int initialSeconds;

  const StarterScreen({
    super.key,
    required this.task,
    this.initialSeconds = AppConstants.initialTimerSeconds,
  });

  @override
  ConsumerState<StarterScreen> createState() => _StarterScreenState();
}

class _StarterScreenState extends ConsumerState<StarterScreen> {
  late int _selectedSeconds = widget.initialSeconds;
  bool _isStarting = false;

  /// Asks about notifications before the first timer, so no time is lost on it.
  Future<void> _start(String action) async {
    if (_isStarting) return;
    _isStarting = true;
    await ref.read(timerAlertsProvider).askToNotify();
    _isStarting = false;
    if (!mounted) return;
    context.push(
      AppRoutes.timer,
      extra: {
        'starterAction': action,
        'taskName': widget.task,
        'durationSeconds': _selectedSeconds,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(starterProvider(widget.task));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary, size: 20),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Get started',
          style: AppTypography.headlineSmall(color: AppColors.textPrimary),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: state.isLoading
            ? const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(color: AppColors.primary),
                    SizedBox(height: 16),
                    Text(
                      'Finding a small first step...',
                      style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
                    ),
                  ],
                ),
              )
            : SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 520),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Label
                        Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Text(
                                'YOUR FIRST STEP',
                                style: AppTypography.labelMedium(color: AppColors.primary).copyWith(
                                  letterSpacing: 1.5,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: AppSpacing.md),

                        // Giant Physical Micro-Action Card (Stitch)
                        MomentumCard(
                          padding: const EdgeInsets.all(AppSpacing.lg),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withValues(alpha: 0.15),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.menu_book_rounded,
                                      size: 16,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Flexible(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                      decoration: BoxDecoration(
                                        color: AppColors.surfaceContainerLow,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(color: AppColors.border),
                                      ),
                                      child: Text(
                                        'Takes about ${state.currentAction?.estimatedSeconds ?? 20} seconds',
                                        style: AppTypography.labelMedium(color: AppColors.secondary)
                                            .copyWith(fontSize: 11),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: AppSpacing.md),
                              Text(
                                state.currentAction?.action ?? 'Open your materials.',
                                style: AppTypography.displayMedium(color: AppColors.textPrimary).copyWith(
                                  fontSize: 22,
                                  height: 1.35,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.md),
                              Container(
                                padding: const EdgeInsets.only(top: 10),
                                decoration: const BoxDecoration(
                                  border: Border(top: BorderSide(color: AppColors.border)),
                                ),
                                child: SpreadRow(
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(Icons.check_circle_rounded, size: 15, color: AppColors.primary),
                                        const SizedBox(width: 6),
                                        Flexible(
                                          child: Text(
                                            'Goal: just this one step',
                                            style: AppTypography.bodySmall(color: AppColors.textSecondary)
                                                .copyWith(fontWeight: FontWeight.w600),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      'No pressure to finish',
                                      style: AppTypography.bodySmall(color: AppColors.textSecondary),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: AppSpacing.lg),

                        // Central Countdown Spark Ring (Stitch)
                        Center(
                          child: Column(
                            children: [
                              CountdownRing(
                                size: 210,
                                progress: 1.0,
                                timeText: formatTimer(_selectedSeconds),
                                subtitle: 'READY',
                                ringColor: AppColors.primary,
                              ),
                              const SizedBox(height: AppSpacing.md),
                              // Micro duration selector pills
                              Wrap(
                                alignment: WrapAlignment.center,
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  _buildDurationPill('1 min', 60),
                                  _buildDurationPill('2 min', 120),
                                  _buildDurationPill('5 min', 300),
                                  _buildDurationPill('10 min', 600),
                                ],
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: AppSpacing.xl),

                        // Primary Trigger Action Area (Stitch)
                        MomentumButton(
                          text: 'START ${_selectedSeconds ~/ 60} MIN',
                          icon: Icons.play_arrow_rounded,
                          height: 58,
                          onPressed: () => _start(state.currentAction?.action ?? widget.task),
                        ),

                        const SizedBox(height: AppSpacing.sm),

                        // Secondary Low-Friction Micro Step Pivot (Stitch)
                        MomentumButton(
                          text: state.cascadeDepth == 0 ? 'Make smaller' : 'Even smaller',
                          icon: Icons.compress_rounded,
                          variant: MomentumButtonVariant.outline,
                          height: 50,
                          onPressed: state.canGoSmaller
                              ? () => ref.read(starterProvider(widget.task).notifier).makeSmaller()
                              : null,
                        ),
                        const SizedBox(height: 6),
                        Center(
                          child: Text(
                            state.canGoSmaller
                                ? 'Still feels like too much? Shrink it.'
                                : 'This is as small as it gets. You can do this one.',
                            style: AppTypography.bodySmall(color: AppColors.textSecondary),
                          ),
                        ),

                        const SizedBox(height: AppSpacing.lg),

                        // Guilt-Free Cognitive Reassurance Card (Stitch)
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainer,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withValues(alpha: 0.15),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.spa_rounded, size: 16, color: AppColors.primary),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Just ${formatDuration(_selectedSeconds)}. You can stop anytime.',
                                      style: AppTypography.headlineSmall(color: AppColors.textPrimary)
                                          .copyWith(fontSize: 14),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      'You can\'t fail at this. Even if you stop when the time is up, you did the hardest part: starting.',
                                      style: AppTypography.bodySmall(color: AppColors.textSecondary),
                                    ),
                                  ],
                                ),
                              ),
                            ],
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

  Widget _buildDurationPill(String label, int seconds) {
    final isSelected = _selectedSeconds == seconds;
    return GestureDetector(
      onTap: () => setState(() => _selectedSeconds = seconds),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
          ),
        ),
        child: Text(
          label,
          style: AppTypography.labelMedium(
            color: isSelected ? AppColors.background : AppColors.textSecondary,
          ).copyWith(fontWeight: FontWeight.w700, fontSize: 12),
        ),
      ),
    );
  }
}
