import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';

enum MomentumButtonVariant { primary, secondary, outline, ghost }

class MomentumButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final MomentumButtonVariant variant;
  final bool isLoading;
  final bool isFullWidth;
  final double? height;

  const MomentumButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.variant = MomentumButtonVariant.primary,
    this.isLoading = false,
    this.isFullWidth = true,
    this.height = 56,
  });

  @override
  State<MomentumButton> createState() => _MomentumButtonState();
}

class _MomentumButtonState extends State<MomentumButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.97).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Color _getBackgroundColor(ThemeData theme) {
    if (widget.onPressed == null) return AppColors.surfaceContainerLow;
    switch (widget.variant) {
      case MomentumButtonVariant.primary:
        return AppColors.primary;
      case MomentumButtonVariant.secondary:
        return AppColors.secondary;
      case MomentumButtonVariant.outline:
      case MomentumButtonVariant.ghost:
        return Colors.transparent;
    }
  }

  Color _getTextColor(ThemeData theme) {
    if (widget.onPressed == null) return AppColors.textDisabled;
    switch (widget.variant) {
      case MomentumButtonVariant.primary:
        return AppColors.background;
      case MomentumButtonVariant.secondary:
        return Colors.white;
      case MomentumButtonVariant.outline:
        return AppColors.primary;
      case MomentumButtonVariant.ghost:
        return AppColors.textSecondary;
    }
  }

  Border? _getBorder() {
    if (widget.variant == MomentumButtonVariant.outline) {
      return Border.all(
        color: widget.onPressed != null
            ? AppColors.primary.withOpacity(0.6)
            : AppColors.border,
        width: 1.5,
      );
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bgColor = _getBackgroundColor(theme);
    final textColor = _getTextColor(theme);

    Widget content = widget.isLoading
        ? SizedBox(
            height: 22,
            width: 22,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              valueColor: AlwaysStoppedAnimation<Color>(textColor),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, size: 20, color: textColor),
                const SizedBox(width: AppSpacing.sm),
              ],
              Flexible(
                child: Text(
                  widget.text,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.2,
                  ),
                  ),
              ),
            ],
          );

    final buttonWidget = AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) => Transform.scale(
        scale: _scaleAnimation.value,
        child: child,
      ),
      child: GestureDetector(
        onTapDown: widget.onPressed != null && !widget.isLoading
            ? (_) => _controller.forward()
            : null,
        onTapUp: widget.onPressed != null && !widget.isLoading
            ? (_) {
                _controller.reverse();
                widget.onPressed!();
              }
            : null,
        onTapCancel: () => _controller.reverse(),
        child: Container(
          // Grows if large text needs a second line.
          constraints: BoxConstraints(minHeight: widget.height ?? 0),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(16),
            border: _getBorder(),
            boxShadow: widget.variant == MomentumButtonVariant.primary &&
                    widget.onPressed != null
                ? [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.25),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.xs),
          child: Center(heightFactor: 1, child: content),
        ),
      ),
    );

    final button = Semantics(
      button: true,
      enabled: widget.onPressed != null && !widget.isLoading,
      child: buttonWidget,
    );
    if (widget.isFullWidth) {
      return SizedBox(width: double.infinity, child: button);
    }
    return button;
  }
}
