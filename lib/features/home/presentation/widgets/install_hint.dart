import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/app_providers.dart';
import '../../../../core/services/browser.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/momentum_card.dart';

/// Where the app is open, if it could be on an iPhone's home screen instead.
final installPlaceProvider = Provider<InstallPlace?>((ref) => browserInstallPlace());

/// Tells people with an iPhone how to keep the web version. Shown until they
/// close it. Safari deletes what a site saved after a week without a visit, and
/// a home screen app starts with its own empty history, so sooner is better.
class InstallHint extends ConsumerStatefulWidget {
  const InstallHint({super.key});

  @override
  ConsumerState<InstallHint> createState() => _InstallHintState();
}

class _InstallHintState extends ConsumerState<InstallHint> {
  late bool _isClosed = ref.read(localStorageServiceProvider).isInstallHintClosed();

  void _close() {
    setState(() => _isClosed = true);
    ref.read(localStorageServiceProvider).closeInstallHint();
  }

  @override
  Widget build(BuildContext context) {
    final place = ref.watch(installPlaceProvider);
    if (place == null || _isClosed) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: MomentumCard(
        padding: const EdgeInsets.fromLTRB(16, 4, 4, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.ios_share_rounded, size: 18, color: AppColors.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Keep Momentum on your phone',
                    style: AppTypography.headlineSmall(color: AppColors.textPrimary)
                        .copyWith(fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close_rounded, size: 18, color: AppColors.textSecondary),
                  tooltip: 'Close',
                  onPressed: _close,
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Text(
                switch (place) {
                  InstallPlace.browser =>
                    'Tap Share in your browser\'s menu, then Add to Home Screen. Do it before you '
                        'start, because your history doesn\'t move over.',
                  InstallPlace.insideAnotherApp =>
                    'Open this page in Safari first: look for "Open in browser" in the menu. '
                        'Then tap Share and Add to Home Screen.',
                },
                style: AppTypography.bodySmall(color: AppColors.textSecondary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
