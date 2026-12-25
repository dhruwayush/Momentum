import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/providers/app_providers.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/services/timer_alerts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/time_utils.dart';
import '../../../../engine/generator/starter_generator.dart';
import '../../../../shared/widgets/countdown_ring.dart';
import '../../../../shared/widgets/momentum_button.dart';
import '../../../history/presentation/providers/history_provider.dart';
import '../providers/timer_provider.dart';

class TimerScreen extends ConsumerStatefulWidget {
  final String starterAction;
  final String taskName;
  final int durationSeconds;

  /// Set when the user kept going, so the time is added to that session.
  final String? sessionId;

  const TimerScreen({
    super.key,
    required this.starterAction,
    required this.taskName,
    this.durationSeconds = 120,
    this.sessionId,
  });

  @override
  ConsumerState<TimerScreen> createState() => _TimerScreenState();
}

/// What the user picked in the "I'm stuck" sheet.
enum _StuckChoice { tooBig, unsureWhere, overwhelmed, lowEnergy }

class _TimerScreenState extends ConsumerState<TimerScreen> {
  late String _currentAction;
  final DateTime _startedAt = DateTime.now();
  bool _isFinishing = false;
  bool _isShrinking = false;
  int _openPauses = 0;
  bool _resumeAfterPauses = false;
  late final TimerAlerts _alerts = ref.read(timerAlertsProvider);
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _currentAction = widget.starterAction;
    _alerts.keepScreenOn(true);
    // Catch up straight away after the phone was locked or the app was hidden.
    _lifecycle = AppLifecycleListener(
      onResume: () => ref.read(timerProvider(widget.durationSeconds).notifier).sync(),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _alerts.keepScreenOn(false);
    super.dispose();
  }

  Future<String> _recordTime({String? exitReason}) {
    return ref.read(historySessionsProvider.notifier).recordTimer(
          sessionId: widget.sessionId,
          taskName: widget.taskName,
          starterAction: _currentAction,
          startedAt: _startedAt,
          elapsedSeconds: ref.read(timerProvider(widget.durationSeconds)).elapsedSeconds,
          exitReason: exitReason,
        );
  }

  /// Saves the session, then shows the completion screen.
  Future<void> _finish({required bool reachedEnd}) async {
    if (_isFinishing) return;
    _isFinishing = true;
    if (reachedEnd) _alerts.finished();

    final sessionId = await _recordTime();
    if (!mounted) return;
    context.pushReplacement(
      AppRoutes.completion,
      extra: {'sessionId': sessionId, 'reachedEnd': reachedEnd},
    );
  }

  /// Goes home early. The time so far still counts, unless the timer had only
  /// just opened.
  Future<void> _leave(String exitReason) async {
    if (_isFinishing) return;
    _isFinishing = true;

    final elapsed = ref.read(timerProvider(widget.durationSeconds)).elapsedSeconds;
    if (elapsed > 0) await _recordTime(exitReason: exitReason);
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    context.go(AppRoutes.home);
    if (elapsed > 0) {
      messenger.showSnackBar(SnackBar(content: Text(AppConstants.quitMessages.first)));
    }
  }

  Future<void> _confirmLeave() {
    return _whilePaused<bool>(_showLeaveDialog, (leave) async {
      if (leave) await _leave('left_early');
    });
  }

  /// Pauses while [open] is showing, then puts the timer back as it was,
  /// however the user closed it. [onResult] runs before the timer resumes.
  ///
  /// These can overlap (leaving while a smaller step loads), so the timer only
  /// resumes when the last one is done.
  Future<void> _whilePaused<T>(
    Future<T?> Function() open,
    Future<void> Function(T result) onResult,
  ) async {
    final provider = timerProvider(widget.durationSeconds);
    final notifier = ref.read(provider.notifier);
    if (_openPauses++ == 0) _resumeAfterPauses = ref.read(provider).isRunning;
    notifier.pause();
    // The time may have run out just as this was tapped.
    if (_isFinishing) return;

    final result = await open();
    if (result != null && mounted) await onResult(result);
    if (--_openPauses == 0 && _resumeAfterPauses && mounted && !_isFinishing) {
      notifier.resume();
    }
  }

  Future<void> _handleStuck(_StuckChoice choice) async {
    switch (choice) {
      case _StuckChoice.tooBig:
        setState(() => _isShrinking = true);
        final smaller = await ref.read(starterGeneratorProvider).makeSmaller(
              currentAction: _currentAction,
              rawTask: widget.taskName,
            );
        if (!mounted) return;
        setState(() {
          _isShrinking = false;
          _currentAction = smaller.action;
        });
      case _StuckChoice.unsureWhere:
        setState(() => _currentAction = 'Search the single term you need help with right now.');
      case _StuckChoice.overwhelmed:
        setState(() => _currentAction = 'Take 3 slow deep breaths right now.');
      case _StuckChoice.lowEnergy:
        await _leave('low_energy');
    }
  }

  Future<bool?> _showLeaveDialog() {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surfaceContainer,
        title: Text('Pause session?', style: AppTypography.headlineMedium(color: AppColors.textPrimary)),
        content: Text(
          'Zero pressure. Even starting the timer created forward momentum.',
          style: AppTypography.bodyMedium(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Keep Going', style: TextStyle(color: AppColors.primary)),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Leave', style: TextStyle(color: AppColors.textSecondary)),
          ),
        ],
      ),
    );
  }

  Future<_StuckChoice?> _showStuckSheet() {
    return showModalBottomSheet<_StuckChoice>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) {
        return Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceContainer,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
            border: Border.all(color: AppColors.border),
          ),
          child: SafeArea(
            top: false,
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Sheet handle
                  Center(
                    child: Container(
                      width: 48,
                      height: 5,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerHigh,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Title and compassionate header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Row(
                          children: [
                            const Icon(Icons.healing_rounded, size: 18, color: AppColors.primary),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Text(
                                'COMPASSIONATE PIVOT',
                                style: AppTypography.labelMedium(color: AppColors.primary).copyWith(
                                  letterSpacing: 1.0,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close_rounded, size: 20, color: AppColors.textSecondary),
                        onPressed: () => Navigator.of(ctx).pop(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'What\'s blocking you?',
                    style: AppTypography.headlineLarge(color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Friction is natural. We calibrate down to make starting effortless.',
                    style: AppTypography.bodySmall(color: AppColors.textSecondary),
                  ),

                  const SizedBox(height: 18),

                  // Reason 1: It's too difficult / Too big. Hidden once nothing smaller is left.
                  if (!StarterGenerator.isSmallest(_currentAction)) ...[
                    _buildFrictionOption(
                      icon: Icons.compress_rounded,
                      title: 'It\'s too difficult / too big',
                      subtitle: 'Break it into a 5-second micro physical action',
                      onTap: () => Navigator.of(ctx).pop(_StuckChoice.tooBig),
                    ),
                    const SizedBox(height: 10),
                  ],

              // Reason 2: Don't know where to start
              _buildFrictionOption(
                icon: Icons.explore_off_rounded,
                title: 'Don\'t know where to start',
                subtitle: 'Just open Google or your notes and look at the first line',
                onTap: () => Navigator.of(ctx).pop(_StuckChoice.unsureWhere),
              ),

              const SizedBox(height: 10),

              // Reason 3: Overwhelmed / Mind scattered
              _buildFrictionOption(
                icon: Icons.air_rounded,
                title: 'I\'m feeling overwhelmed',
                subtitle: 'Take 3 slow deep breaths before doing anything else',
                onTap: () => Navigator.of(ctx).pop(_StuckChoice.overwhelmed),
              ),

              const SizedBox(height: 10),

              // Reason 4: Low energy
              _buildFrictionOption(
                icon: Icons.battery_charging_full_rounded,
                title: 'Just low energy right now',
                subtitle: 'Give yourself permission to pause for 5 minutes with zero guilt',
                onTap: () => Navigator.of(ctx).pop(_StuckChoice.lowEnergy),
              ),
            ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildFrictionOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: AppColors.primary, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTypography.headlineSmall(color: AppColors.textPrimary)
                        .copyWith(fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: AppTypography.bodySmall(color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.textDisabled),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final timerState = ref.watch(timerProvider(widget.durationSeconds));
    final timerNotifier = ref.read(timerProvider(widget.durationSeconds).notifier);

    // Auto navigate on timer completion
    ref.listen(timerProvider(widget.durationSeconds), (previous, next) {
      if (next.isFinished && !(previous?.isFinished ?? false)) {
        _finish(reachedEnd: true);
      }
      if (next.isRunning != previous?.isRunning) _alerts.keepScreenOn(next.isRunning);
    });

    return PopScope(
      // The system back button asks first, like the close button.
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !_isFinishing) _confirmLeave();
      },
      child: _buildScreen(timerState, timerNotifier),
    );
  }

  Widget _buildScreen(TimerStateData timerState, TimerNotifier timerNotifier) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: AppColors.textSecondary),
          tooltip: 'Leave',
          onPressed: _confirmLeave,
        ),
        title: Text('Focus Session', style: AppTypography.headlineSmall(color: AppColors.textPrimary)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                children: [
                  const SizedBox(height: 6),
                  // Progress Pill
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            'MOMENTUM IN PROGRESS',
                            style: AppTypography.labelMedium(color: AppColors.secondary).copyWith(
                              letterSpacing: 1.0,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),
                  Text(
                    'You\'re doing it.',
                    style: AppTypography.headlineLarge(color: AppColors.textPrimary).copyWith(fontSize: 26),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Zero pressure. Just these few quiet moments of gentle forward motion.',
                    textAlign: TextAlign.center,
                    style: AppTypography.bodySmall(color: AppColors.textSecondary),
                  ),

                  const SizedBox(height: AppSpacing.xl),

                  // Circular Countdown Ring (Stitch)
                  CountdownRing(
                    size: 240,
                    progress: timerState.progress,
                    timeText: formatTimer(timerState.remainingSeconds),
                    subtitle: timerState.isRunning ? 'SPARK PHASE' : 'PAUSED',
                    ringColor: AppColors.primary,
                  ),

                  const SizedBox(height: AppSpacing.xl),

                  // Active Anchor Card (Stitch)
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            width: 5,
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.horizontal(left: Radius.circular(16)),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      const Icon(Icons.anchor_rounded, size: 16, color: AppColors.primary),
                                      const SizedBox(width: 6),
                                      Text(
                                        'ACTIVE ANCHOR',
                                        style: AppTypography.labelMedium(color: AppColors.secondary)
                                            .copyWith(letterSpacing: 1.0, fontSize: 11),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    _isShrinking ? 'Finding a smaller step...' : _currentAction,
                                    style: AppTypography.headlineSmall(color: AppColors.textPrimary),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'That is the only obligation right now. Nothing further.',
                                    style: AppTypography.bodySmall(color: AppColors.textSecondary),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: AppSpacing.xl),

                  // Controls: Pause and I'm Stuck (Stitch)
                  Row(
                    children: [
                      Expanded(
                        child: MomentumButton(
                          text: timerState.isRunning ? 'Pause' : 'Resume',
                          icon: timerState.isRunning ? Icons.pause_rounded : Icons.play_arrow_rounded,
                          variant: MomentumButtonVariant.outline,
                          height: 54,
                          onPressed: () => timerNotifier.togglePause(),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: MomentumButton(
                          text: 'I\'m stuck',
                          icon: Icons.bolt_rounded,
                          variant: MomentumButtonVariant.primary,
                          height: 54,
                          onPressed: _isShrinking ? null : () => _whilePaused(_showStuckSheet, _handleStuck),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.md),

                  // Quick Finish
                  MomentumButton(
                    text: 'Done! I Started',
                    icon: Icons.check_circle_outline_rounded,
                    variant: MomentumButtonVariant.ghost,
                    onPressed: () => _finish(reachedEnd: false),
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
}
