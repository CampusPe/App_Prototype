import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../models/data_models.dart';
import '../../common/widgets/app_card.dart';
import '../../common/widgets/action_button.dart';
import '../../common/widgets/status_pill.dart';
import '../../common/widgets/tag_chip.dart';

class FeedCard extends StatelessWidget {
  final FeedItem item;

  const FeedCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              TagChip(label: item.tag),
              const Spacer(),
              StatusPill.fromStatus(item.status),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            item.title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            item.subtitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.slate),
          ),
          const SizedBox(height: 8),
          Text(
            item.meta,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.slate),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              ActionButton(label: 'View', icon: Icons.visibility_rounded),
              ActionButton(label: 'Apply', icon: Icons.edit_rounded, filled: true),
              ActionButton(label: 'Chat', icon: Icons.chat_bubble_outline_rounded),
            ],
          ),
        ],
      ),
    );
  }
}

class CollegeCard extends StatelessWidget {
  final ExploreCardData data;

  const CollegeCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  data.name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              StatusPill.fromStatus(data.status),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '${data.course} | ${data.location}',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.slate),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _Metric(label: 'Fees', value: data.fees)),
              Expanded(child: _Metric(label: 'Placement', value: data.placement)),
              Expanded(child: _Metric(label: 'Intake', value: data.intake)),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              ActionButton(label: 'View', icon: Icons.visibility_rounded),
              ActionButton(label: 'Apply', icon: Icons.edit_rounded, filled: true),
              ActionButton(label: 'Chat', icon: Icons.chat_bubble_outline_rounded),
              ActionButton(label: 'Enquire', icon: Icons.help_outline_rounded),
              ActionButton(label: 'Email', icon: Icons.email_rounded),
            ],
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  final String label;
  final String value;

  const _Metric({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.slate),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

class ApplicationCard extends StatelessWidget {
  final ApplicationItem item;

  const ApplicationCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                Text(
                  '${item.stage} | ${item.status}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.slate),
                ),
              ],
            ),
          ),
          StatusPill.fromStatus(item.status),
          const SizedBox(width: 12),
          Wrap(
            spacing: 8,
            children: const [
              ActionButton(label: 'View', icon: Icons.visibility_rounded),
              ActionButton(label: 'Chat', icon: Icons.chat_bubble_outline_rounded),
            ],
          ),
        ],
      ),
    );
  }
}

class ChatCard extends StatelessWidget {
  final ChatThread thread;

  const ChatCard({super.key, required this.thread});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: AppColors.teal.withOpacity(0.15),
            child: const Icon(Icons.chat_bubble_rounded, color: AppColors.teal),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      thread.name,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(width: 8),
                    TagChip(label: thread.tag),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  thread.snippet,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.slate),
                ),
              ],
            ),
          ),
          Text(
            thread.time,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.slate),
          ),
        ],
      ),
    );
  }
}

class SavedCard extends StatelessWidget {
  final SavedItem item;

  const SavedCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(Icons.bookmark_rounded, color: AppColors.amber.withOpacity(0.8)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  item.subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.slate),
                ),
              ],
            ),
          ),
          Wrap(
            spacing: 8,
            children: const [
              ActionButton(label: 'View', icon: Icons.visibility_rounded),
              ActionButton(label: 'Remove', icon: Icons.delete_outline_rounded),
            ],
          ),
        ],
      ),
    );
  }
}
