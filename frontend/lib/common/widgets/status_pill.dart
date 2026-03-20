import 'package:flutter/material.dart';
import '../../config/app_colors.dart';

class StatusStyle {
  final Color background;
  final Color foreground;

  const StatusStyle(this.background, this.foreground);
}

StatusStyle statusStyle(String status) {
  final normalized = status.toLowerCase();
  switch (normalized) {
    case 'open':
    case 'hiring':
    case 'hiring open':
    case 'hiring active':
    case 'accepted':
    case 'shortlisted':
      return const StatusStyle(AppColors.success, Colors.white);
    case 'limited':
    case 'pending':
    case 'under review':
      return const StatusStyle(AppColors.warning, Colors.white);
    case 'closed':
    case 'rejected':
    case 'hiring closed':
    case 'hiring paused':
      return const StatusStyle(AppColors.danger, Colors.white);
    case 'applied':
    case 'interview':
      return const StatusStyle(AppColors.info, Colors.white);
    case 'email verified':
      return const StatusStyle(AppColors.teal, Colors.white);
    default:
      return const StatusStyle(AppColors.slate, Colors.white);
  }
}

class StatusPill extends StatelessWidget {
  final String label;
  final StatusStyle style;

  const StatusPill({super.key, required this.label, required this.style});

  factory StatusPill.fromStatus(String status) {
    return StatusPill(label: status, style: statusStyle(status));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: style.background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: style.foreground,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
