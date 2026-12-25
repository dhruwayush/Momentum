import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/momentum_button.dart';
import '../../../../shared/widgets/momentum_card.dart';
import '../../../../shared/widgets/spread_row.dart';
import '../../../stats/presentation/providers/stats_provider.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController _taskController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  int _selectedDurationMinutes = 2;

  final List<Map<String, dynamic>> _quickPresets = [
    {'label': 'Study', 'task': 'Study chapter notes', 'icon': Icons.menu_book_rounded},
    {'label': 'Write', 'task': 'Draft email outline', 'icon': Icons.edit_note_rounded},
    {'label': 'Clean', 'task': 'Clear desk clutter', 'icon': Icons.cleaning_services_rounded},
    {'label': 'Code', 'task': 'Fix single unit test', 'icon': Icons.terminal_rounded},
  ];

  @override
  void dispose() {
    _taskController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    // Shows or hides the clear button.
    _taskController.addListener(() => setState(() {}));
  }

  void _onStart() {
    final text = _taskController.text.trim();
    if (text.isEmpty) {
      _focusNode.requestFocus();
      return;
    }
    context.push(
      AppRoutes.starter,
      extra: {
        'task': text,
        'durationSeconds': _selectedDurationMinutes * 60,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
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
                  const SizedBox(height: AppSpacing.md),
                  // Header Bar (Stitch style)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(7),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.bolt_rounded,
                                color: AppColors.primary,
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Flexible(
                              child: Text(
                                AppConstants.appName,
                                style: AppTypography.headlineMedium(
                                  color: AppColors.textPrimary,
                                ).copyWith(fontWeight: FontWeight.w800, letterSpacing: -0.5),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.bar_chart_rounded, color: AppColors.textSecondary),
                            onPressed: () => context.push(AppRoutes.stats),
                            tooltip: 'Stats',
                          ),
                          IconButton(
                            icon: const Icon(Icons.history_rounded, color: AppColors.textSecondary),
                            onPressed: () => context.push(AppRoutes.history),
                            tooltip: 'History',
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.xl),

                  // Sanctuary Tag & Psychological Reassurance
                  Center(
                    child: Container(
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
                              'MOMENTUM SANCTUARY',
                              style: AppTypography.labelMedium(color: AppColors.secondary).copyWith(
                                letterSpacing: 1.2,
                                fontWeight: FontWeight.w700,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: AppSpacing.md),

                  // Hero Question
                  Text(
                    'What are you\navoiding?',
                    textAlign: TextAlign.center,
                    style: AppTypography.displayMedium(color: AppColors.textPrimary).copyWith(
                      fontWeight: FontWeight.w800,
                      fontSize: 34,
                      letterSpacing: -1,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'No judgment. Just the first two minutes.',
                    textAlign: TextAlign.center,
                    style: AppTypography.bodyMedium(color: AppColors.textSecondary),
                  ),

                  const SizedBox(height: AppSpacing.xl),

                  // Micro-Commitment Card with Duration Tabs (Stitch)
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.borderFocal, width: 1.2),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x22000000),
                          blurRadius: 20,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Text input row
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.radio_button_checked_rounded,
                                color: AppColors.primary,
                                size: 22,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: TextField(
                                  controller: _taskController,
                                  focusNode: _focusNode,
                                  style: AppTypography.bodyLarge(color: AppColors.textPrimary).copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: 'Name what you are avoiding...',
                                    hintStyle: AppTypography.bodyLarge(
                                      color: AppColors.textSecondary.withValues(alpha: 0.6),
                                    ),
                                    border: InputBorder.none,
                                    isDense: true,
                                    contentPadding: EdgeInsets.zero,
                                  ),
                                  textCapitalization: TextCapitalization.sentences,
                                  textInputAction: TextInputAction.go,
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(AppConstants.maxTaskLength),
                                  ],
                                  onSubmitted: (_) => _onStart(),
                                ),
                              ),
                              if (_taskController.text.isNotEmpty)
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _taskController.clear();
                                    });
                                  },
                                  child: Container(
                                    width: 26,
                                    height: 26,
                                    decoration: const BoxDecoration(
                                      color: AppColors.surfaceContainerLow,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.close_rounded,
                                      size: 16,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),

                        // Commit duration selector (Stitch)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainerLow.withValues(alpha: 0.7),
                            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20)),
                            border: const Border(
                              top: BorderSide(color: AppColors.border),
                            ),
                          ),
                          child: SpreadRow(
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.schedule_rounded, size: 14, color: AppColors.primary),
                                  const SizedBox(width: 4),
                                  Text(
                                    'Commit:',
                                    style: AppTypography.bodySmall(color: AppColors.textSecondary),
                                  ),
                                ],
                              ),
                              Wrap(
                                spacing: 6,
                                runSpacing: 6,
                                children: [2, 5, 10].map((mins) {
                                  final isSelected = _selectedDurationMinutes == mins;
                                  return GestureDetector(
                                    onTap: () => setState(() => _selectedDurationMinutes = mins),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
                                      decoration: BoxDecoration(
                                        color: isSelected ? AppColors.primary : AppColors.surfaceContainer,
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(
                                          color: isSelected ? AppColors.primary : AppColors.border,
                                        ),
                                      ),
                                      child: Text(
                                        '$mins min',
                                        style: AppTypography.labelMedium(
                                          color: isSelected ? AppColors.background : AppColors.textSecondary,
                                        ).copyWith(fontWeight: FontWeight.w700),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppSpacing.md),

                  // Presets Chips
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Text(
                          'Presets: ',
                          style: AppTypography.labelMedium(color: AppColors.textSecondary),
                        ),
                        const SizedBox(width: 4),
                        ..._quickPresets.map((preset) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ActionChip(
                              avatar: Icon(preset['icon'] as IconData, size: 15, color: AppColors.primary),
                              label: Text(preset['label'] as String),
                              labelStyle: AppTypography.bodySmall(color: AppColors.textPrimary).copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                              backgroundColor: AppColors.surfaceContainer,
                              side: const BorderSide(color: AppColors.border),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                              onPressed: () {
                                setState(() {
                                  _taskController.text = preset['task'] as String;
                                });
                                _focusNode.unfocus();
                              },
                            ),
                          );
                        }),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppSpacing.xl),

                  // Giant Glowing "JUST START" Button (Stitch)
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x55F97316),
                          blurRadius: 24,
                          offset: Offset(0, 6),
                        ),
                      ],
                    ),
                    child: MomentumButton(
                      text: 'JUST START',
                      icon: Icons.spa_rounded,
                      height: 60,
                      onPressed: _onStart,
                    ),
                  ),

                  const SizedBox(height: AppSpacing.xl),

                  // Momentum Affirmation Widget (Stitch)
                  MomentumCard(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.eco_rounded, color: AppColors.primary, size: 24),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SpreadRow(
                                children: [
                                  Text(
                                    '${stats.totalStarts} ${stats.totalStarts == 1 ? 'start' : 'starts'} recorded',
                                    style: AppTypography.headlineSmall(color: AppColors.textPrimary),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withValues(alpha: 0.15),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      '${stats.continuationRate.toStringAsFixed(0)}% flow rate',
                                      style: AppTypography.labelMedium(color: AppColors.primary)
                                          .copyWith(fontSize: 11),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'You don\'t need to finish. You only need to start.',
                                style: AppTypography.bodySmall(color: AppColors.textSecondary),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppSpacing.md),

                  // Friction Dissolver Banner (Stitch)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'FRICTION DISSOLVER',
                          style: AppTypography.labelMedium(color: AppColors.primary).copyWith(
                            letterSpacing: 1.0,
                            fontSize: 11,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Physics of the First Second',
                          style: AppTypography.headlineSmall(color: AppColors.textPrimary),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Inertia fades after 120 seconds.',
                          style: AppTypography.bodySmall(color: AppColors.textSecondary),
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
}
