import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/providers/app_providers.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/countdown_ring.dart';
import '../../../../shared/widgets/momentum_button.dart';
import '../../../../shared/widgets/momentum_card.dart';

/// Shows how Momentum works in three pages: the first time the app opens, and
/// from the stats screen.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  static const _pages = [
    _Page(
      title: 'Say what you\'re avoiding',
      text: 'Big or small, a few words are enough. No deadlines, no lists, no planning.',
      example: _TaskExample(),
    ),
    _Page(
      title: 'Get one tiny first step',
      text: 'Too big? Make it smaller. Doesn\'t fit? Swap it, or write your own.',
      example: _StepExample(),
    ),
    _Page(
      title: 'Start for two minutes',
      text: 'Stop whenever you like. You started, and that is what counts.',
      example: CountdownRing(
        size: 180,
        progress: 0.8,
        timeText: '02:00',
        subtitle: 'JUST START',
        ringColor: AppColors.primary,
      ),
    ),
  ];

  final _controller = PageController();
  int _page = 0;

  bool get _isLast => _page == _pages.length - 1;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goTo(int page) => _controller.animateToPage(
        page,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );

  Future<void> _finish() async {
    await ref.read(localStorageServiceProvider).setOnboardingDone(true);
    if (!mounted) return;
    // Opened from the stats screen, or as the first screen of the app.
    context.canPop() ? context.pop() : context.go(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _page == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _goTo(_page - 1);
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.xs),
                  // Keeps its space on the last page, so nothing jumps.
                  child: Visibility(
                    visible: !_isLast,
                    maintainSize: true,
                    maintainAnimation: true,
                    maintainState: true,
                    child: TextButton(
                      onPressed: _finish,
                      child: Text('Skip', style: AppTypography.bodyMedium(color: AppColors.textSecondary)),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: PageView(
                  controller: _controller,
                  onPageChanged: (page) => setState(() => _page = page),
                  children: _pages,
                ),
              ),
              _buildDots(),
              Center(
                heightFactor: 1,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: MomentumButton(
                      text: _isLast ? 'I\'m ready to start' : 'Next',
                      onPressed: _isLast ? _finish : () => _goTo(_page + 1),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDots() {
    return Semantics(
      label: 'Page ${_page + 1} of ${_pages.length}',
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var i = 0; i < _pages.length; i++)
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: i == _page ? 24 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: i == _page ? AppColors.primary : AppColors.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
        ],
      ),
    );
  }
}

class _Page extends StatelessWidget {
  final String title;
  final String text;
  final Widget example;

  const _Page({required this.title, required this.text, required this.example});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            children: [
              ExcludeSemantics(child: example),
              const SizedBox(height: AppSpacing.xxl),
              Text(
                title,
                textAlign: TextAlign.center,
                style: AppTypography.displayMedium(color: AppColors.textPrimary)
                    .copyWith(fontSize: 28, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                text,
                textAlign: TextAlign.center,
                style: AppTypography.bodyLarge(color: AppColors.textSecondary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Looks like the text box on the home screen.
class _TaskExample extends StatelessWidget {
  const _TaskExample();

  @override
  Widget build(BuildContext context) {
    return MomentumCard(
      border: Border.all(color: AppColors.borderFocal, width: 1.2),
      child: Row(
        children: [
          const Icon(Icons.radio_button_checked_rounded, color: AppColors.primary, size: 22),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              'Going out',
              style: AppTypography.bodyLarge(color: AppColors.textPrimary)
                  .copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

/// Looks like the card on the first step screen.
class _StepExample extends StatelessWidget {
  const _StepExample();

  @override
  Widget build(BuildContext context) {
    return MomentumCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'YOUR FIRST STEP',
            style: AppTypography.labelMedium(color: AppColors.primary)
                .copyWith(letterSpacing: 1.5, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Put on your shoes.',
            style: AppTypography.displayMedium(color: AppColors.textPrimary)
                .copyWith(fontSize: 24, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
