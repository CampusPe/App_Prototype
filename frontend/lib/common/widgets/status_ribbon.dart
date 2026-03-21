import 'package:flutter/material.dart';
import '../../config/app_colors.dart';

class StatusRibbon extends StatelessWidget {
  final String label;
  final String status;
  final Color? backgroundColor;
  final Color? textColor;

  const StatusRibbon({
    super.key,
    required this.label,
    required this.status,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final isActive =
        status.toLowerCase().contains('open') ||
        status.toLowerCase().contains('active');
    final bgColor =
        backgroundColor ?? (isActive ? AppColors.teal : AppColors.slate);
    final txtColor = textColor ?? (isActive ? Colors.white : Colors.white);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isActive)
            Container(
              width: 8,
              height: 8,
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.7),
              ),
            ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: txtColor.withOpacity(0.8),
                  fontSize: 10,
                ),
              ),
              Text(
                status,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: txtColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
