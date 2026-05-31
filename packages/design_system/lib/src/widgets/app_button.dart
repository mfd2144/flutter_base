import 'package:flutter/material.dart';

enum AppButtonVariant { filled, outlined, text }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.filled,
    this.isLoading = false,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool isLoading;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final child = isLoading
        ? const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : Text(label);

    return switch (variant) {
      AppButtonVariant.filled => FilledButton.icon(
          onPressed: isLoading ? null : onPressed,
          icon: icon ?? const SizedBox.shrink(),
          label: child,
        ),
      AppButtonVariant.outlined => OutlinedButton.icon(
          onPressed: isLoading ? null : onPressed,
          icon: icon ?? const SizedBox.shrink(),
          label: child,
        ),
      AppButtonVariant.text => TextButton.icon(
          onPressed: isLoading ? null : onPressed,
          icon: icon ?? const SizedBox.shrink(),
          label: child,
        ),
    };
  }
}
