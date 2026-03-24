import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../models/data_models.dart';
import '../../common/widgets/app_card.dart';
import '../../common/widgets/status_pill.dart';
import '../../common/widgets/action_button.dart';
import '../../common/widgets/tag_chip.dart';

class CourseCard extends StatelessWidget {
  final CourseItem course;
  final ValueChanged<bool> onToggle;

  const CourseCard({super.key, required this.course, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  course.name,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              StatusPill.fromStatus(course.hiringEnabled ? 'Open' : 'Closed'),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _Metric(label: 'Fees', value: course.fees),
              ),
              Expanded(
                child: _Metric(label: 'Placement', value: course.placement),
              ),
              Expanded(
                child: _Metric(label: 'Intake', value: course.intake),
              ),
              Expanded(
                child: _Metric(label: 'Cutoff', value: course.cutoff),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Enable hiring for this course',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              Switch(
                value: course.hiringEnabled,
                activeColor: AppColors.teal,
                onChanged: onToggle,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Allowed roles',
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: course.roles.map((role) => TagChip(label: role)).toList(),
          ),
          const SizedBox(height: 12),
          const ActionButton(label: 'Edit roles', icon: Icons.edit_rounded),
        ],
      ),
    );
  }
}

class StudentCard extends StatelessWidget {
  final StudentItem student;

  const StudentCard({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: AppColors.teal.withOpacity(0.15),
            child: const Icon(Icons.person_rounded, color: AppColors.teal),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  student.name,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  '${student.course} | ${student.status}',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppColors.slate),
                ),
              ],
            ),
          ),
          Wrap(
            spacing: 8,
            children: const [
              ActionButton(
                label: 'Accept',
                icon: Icons.check_rounded,
                filled: true,
              ),
              ActionButton(label: 'Reject', icon: Icons.close_rounded),
              ActionButton(
                label: 'Chat',
                icon: Icons.chat_bubble_outline_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CompanyCard extends StatelessWidget {
  final CompanyItem item;

  const CompanyCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: AppColors.coral.withOpacity(0.15),
            child: const Icon(Icons.business_rounded, color: AppColors.coral),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  item.status,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppColors.slate),
                ),
              ],
            ),
          ),
          Wrap(
            spacing: 8,
            children: const [
              ActionButton(label: 'View', icon: Icons.visibility_rounded),
              ActionButton(
                label: 'Chat',
                icon: Icons.chat_bubble_outline_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class InvitationCard extends StatelessWidget {
  final InvitationItem item;

  const InvitationCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final isPending = item.status.toLowerCase().contains('pending');
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(Icons.mail_rounded, color: AppColors.info.withOpacity(0.8)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${item.company} | ${item.role}',
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  'Salary ${item.salary} | Status: ${item.status}',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppColors.slate),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          StatusPill.fromStatus(item.status),
          const SizedBox(width: 12),
          Wrap(
            spacing: 8,
            children: [
              if (isPending)
                const ActionButton(
                  label: 'Accept',
                  icon: Icons.check_rounded,
                  filled: true,
                ),
              if (isPending)
                const ActionButton(label: 'Reject', icon: Icons.close_rounded),
              if (!isPending)
                const ActionButton(
                  label: 'View connection',
                  icon: Icons.link,
                ),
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
            radius: 20,
            backgroundColor: AppColors.mint.withOpacity(0.15),
            child: const Icon(Icons.chat_rounded, color: AppColors.mint),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        thread.name,
                        style: Theme.of(
                          context,
                        ).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                    Text(
                      thread.time,
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: AppColors.slate),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  thread.snippet,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppColors.slate),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.teal.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              thread.tag,
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(color: AppColors.teal),
            ),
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
          style: Theme.of(context)
              .textTheme
              .labelSmall
              ?.copyWith(color: AppColors.slate),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context)
              .textTheme
              .titleSmall
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
