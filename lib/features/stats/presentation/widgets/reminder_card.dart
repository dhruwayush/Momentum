import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/services/daily_reminder.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/momentum_card.dart';

/// Turns the daily reminder on and off, and sets its time.
class ReminderCard extends ConsumerWidget {
  const ReminderCard({super.key});

  Future<void> _pickTime(BuildContext context, WidgetRef ref, int? current) async {
    final minutes = current ?? 9 * 60;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60),
      helpText: 'Remind me every day at',
    );
    if (time == null || !context.mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    final allowed =
        await ref.read(dailyReminderProvider.notifier).turnOn(time.hour * 60 + time.minute);
    if (!allowed) {
      messenger.showSnackBar(const SnackBar(
        content: Text('Notifications are off. Allow them for Momentum in your phone\'s settings.'),
      ));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final minutes = ref.watch(dailyReminderProvider);
    final time = minutes == null
        ? null
        : TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60).format(context);

    return MomentumCard(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Daily reminder', style: AppTypography.headlineSmall(color: AppColors.textPrimary)),
                const SizedBox(height: 2),
                Text(
                  'Skipped on days you have already started something.',
                  style: AppTypography.bodySmall(color: AppColors.textSecondary),
                ),
                if (time != null)
                  TextButton(
                    style: TextButton.styleFrom(padding: EdgeInsets.zero),
                    onPressed: () => _pickTime(context, ref, minutes),
                    child: Text(
                      'Every day at $time',
                      style: AppTypography.bodyMedium(color: AppColors.primary)
                          .copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Switch(
            value: minutes != null,
            activeThumbColor: AppColors.primary,
            onChanged: (on) => on
                ? _pickTime(context, ref, null)
                : ref.read(dailyReminderProvider.notifier).turnOff(),
          ),
        ],
      ),
    );
  }
}
