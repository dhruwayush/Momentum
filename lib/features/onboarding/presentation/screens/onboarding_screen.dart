import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/providers/app_providers.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/momentum_button.dart';
import '../../../../shared/widgets/momentum_card.dart';

class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        // Fills the screen, and scrolls when the text does not fit.
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 520, minHeight: constraints.maxHeight),
                child: _buildContent(context, ref),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, WidgetRef ref) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: AppSpacing.lg),

        // Logo & App Name
        Center(
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.bolt_rounded,
              color: AppColors.primary,
              size: 48,
            ),
          ),
        ),

        const SizedBox(height: AppSpacing.lg),

        const Text(
          'Momentum',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            letterSpacing: -1,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Anti-procrastination through micro-action',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 15,
            color: AppColors.textSecondary,
          ),
        ),

        const SizedBox(height: AppSpacing.xxl),

        // 3 Core Rules
        const MomentumCard(
          child: Column(
            children: [
              _RuleTile(
                number: '1',
                title: 'Starting > Planning',
                description: 'We don’t ask for deadlines or categories. Just what you’re avoiding.',
              ),
              Divider(height: 24, color: AppColors.border),
              _RuleTile(
                number: '2',
                title: 'One Physical Step',
                description: 'Not a to-do list. Just the single 20-second action you do right now.',
              ),
              Divider(height: 24, color: AppColors.border),
              _RuleTile(
                number: '3',
                title: 'No Guilt. Ever.',
                description: 'If you stop after 2 minutes, that’s a win. You proved you can begin.',
              ),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.xl),

        MomentumButton(
          text: 'I’m Ready to Start',
          icon: Icons.arrow_forward_rounded,
          onPressed: () async {
            final storage = ref.read(localStorageServiceProvider);
            await storage.setOnboardingDone(true);
            if (context.mounted) {
              context.go(AppRoutes.home);
            }
          },
        ),

        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }
}

class _RuleTile extends StatelessWidget {
  final String number;
  final String title;
  final String description;

  const _RuleTile({
    required this.number,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            number,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
