import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/services/timer_alerts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/time_utils.dart';
import '../../../../shared/widgets/momentum_button.dart';
import '../../../../shared/widgets/momentum_card.dart';
import '../providers/starter_provider.dart';

class StarterScreen extends ConsumerStatefulWidget {
  final String task;

  /// Timer length chosen on the home screen.
  final int durationSeconds;

  const StarterScreen({
    super.key,
    required this.task,
    this.durationSeconds = AppConstants.initialTimerSeconds,
  });

  @override
  ConsumerState<StarterScreen> createState() => _StarterScreenState();
}

class _StarterScreenState extends ConsumerState<StarterScreen> {
  bool _isStarting = false;

  StarterNotifier get _starter => ref.read(starterProvider(widget.task).notifier);

  /// Asks about notifications before the first timer, so no time is lost on it.
  Future<void> _start(String action) async {
    if (_isStarting) return;
    _isStarting = true;
    await _starter.remember();
    await ref.read(timerAlertsProvider).askToNotify();
    _isStarting = false;
    if (!mounted) return;
    context.push(
      AppRoutes.timer,
      extra: {
        'starterAction': action,
        'taskName': widget.task,
        'durationSeconds': widget.durationSeconds,
      },
    );
  }

  Future<void> _edit(String action) async {
    final step = await showDialog<String>(
      context: context,
      builder: (_) => _EditStepDialog(step: action),
    );
    if (step != null && mounted) _starter.useOwn(step);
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
          tooltip: 'Back',
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: state.isLoading ? _buildLoading() : _buildStep(state),
      ),
    );
  }

  Widget _buildLoading() {
    return const Center(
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
    );
  }

  Widget _buildStep(StarterState state) {
    final action = state.currentAction!.action;
    final time = formatDuration(widget.durationSeconds);

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.xxl),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                widget.task,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.bodyMedium(color: AppColors.textSecondary),
              ),
              const SizedBox(height: AppSpacing.md),

              MomentumCard(
                padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.sm, AppSpacing.sm, AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'YOUR FIRST STEP',
                            style: AppTypography.labelMedium(color: AppColors.primary).copyWith(
                              letterSpacing: 1.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.edit_rounded, size: 20, color: AppColors.textSecondary),
                          tooltip: 'Write your own step',
                          onPressed: () => _edit(action),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: AppSpacing.sm),
                      child: Text(
                        action,
                        style: AppTypography.displayMedium(color: AppColors.textPrimary).copyWith(
                          fontSize: 26,
                          height: 1.3,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.lg),

              MomentumButton(
                text: 'START ${widget.durationSeconds ~/ 60} MIN',
                icon: Icons.play_arrow_rounded,
                height: 58,
                onPressed: () => _start(action),
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: MomentumButton(
                      text: 'Smaller',
                      icon: Icons.compress_rounded,
                      variant: MomentumButtonVariant.outline,
                      height: 50,
                      onPressed: state.canGoSmaller ? _starter.makeSmaller : null,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: MomentumButton(
                      text: 'Not this',
                      icon: Icons.refresh_rounded,
                      variant: MomentumButtonVariant.outline,
                      height: 50,
                      onPressed: _starter.another,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                state.canGoSmaller
                    ? 'Just $time. You can stop anytime.'
                    : 'This is as small as it gets. You can do this one.',
                textAlign: TextAlign.center,
                style: AppTypography.bodySmall(color: AppColors.textSecondary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EditStepDialog extends StatefulWidget {
  final String step;

  const _EditStepDialog({required this.step});

  @override
  State<_EditStepDialog> createState() => _EditStepDialogState();
}

class _EditStepDialogState extends State<_EditStepDialog> {
  late final _controller = TextEditingController(text: widget.step)
    ..selection = TextSelection(baseOffset: 0, extentOffset: widget.step.length);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() => Navigator.of(context).pop(_controller.text);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.surfaceContainer,
      scrollable: true,
      title: Text('Your first step', style: AppTypography.headlineMedium(color: AppColors.textPrimary)),
      content: TextField(
        controller: _controller,
        autofocus: true,
        minLines: 1,
        maxLines: 3,
        style: AppTypography.bodyLarge(color: AppColors.textPrimary),
        textCapitalization: TextCapitalization.sentences,
        textInputAction: TextInputAction.done,
        inputFormatters: [LengthLimitingTextInputFormatter(AppConstants.maxStarterLength)],
        decoration: const InputDecoration(
          helperText: 'Something you can do in under a minute.',
          helperMaxLines: 3,
        ),
        onSubmitted: (_) => _save(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel', style: TextStyle(color: AppColors.textSecondary)),
        ),
        TextButton(
          onPressed: _save,
          child: const Text('Save', style: TextStyle(color: AppColors.primary)),
        ),
      ],
    );
  }
}
