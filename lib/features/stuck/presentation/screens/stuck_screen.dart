import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/momentum_button.dart';
import '../../../../shared/widgets/momentum_card.dart';
import '../../../../core/providers/app_providers.dart';

class StuckScreen extends ConsumerWidget {
  final String currentAction;
  final String taskName;
  final int cascadeDepth;

  const StuckScreen({
    super.key,
    required this.currentAction,
    required this.taskName,
    this.cascadeDepth = 0,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppSpacing.sm),
              const Text(
                'Friction is normal.',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              const Text(
                'Let’s make it ridiculously small.',
                style: TextStyle(
                  fontSize: 15,
                  color: AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              // Option 1: Micro action
              MomentumCard(
                onTap: () async {
                  final generator = ref.read(starterGeneratorProvider);
                  final microAction = await generator.makeSmaller(
                    currentAction: currentAction,
                    rawTask: taskName,
                    cascadeDepth: cascadeDepth + 1,
                  );
                  if (context.mounted) {
                    context.pushReplacement(
                      AppRoutes.timer,
                      extra: {
                        'starterAction': microAction.action,
                        'taskName': taskName,
                        'durationSeconds': 60,
                      },
                    );
                  }
                },
                child: const Row(
                  children: [
                    Icon(Icons.compress_rounded, color: AppColors.primary, size: 28),
                    SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Still feels too big',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Break it down into a 10-second micro-step',
                            style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.textDisabled),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.md),

              // Option 2: 3 Deep Breaths reset
              MomentumCard(
                onTap: () {
                  context.pushReplacement(
                    AppRoutes.timer,
                    extra: {
                      'starterAction': 'Take 3 slow deep breaths right now.',
                      'taskName': taskName,
                      'durationSeconds': 45,
                    },
                  );
                },
                child: const Row(
                  children: [
                    Icon(Icons.air_rounded, color: AppColors.secondary, size: 28),
                    SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Mind feels scattered',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Take 3 deep breaths before trying again',
                            style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.textDisabled),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.md),

              // Option 3: Clarify confusion
              MomentumCard(
                onTap: () {
                  context.pushReplacement(
                    AppRoutes.timer,
                    extra: {
                      'starterAction': 'Open Google and search the very first thing you need.',
                      'taskName': taskName,
                      'durationSeconds': 60,
                    },
                  );
                },
                child: const Row(
                  children: [
                    Icon(Icons.search_rounded, color: Colors.blueAccent, size: 28),
                    SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'I don’t know what to do',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Search the single thing you need clarification on',
                            style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.textDisabled),
                  ],
                ),
              ),

              const Spacer(),

              // Safe exit
              MomentumButton(
                text: 'Walk Away For Now (Zero Guilt)',
                variant: MomentumButtonVariant.ghost,
                onPressed: () => context.go(AppRoutes.home),
              ),
              const SizedBox(height: AppSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }
}
