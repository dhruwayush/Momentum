import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/providers/app_providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/momentum_button.dart';
import '../../../../shared/widgets/momentum_card.dart';
import '../providers/stats_provider.dart';

class StatsScreen extends ConsumerStatefulWidget {
  const StatsScreen({super.key});

  @override
  ConsumerState<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends ConsumerState<StatsScreen> {
  final TextEditingController _apiKeyController = TextEditingController();
  bool _isSavingKey = false;

  @override
  void initState() {
    super.initState();
    final storage = ref.read(localStorageServiceProvider);
    _apiKeyController.text = storage.getApiKey() ?? '';
  }

  @override
  void dispose() {
    _apiKeyController.dispose();
    super.dispose();
  }

  Future<void> _saveApiKey() async {
    setState(() => _isSavingKey = true);
    final storage = ref.read(localStorageServiceProvider);
    await storage.setApiKey(_apiKeyController.text.trim());
    setState(() => _isSavingKey = false);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gemini API key saved!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final stats = ref.watch(statsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Starting Profile',
          style: AppTypography.headlineSmall(color: AppColors.textPrimary),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary, size: 20),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 8),

                  // Header Section (Stitch)
                  Row(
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
                      Text(
                        'YOUR STARTING PROFILE',
                        style: AppTypography.labelMedium(color: AppColors.primary).copyWith(
                          letterSpacing: 1.2,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Momentum, not metrics.',
                    style: AppTypography.displayMedium(color: AppColors.textPrimary).copyWith(fontSize: 28),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Observed patterns over your recent micro-activations.',
                    style: AppTypography.bodySmall(color: AppColors.textSecondary),
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  // Non-punitive Hero Card (Stitch)
                  MomentumCard(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary.withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(color: AppColors.borderFocal),
                                  ),
                                  child: const Icon(
                                    Icons.local_fire_department_rounded,
                                    color: AppColors.primary,
                                    size: 28,
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.baseline,
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        Text(
                                          '${stats.totalStarts}',
                                          style: AppTypography.stat(color: AppColors.textPrimary),
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          'ignitions',
                                          style: AppTypography.labelMedium(color: AppColors.primary)
                                              .copyWith(fontWeight: FontWeight.w800),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      'Friction overcome total',
                                      style: AppTypography.bodySmall(color: AppColors.textSecondary),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceContainerLow,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.trending_up_rounded, size: 14, color: AppColors.primary),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${stats.activeStreakDays}d streak',
                                    style: AppTypography.labelMedium(color: AppColors.secondary),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 18),

                        // Weekly Micro-Sparks Visualizer (Stitch)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'This week\'s momentum sparks',
                              style: AppTypography.bodySmall(color: AppColors.textSecondary),
                            ),
                            Text(
                              '7 days gentle flow',
                              style: AppTypography.labelMedium(color: AppColors.secondary).copyWith(fontSize: 11),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildSparkBar('M', 0.4),
                            _buildSparkBar('T', 0.7),
                            _buildSparkBar('W', 0.3),
                            _buildSparkBar('T', 0.9),
                            _buildSparkBar('F', 0.6),
                            _buildSparkBar('S', 0.3),
                            _buildSparkBar('S', 1.0, isToday: true),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppSpacing.md),

                  // Dual Highlights (Stitch)
                  Row(
                    children: [
                      Expanded(
                        child: MomentumCard(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'ACTIVATION SPEED',
                                style: AppTypography.labelMedium(color: AppColors.secondary)
                                    .copyWith(fontSize: 10, letterSpacing: 0.8),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                '11s',
                                style: AppTypography.headlineLarge(color: AppColors.textPrimary),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Average start latency',
                                style: AppTypography.bodySmall(color: AppColors.textSecondary),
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
                                'FLOW RATE',
                                style: AppTypography.labelMedium(color: AppColors.secondary)
                                    .copyWith(fontSize: 10, letterSpacing: 0.8),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                '${stats.continuationRate.toStringAsFixed(0)}%',
                                style: AppTypography.headlineLarge(color: AppColors.primary),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Started → Continued',
                                style: AppTypography.bodySmall(color: AppColors.textSecondary),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  // Gemini AI Engine Setting
                  MomentumCard(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.auto_awesome, color: AppColors.primary, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              'Gemini AI Catalyst (Optional)',
                              style: AppTypography.headlineSmall(color: AppColors.textPrimary),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Momentum runs 80+ offline rules without internet. Add your Gemini API key to unlock personalized micro-action decomposition.',
                          style: AppTypography.bodySmall(color: AppColors.textSecondary),
                        ),
                        const SizedBox(height: 14),
                        TextField(
                          controller: _apiKeyController,
                          obscureText: true,
                          style: AppTypography.bodyMedium(color: AppColors.textPrimary),
                          decoration: InputDecoration(
                            hintText: 'Paste Gemini API Key...',
                            hintStyle: AppTypography.bodyMedium(color: AppColors.textDisabled),
                            filled: true,
                            fillColor: AppColors.surfaceContainerLow,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: const BorderSide(color: AppColors.border),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        MomentumButton(
                          text: 'Save Key',
                          variant: MomentumButtonVariant.outline,
                          height: 46,
                          isLoading: _isSavingKey,
                          onPressed: _saveApiKey,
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

  Widget _buildSparkBar(String day, double heightFraction, {bool isToday = false}) {
    return Column(
      children: [
        Container(
          width: 32,
          height: 52,
          decoration: BoxDecoration(
            color: isToday ? AppColors.primary.withValues(alpha: 0.15) : AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isToday ? AppColors.primary.withValues(alpha: 0.5) : AppColors.border,
            ),
          ),
          alignment: Alignment.bottomCenter,
          padding: const EdgeInsets.only(bottom: 5),
          child: Container(
            width: 8,
            height: 42 * heightFraction,
            decoration: BoxDecoration(
              color: isToday ? AppColors.primary : AppColors.primary.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(6),
              boxShadow: isToday
                  ? const [
                      BoxShadow(
                        color: Color(0x60F97316),
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ]
                  : null,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          day,
          style: AppTypography.labelMedium(
            color: isToday ? AppColors.primary : AppColors.textSecondary,
          ).copyWith(fontWeight: isToday ? FontWeight.w800 : FontWeight.w500, fontSize: 11),
        ),
      ],
    );
  }
}
