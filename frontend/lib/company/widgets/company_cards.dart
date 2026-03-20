import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../models/data_models.dart';
import '../../common/widgets/app_card.dart';
import '../../common/widgets/status_pill.dart';
import '../../common/widgets/action_button.dart';
import '../../common/widgets/tag_chip.dart';

class RoleCard extends StatelessWidget {
  final RoleItem role;
  final ValueChanged<bool> onToggle;

  const RoleCard({super.key, required this.role, required this.onToggle});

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
                  role.title,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              StatusPill.fromStatus(role.accepting ? 'Open' : 'Closed'),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _Metric(label: 'Type', value: role.jobType),
              ),
              Expanded(
                child: _Metric(label: 'Salary', value: role.salary),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Accept applications',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              Switch(
                value: role.accepting,
                activeColor: AppColors.teal,
                onChanged: onToggle,
              ),
            ],
          ),
          const SizedBox(height: 12),
          const ActionButton(
            label: 'View applicants',
            icon: Icons.people_rounded,
            filled: true,
          ),
        ],
      ),
    );
  }
}

class CompanyCollegeCard extends StatelessWidget {
  final CollegeItem college;

  const CompanyCollegeCard({super.key, required this.college});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: AppColors.teal.withOpacity(0.15),
            child: const Icon(Icons.school_rounded, color: AppColors.teal),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  college.name,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  college.status,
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
                label: 'Send invite',
                icon: Icons.send_rounded,
                filled: true,
              ),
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

class CandidateCard extends StatelessWidget {
  final CandidateItem candidate;

  const CandidateCard({super.key, required this.candidate});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: AppColors.amber.withOpacity(0.18),
            child: const Icon(Icons.person_rounded, color: AppColors.amber),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  candidate.name,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  candidate.course,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppColors.slate),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: candidate.skills
                      .map((skill) => TagChip(label: skill))
                      .toList(),
                ),
              ],
            ),
          ),
          Wrap(
            spacing: 8,
            children: const [
              ActionButton(
                label: 'Shortlist',
                icon: Icons.star_border_rounded,
                filled: true,
              ),
              ActionButton(label: 'Hire', icon: Icons.verified_rounded),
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

class CompanyInviteCard extends StatelessWidget {
  final CompanyInviteItem item;

  const CompanyInviteCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(Icons.send_rounded, color: AppColors.info.withOpacity(0.8)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${item.college} | ${item.role}',
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  'Status: ${item.status}',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppColors.slate),
                ),
              ],
            ),
          ),
          StatusPill.fromStatus(item.status),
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
