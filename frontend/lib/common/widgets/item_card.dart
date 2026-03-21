import 'package:flutter/material.dart';
import '../../config/app_colors.dart';

class ItemCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final String? meta;
  final String? status;
  final List<String>? tags;
  final List<String>? skills;
  final VoidCallback? onViewTap;
  final VoidCallback? onApplyTap;
  final VoidCallback? onSaveTap;
  final Color? statusColor;

  const ItemCard({
    super.key,
    required this.title,
    required this.subtitle,
    this.meta,
    this.status,
    this.tags,
    this.skills,
    this.onViewTap,
    this.onApplyTap,
    this.onSaveTap,
    this.statusColor,
  });

  @override
  State<ItemCard> createState() => _ItemCardState();
}

class _ItemCardState extends State<ItemCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: _isHovered ? AppColors.teal : AppColors.mint,
            width: _isHovered ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.ink.withOpacity(_isHovered ? 0.12 : 0.06),
              blurRadius: _isHovered ? 20 : 12,
              offset: Offset(0, _isHovered ? 8 : 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        widget.subtitle,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.slate,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                if (widget.status != null)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: (widget.statusColor ?? AppColors.info).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      widget.status!,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: widget.statusColor ?? AppColors.info,
                        fontWeight: FontWeight.w600,
                        fontSize: 10,
                      ),
                    ),
                  ),
              ],
            ),
            if (widget.meta != null) ...[
              const SizedBox(height: 6),
              Text(
                widget.meta!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.slate,
                  fontSize: 11,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            if (widget.skills != null && widget.skills!.isNotEmpty) ...[
              const SizedBox(height: 6),
              Wrap(
                spacing: 4,
                children: widget.skills!
                    .take(2)
                    .map(
                      (skill) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.teal.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          skill,
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: AppColors.teal,
                            fontSize: 8,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ],
            if (widget.tags != null && widget.tags!.isNotEmpty) ...[
              const SizedBox(height: 6),
              Wrap(
                spacing: 4,
                children: widget.tags!
                    .take(2)
                    .map(
                      (tag) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.info.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          tag,
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: AppColors.info,
                            fontSize: 8,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ],
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (widget.onViewTap != null)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: widget.onViewTap,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        side: const BorderSide(color: AppColors.teal, width: 1),
                      ),
                      child: Text(
                        'View',
                        style:
                            Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.teal,
                          fontWeight: FontWeight.w600,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ),
                if (widget.onViewTap != null && widget.onApplyTap != null)
                  const SizedBox(width: 6),
                if (widget.onApplyTap != null)
                  Expanded(
                    child: ElevatedButton(
                      onPressed: widget.onApplyTap,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.teal,
                        padding: const EdgeInsets.symmetric(vertical: 6),
                      ),
                      child: Text(
                        'Apply',
                        style:
                            Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ),
                if (widget.onSaveTap != null && widget.onApplyTap != null)
                  const SizedBox(width: 6),
                if (widget.onSaveTap != null)
                  SizedBox(
                    width: 36,
                    child: OutlinedButton(
                      onPressed: widget.onSaveTap,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.all(0),
                        side: const BorderSide(color: AppColors.amber),
                      ),
                      child: const Icon(
                        Icons.bookmark_outline_rounded,
                        size: 14,
                        color: AppColors.amber,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
