import 'package:flutter/material.dart';
import '../../config/app_colors.dart';

class ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  final bool filled;
  final bool compact;
  final Color? color;

  const ActionButton({
    super.key,
    required this.label,
    required this.icon,
    this.onPressed,
    this.filled = false,
    this.compact = true,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final baseColor = color ?? Theme.of(context).colorScheme.primary;
    final padding = compact
        ? const EdgeInsets.symmetric(horizontal: 12, vertical: 10)
        : const EdgeInsets.symmetric(horizontal: 16, vertical: 14);
    final resolvedOnPressed = onPressed ?? () {};

    if (filled) {
      return ElevatedButton.icon(
        onPressed: resolvedOnPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: baseColor,
          foregroundColor: Colors.white,
          padding: padding,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        icon: Icon(icon, size: 18),
        label: Text(label),
      );
    }

    return OutlinedButton.icon(
      onPressed: resolvedOnPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: baseColor,
        padding: padding,
        side: BorderSide(color: baseColor.withOpacity(0.4)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      icon: Icon(icon, size: 18),
      label: Text(label),
    );
  }
}
