import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../models/data_models.dart';
import '../../common/widgets/content_scroll.dart';
import '../../common/widgets/page_header.dart';
import '../../common/widgets/section_header.dart';
import '../../common/widgets/stat_card.dart';
import '../../common/widgets/tag_chip.dart';
import '../../common/widgets/app_card.dart';
import '../../common/widgets/info_row.dart';
import '../../common/widgets/setting_toggle.dart';
import '../../common/widgets/status_ribbon.dart';
import '../../common/widgets/grid_card.dart';
import '../../common/widgets/item_card.dart';
import '../../common/widgets/detail_modal.dart';
import '../../common/feature_flags.dart';
import '../widgets/student_cards.dart';

// Demo data for student screens
final List<FeedItem> studentActivityFeed = const [
  FeedItem(
    title: 'Application submitted',
    subtitle: 'Frontend Engineer | Google',
    tag: 'Application',
    meta: 'APP-1024 | Student -> Course -> College -> Company -> Job -> Application',
    status: 'Applied',
  ),
  FeedItem(
    title: 'Shortlisted for interview',
    subtitle: 'Backend Developer | Microsoft',
    tag: 'Shortlist',
    meta: 'Stage: Shortlist -> Interview | 2 slots pending',
    status: 'Shortlisted',
  ),
  FeedItem(
    title: 'AI interview scheduled',
    subtitle: 'Product Analytics | Amazon',
    tag: 'Interview',
    meta: 'Apr 12, 2026 | Explainable score shared',
    status: 'Interview',
  ),
  FeedItem(
    title: 'Profile score updated',
    subtitle: 'Skill improvement detected',
    tag: 'AI',
    meta: 'New score 82/100 | Strengths: Flutter, Data',
    status: 'Open',
  ),
];

final List<ApplicationItem> studentApplications = const [
  ApplicationItem(
    name: 'Google | Frontend Engineer',
    stage: 'Review',
    status: 'Under Review',
  ),
  ApplicationItem(
    name: 'Microsoft | Backend Developer',
    stage: 'Interview',
    status: 'Interview',
  ),
  ApplicationItem(
    name: 'Adobe | UX Designer',
    stage: 'Offer',
    status: 'Offer Released',
  ),
  ApplicationItem(
    name: 'TCS | Systems Engineer',
    stage: 'Join',
    status: 'Joined',
  ),
];

final List<ExploreCardData> opportunityColleges = const [
  ExploreCardData(
    name: 'IIT Delhi',
    course: 'B.Tech CSE',
    fees: '2.2L',
    placement: '98%',
    intake: '320',
    location: 'Delhi',
    status: 'Open',
  ),
  ExploreCardData(
    name: 'BITS Pilani',
    course: 'B.Tech ECE',
    fees: '2.6L',
    placement: '96%',
    intake: '280',
    location: 'Pilani',
    status: 'Limited',
  ),
  ExploreCardData(
    name: 'NIT Trichy',
    course: 'B.Tech IT',
    fees: '1.8L',
    placement: '94%',
    intake: '260',
    location: 'Trichy',
    status: 'Open',
  ),
];

final List<ConnectionItem> studentConnections = const [
  ConnectionItem(
    title: 'IIT Delhi <-> Google',
    subtitle: 'CSE | Frontend + ML roles',
    meta: '6 roles live | 12 applicants in review',
    status: 'Active',
    tags: ['College <-> Company', 'Course <-> Job'],
  ),
  ConnectionItem(
    title: 'NIT Trichy <-> Amazon',
    subtitle: 'IT | Data + Analytics roles',
    meta: '4 roles live | 9 applicants in review',
    status: 'Active',
    tags: ['College <-> Company', 'Course <-> Job'],
  ),
  ConnectionItem(
    title: 'BITS Pilani <-> Adobe',
    subtitle: 'ECE | Product + Design roles',
    meta: '3 roles live | 6 applicants shortlisted',
    status: 'Expanding',
    tags: ['Company <-> College', 'Skill <-> Job'],
  ),
];

final List<ChatThread> studentChatThreads = const [
  ChatThread(
    name: 'Application Thread | Google',
    snippet: 'Your reviewer shared feedback on your project.',
    time: '1h',
    tag: 'Application',
  ),
  ChatThread(
    name: 'College Counselor | IIT Delhi',
    snippet: 'Your course eligibility is verified.',
    time: '3h',
    tag: 'College',
  ),
  ChatThread(
    name: 'Recruiter | Microsoft',
    snippet: 'Interview panel confirmed for next week.',
    time: '1d',
    tag: 'Company',
  ),
];

// Demo jobs data by type
final List<JobItem> softwareEngineeringJobs = const [
  JobItem(
    company: 'Google',
    title: 'Frontend Engineer',
    location: 'Bengaluru',
    salary: '12-15 LPA',
    type: 'Software Engineering',
    matchScore: 86,
    skills: ['React', 'Flutter', 'TypeScript'],
    eligibleCourses: ['CSE', 'IT'],
  ),
  JobItem(
    company: 'Microsoft',
    title: 'Backend Developer',
    location: 'Hyderabad',
    salary: '11-14 LPA',
    type: 'Software Engineering',
    matchScore: 81,
    skills: ['Java', 'Node.js', 'System Design'],
    eligibleCourses: ['CSE', 'IT', 'ECE'],
  ),
];

final List<JobItem> dataAnalyticsJobs = const [
  JobItem(
    company: 'Amazon',
    title: 'Data Analyst',
    location: 'Bengaluru',
    salary: '10-12 LPA',
    type: 'Data Analytics',
    matchScore: 78,
    skills: ['SQL', 'Python', 'Tableau'],
    eligibleCourses: ['CSE', 'IT', 'Statistics'],
  ),
  JobItem(
    company: 'Flipkart',
    title: 'Business Analyst',
    location: 'Mumbai',
    salary: '9-11 LPA',
    type: 'Data Analytics',
    matchScore: 74,
    skills: ['Excel', 'SQL', 'BI'],
    eligibleCourses: ['IT', 'Management'],
  ),
];

final List<JobItem> marketingJobs = const [
  JobItem(
    company: 'Swiggy',
    title: 'Growth Marketer',
    location: 'Remote',
    salary: '8-10 LPA',
    type: 'Marketing',
    matchScore: 76,
    skills: ['Campaigns', 'Content', 'Analytics'],
    eligibleCourses: ['CSE', 'MBA', 'Marketing'],
  ),
  JobItem(
    company: 'Zomato',
    title: 'Brand Associate',
    location: 'Gurugram',
    salary: '7-9 LPA',
    type: 'Marketing',
    matchScore: 71,
    skills: ['Branding', 'Communication', 'Research'],
    eligibleCourses: ['CSE', 'Marketing', 'Mass Comm'],
  ),
];

final List<JobItem> designJobs = const [
  JobItem(
    company: 'Adobe',
    title: 'UX Designer',
    location: 'Remote',
    salary: '10-13 LPA',
    type: 'Design',
    matchScore: 72,
    skills: ['Figma', 'UX Research', 'Prototyping'],
    eligibleCourses: ['Design', 'ECE'],
  ),
];

final List<JobItem> productManagementJobs = const [
  JobItem(
    company: 'Uber',
    title: 'Associate Product Manager',
    location: 'Gurugram',
    salary: '12-14 LPA',
    type: 'Product Management',
    matchScore: 69,
    skills: ['Product Sense', 'Analytics', 'Stakeholder'],
    eligibleCourses: ['CSE', 'IT', 'MBA'],
  ),
];

final List<JobItem> internshipJobs = const [
  JobItem(
    company: 'Google',
    title: 'Summer Intern - Engineering',
    location: 'Bengaluru',
    salary: '25k/month',
    type: 'Internship',
    matchScore: 84,
    skills: ['DSA', 'Python', 'Web'],
    eligibleCourses: ['CSE', 'IT'],
  ),
];

// All job categories
final Map<String, List<JobItem>> jobsByType = {
  'Software Engineering': softwareEngineeringJobs,
  'Data Analytics': dataAnalyticsJobs,
  'Marketing': marketingJobs,
  'Design': designJobs,
  'Product Management': productManagementJobs,
  'Internship': internshipJobs,
};

class JobItem {
  final String company;
  final String title;
  final String location;
  final String salary;
  final String type;
  final int matchScore;
  final List<String> skills;
  final List<String> eligibleCourses;

  const JobItem({
    required this.company,
    required this.title,
    required this.location,
    required this.salary,
    required this.type,
    required this.matchScore,
    required this.skills,
    required this.eligibleCourses,
  });
}

class ConnectionItem {
  final String title;
  final String subtitle;
  final String meta;
  final String status;
  final List<String> tags;

  const ConnectionItem({
    required this.title,
    required this.subtitle,
    required this.meta,
    required this.status,
    required this.tags,
  });
}

enum _AssistantStep {
  intent,
  skills,
  preferences,
  experience,
  constraints,
  recommendations,
}

class _JobAssistantMessage {
  final String text;
  final bool isUser;
  final bool isTyping;
  final List<_AssistantJobResult> results;

  const _JobAssistantMessage({
    required this.text,
    required this.isUser,
    this.isTyping = false,
    this.results = const [],
  });

  const _JobAssistantMessage.typing()
      : text = '',
        isUser = false,
        isTyping = true,
        results = const [];
}

class _JobAssistantProfile {
  String? rolePreference;
  List<String> skills = [];
  String? workMode;
  String? locationPreference;
  String? experience;
  String? jobType;
  String? salaryRange;
  String? constraints;
  String? preferredCompany;
}

class _AssistantJobResult {
  final JobItem job;
  final int score;
  final String reason;

  const _AssistantJobResult({
    required this.job,
    required this.score,
    required this.reason,
  });
}

class _AssistantMatchResult {
  final List<_AssistantJobResult> results;
  final bool broadened;

  const _AssistantMatchResult({
    required this.results,
    required this.broadened,
  });
}

String _normalizeRequirement(String value) {
  switch (value) {
    case 'Outcome':
    case 'High Placement':
      return 'Outcome';
    case 'Affordability':
    case 'Low Fees':
      return 'Affordability';
    case 'Access':
    case 'High Intake':
      return 'Access';
    default:
      return 'All';
  }
}

Color _matchColor(int score) {
  if (score >= 85) {
    return AppColors.teal;
  }
  if (score >= 70) {
    return AppColors.info;
  }
  if (score >= 55) {
    return AppColors.amber;
  }
  return AppColors.coral;
}

Color _applicationStatusColor(String status) {
  final normalized = status.toLowerCase();
  if (normalized.contains('join') ||
      normalized.contains('selected') ||
      normalized.contains('offer')) {
    return AppColors.teal;
  }
  if (normalized.contains('shortlist') || normalized.contains('interview')) {
    return AppColors.info;
  }
  if (normalized.contains('rejected') || normalized.contains('withdrawn')) {
    return AppColors.coral;
  }
  return AppColors.amber;
}

class StudentHomeScreen extends StatelessWidget {
  const StudentHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PageHeader(
            title: 'Dashboard',
            subtitle: 'One system. One flow. One truth.',
            trailing: StatusRibbon(
              label: 'Unified Profile',
              status: 'Active',
              backgroundColor: AppColors.teal,
            ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: const [
              StatCard(
                label: 'Active applications',
                value: '4',
                helper: '1 in interview',
                icon: Icons.folder_rounded,
                tint: AppColors.info,
              ),
              StatCard(
                label: 'AI readiness score',
                value: '82',
                helper: 'Explainable & fair',
                icon: Icons.bolt,
                tint: AppColors.teal,
              ),
              StatCard(
                label: 'Connections',
                value: '6',
                helper: 'College <-> Company',
                icon: Icons.link,
                tint: AppColors.info,
              ),
            ],
          ),
          const SizedBox(height: 24),
          const SizedBox(height: 8),
          SectionHeader(
            title: 'Quick actions',
            subtitle: 'Jump to the next step in 1 tap.',
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 3,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.2,
            children: [
              GridCard(
                title: 'Opportunities',
                subtitle: '6 roles live',
                icon: Icons.search_rounded,
                iconColor: AppColors.teal,
                badge: 6,
                badgeLabel: 'live',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Explore opportunities')),
                  );
                },
              ),
              GridCard(
                title: 'Applications',
                subtitle: '4 in progress',
                icon: Icons.folder_open_rounded,
                iconColor: AppColors.info,
                badge: 2,
                badgeLabel: 'review',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('View applications')),
                  );
                },
              ),
              GridCard(
                title: 'Connections',
                subtitle: '3 partnerships',
                icon: Icons.link,
                iconColor: AppColors.info,
                badge: 3,
                badgeLabel: 'active',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('View connections')),
                  );
                },
              ),
              GridCard(
                title: 'Messages',
                subtitle: '3 threads',
                icon: Icons.chat_bubble_outline_rounded,
                iconColor: AppColors.coral,
                badge: 3,
                badgeLabel: 'unread',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Open messages')),
                  );
                },
              ),
              GridCard(
                title: 'Activity',
                subtitle: '8 events',
                icon: Icons.timeline,
                iconColor: AppColors.amber,
                badge: 8,
                badgeLabel: 'events',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('View activity feed')),
                  );
                },
              ),
              GridCard(
                title: 'Profile',
                subtitle: 'Your resume & details',
                icon: Icons.person_rounded,
                iconColor: AppColors.slate,
                onTap: () {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text('Edit profile')));
                },
              ),
            ],
          ),
          const SizedBox(height: 24),
          SectionHeader(
            title: 'Activity feed',
            subtitle: 'Every action is logged and visible to all parties.',
          ),
          const SizedBox(height: 12),
          Column(
            children: studentActivityFeed
                .map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: FeedCard(item: item),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class StudentExploreScreen extends StatefulWidget {
  const StudentExploreScreen({super.key});

  @override
  State<StudentExploreScreen> createState() => _StudentExploreScreenState();
}

class _StudentExploreScreenState extends State<StudentExploreScreen> {
  List<ExploreCardData> _filteredColleges() {
    final selectedRequirement = _normalizeRequirement(
      studentRequirementPreset.value,
    );

    if (selectedRequirement == 'Outcome') {
      return opportunityColleges
          .where((item) => _parsePercent(item.placement) >= 95)
          .toList();
    }
    if (selectedRequirement == 'Affordability') {
      return opportunityColleges
          .where((item) => _parseFee(item.fees) <= 2.0)
          .toList();
    }
    if (selectedRequirement == 'Access') {
      return opportunityColleges
          .where((item) => _parseInt(item.intake) >= 280)
          .toList();
    }
    return opportunityColleges;
  }

  List<JobItem> _jobFeed() {
    // Combine all jobs from all categories
    final allJobs = <JobItem>[];
    for (final jobs in jobsByType.values) {
      allJobs.addAll(jobs);
    }
    return allJobs;
  }

  double _parsePercent(String value) {
    return double.tryParse(value.replaceAll('%', '')) ?? 0;
  }

  double _parseFee(String value) {
    return double.tryParse(value.replaceAll('L', '')) ?? 0;
  }

  int _parseInt(String value) {
    return int.tryParse(value) ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    final colleges = _filteredColleges();
    final jobs = _jobFeed();

    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(
            title: 'Opportunities',
            subtitle: 'Jobs, courses, and companies in one flow.',
          ),
          const SizedBox(height: 16),
          TextField(
            decoration: InputDecoration(
              hintText: 'Search jobs, courses, or companies',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: IconButton(
                icon: const Icon(Icons.tune_rounded),
                onPressed: () {},
              ),
            ),
          ),
          const SizedBox(height: 16),
          AppCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                ValueListenableBuilder<bool>(
                  valueListenable: studentCollegeSearchEnabled,
                  builder: (context, value, _) => SettingToggle(
                    title: 'Course & college discovery',
                    description:
                        'Unified discovery for courses, colleges, and partners.',
                    value: value,
                    onChanged: (next) {
                      setStudentCollegeSearchEnabled(next);
                    },
                  ),
                ),
                const Divider(height: 26),
                ValueListenableBuilder<bool>(
                  valueListenable: studentJobSearchEnabled,
                  builder: (context, value, _) => SettingToggle(
                    title: 'Job & company discovery',
                    description:
                        'Enable AI matching and role cards in real time.',
                    value: value,
                    onChanged: (next) {
                      setStudentJobSearchEnabled(next);
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const SizedBox(height: 8),
          Text(
            'Opportunity focus',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          ValueListenableBuilder<String>(
            valueListenable: studentRequirementPreset,
            builder: (context, selectedRequirement, _) => Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ChoiceChip(
                  label: const Text('All'),
                  selected: _normalizeRequirement(selectedRequirement) == 'All',
                  onSelected: (_) {
                    setStudentRequirementPreset('All');
                    setState(() {});
                  },
                ),
                ChoiceChip(
                  label: const Text('Outcome'),
                  selected:
                      _normalizeRequirement(selectedRequirement) == 'Outcome',
                  onSelected: (_) {
                    setStudentRequirementPreset('Outcome');
                    setState(() {});
                  },
                ),
                ChoiceChip(
                  label: const Text('Affordability'),
                  selected: _normalizeRequirement(selectedRequirement) ==
                      'Affordability',
                  onSelected: (_) {
                    setStudentRequirementPreset('Affordability');
                    setState(() {});
                  },
                ),
                ChoiceChip(
                  label: const Text('Access'),
                  selected: _normalizeRequirement(selectedRequirement) ==
                      'Access',
                  onSelected: (_) {
                    setStudentRequirementPreset('Access');
                    setState(() {});
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              ActionChip(label: const Text('Skills'), onPressed: () {}),
              ActionChip(label: const Text('Course'), onPressed: () {}),
              ActionChip(label: const Text('Location'), onPressed: () {}),
              ActionChip(label: const Text('Availability'), onPressed: () {}),
            ],
          ),
          const SizedBox(height: 24),
          SectionHeader(
            title: 'Courses & colleges',
            subtitle: 'Unified view of courses, colleges, and partners.',
          ),
          const SizedBox(height: 12),
          ValueListenableBuilder<bool>(
            valueListenable: studentCollegeSearchEnabled,
            builder: (context, enabled, _) {
              if (!enabled) {
                return const AppCard(
                  child: Text(
                    'Course and college discovery is currently turned off in settings.',
                  ),
                );
              }

              return GridView.count(
                crossAxisCount: 3,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 1.25,
                children: colleges
                    .map(
                      (college) => ItemCard(
                        title: college.name,
                        subtitle: college.course,
                        meta: 'Fees ${college.fees} | Placement ${college.placement}',
                        status: college.status,
                        tags: ['${college.location}', 'Intake ${college.intake}'],
                        onViewTap: () {
                          showDialog(
                            context: context,
                            builder: (_) => DetailModal(
                              title: college.name,
                              subtitle: college.course,
                              description:
                                  'Course <-> College <-> Company mapping for transparent placement.',
                              details: {
                                'Course': college.course,
                                'Fees': college.fees,
                                'Placement': college.placement,
                                'Intake': college.intake,
                                'Location': college.location,
                                'Partnered companies': 'Google, Amazon, Adobe',
                              },
                              tags: [college.status],
                              actionLabel: 'Apply Now',
                              onAction: () {
                                Navigator.pop(context);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Applied to ${college.name}')),
                                );
                              },
                            ),
                          );
                        },
                        onApplyTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Applied to ${college.name}')),
                          );
                        },
                        onSaveTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Saved ${college.name}')),
                          );
                        },
                      ),
                    )
                    .toList(),
              );
            },
          ),
          const SizedBox(height: 24),
          SectionHeader(
            title: 'Roles & companies',
            subtitle: 'AI-ranked roles with transparent match reasons.',
          ),
          const SizedBox(height: 12),
          ValueListenableBuilder<bool>(
            valueListenable: studentJobSearchEnabled,
            builder: (context, enabled, _) {
              if (!enabled) {
                return const AppCard(
                  child: Text(
                    'Job and company discovery is currently turned off in settings.',
                  ),
                );
              }
              return GridView.count(
                crossAxisCount: 3,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 1.25,
                children: jobs
                    .map(
                      (job) => ItemCard(
                        title: job.title,
                        subtitle: job.company,
                        meta:
                            '${job.location} | ${job.salary} | ${job.type}',
                        status: '${job.matchScore}% match',
                        statusColor: _matchColor(job.matchScore),
                        tags: [
                          'Eligible: ${job.eligibleCourses.join(', ')}',
                        ],
                        skills: job.skills,
                        onViewTap: () {
                          showDialog(
                            context: context,
                            builder: (_) => DetailModal(
                              title: job.title,
                              subtitle: job.company,
                              description:
                                  'Explainable AI match based on skills, course, and behavior.',
                              details: {
                                'Company': job.company,
                                'Location': job.location,
                                'Salary': job.salary,
                                'Job Type': job.type,
                                'Match score': '${job.matchScore}%',
                                'Eligible courses':
                                    job.eligibleCourses.join(', '),
                                'Required skills': job.skills.join(', '),
                              },
                              tags: [job.type],
                              actionLabel: 'Apply Now',
                              onAction: () {
                                Navigator.pop(context);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content:
                                        Text('Applied to ${job.title} at ${job.company}'),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                        onApplyTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content:
                                  Text('Applied to ${job.title} at ${job.company}'),
                            ),
                          );
                        },
                        onSaveTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Saved ${job.title}')),
                          );
                        },
                      ),
                    )
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class StudentSettingsScreen extends StatelessWidget {
  const StudentSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(
            title: 'Settings',
            subtitle: 'Control discovery, matching, and transparency.',
          ),
          const SizedBox(height: 16),
          AppCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                ValueListenableBuilder<bool>(
                  valueListenable: studentCollegeSearchEnabled,
                  builder: (context, value, _) => SettingToggle(
                    title: 'Opportunity discovery',
                    description:
                        'Enable unified course and college exploration.',
                    value: value,
                    onChanged: (next) {
                      setStudentCollegeSearchEnabled(next);
                    },
                  ),
                ),
                const Divider(height: 32),
                ValueListenableBuilder<bool>(
                  valueListenable: studentJobSearchEnabled,
                  builder: (context, value, _) => SettingToggle(
                    title: 'Job & company discovery',
                    description:
                        'Enable AI matching and role recommendations.',
                    value: value,
                    onChanged: (next) {
                      setStudentJobSearchEnabled(next);
                    },
                  ),
                ),
                const Divider(height: 32),
                ValueListenableBuilder<String>(
                  valueListenable: studentRequirementPreset,
                  builder: (context, value, _) {
                    final normalized = _normalizeRequirement(value);
                    return DropdownButtonFormField<String>(
                        value: normalized,
                        decoration: const InputDecoration(
                          labelText: 'Default Opportunity Focus',
                        ),
                        items: const [
                          DropdownMenuItem(value: 'All', child: Text('All')),
                          DropdownMenuItem(
                            value: 'Outcome',
                            child: Text('Outcome'),
                          ),
                          DropdownMenuItem(
                            value: 'Affordability',
                            child: Text('Affordability'),
                          ),
                          DropdownMenuItem(
                            value: 'Access',
                            child: Text('Access'),
                          ),
                        ],
                        onChanged: (next) {
                          if (next != null) {
                            setStudentRequirementPreset(next);
                          }
                        },
                      );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class StudentApplicationsScreen extends StatelessWidget {
  const StudentApplicationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(
            title: 'Applications',
            subtitle: 'One lifecycle shared with colleges and companies.',
          ),
          const SizedBox(height: 16),
          SectionHeader(
            title: 'Active applications',
            subtitle: 'Track every stage in a single pipeline.',
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 3,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.35,
            children: studentApplications
                .asMap()
                .entries
                .map(
                  (entry) => ItemCard(
                    title: entry.value.name,
                    subtitle: 'Stage: ${entry.value.stage}',
                    meta: 'Status: ${entry.value.status} | Shared visibility',
                    status: entry.value.status,
                    statusColor: _applicationStatusColor(entry.value.status),
                    onViewTap: () {
                      final appId = 'APP-${1024 + entry.key}';
                      showDialog(
                        context: context,
                        builder: (_) => DetailModal(
                          title: entry.value.name,
                          subtitle: entry.value.stage,
                          description:
                              'Unified application record with shared status.',
                          details: {
                            'Application ID': appId,
                            'Stage': entry.value.stage,
                            'Status': entry.value.status,
                            'Lifecycle':
                                'Apply -> Review -> Shortlist -> Interview -> Offer -> Join',
                            'Visibility': 'Student | College | Company',
                            'Last update': 'Mar 22, 2026',
                          },
                          tags: [entry.value.status],
                          onAction: () {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Opening timeline for ${entry.value.name}',
                                ),
                              ),
                            );
                          },
                          actionLabel: 'View timeline',
                        ),
                      );
                    },
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class StudentMessagesScreen extends StatelessWidget {
  const StudentMessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(
            title: 'Messages',
            subtitle: 'Unified communication across every application.',
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 3,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.25,
            children: studentChatThreads
                .map(
                  (thread) => ItemCard(
                    title: thread.name,
                    subtitle: thread.snippet,
                    meta: thread.time,
                    status: thread.tag,
                    statusColor: thread.tag == 'College'
                        ? AppColors.teal
                        : thread.tag == 'Company'
                            ? AppColors.coral
                            : AppColors.info,
                    onViewTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => DetailModal(
                          title: thread.name,
                          subtitle: thread.tag,
                          description: thread.snippet,
                          details: {
                            'Type': thread.tag,
                            'Visibility': 'Student | College | Company',
                            'Last Message': thread.time,
                          },
                          tags: [thread.tag],
                          actionLabel: 'Open Chat',
                        ),
                      );
                    },
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class StudentSavedScreen extends StatelessWidget {
  const StudentSavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(
            title: 'Connections',
            subtitle: 'College <-> company relationships and course mapping.',
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 3,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.35,
            children: studentConnections
                .map(
                  (item) => ItemCard(
                    title: item.title,
                    subtitle: item.subtitle,
                    meta: item.meta,
                    status: item.status,
                    statusColor: item.status == 'Active'
                        ? AppColors.teal
                        : AppColors.amber,
                    tags: item.tags,
                    onViewTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => DetailModal(
                          title: item.title,
                          subtitle: item.subtitle,
                          description:
                              'Relationship mapping for transparent hiring.',
                          details: {
                            'Type': item.tags.join(' | '),
                            'Status': item.status,
                            'Activity': item.meta,
                          },
                          tags: item.tags,
                          onAction: () {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Opening connection map for ${item.title}',
                                ),
                              ),
                            );
                          },
                          actionLabel: 'Open Map',
                        ),
                      );
                    },
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class StudentJobsScreen extends StatefulWidget {
  const StudentJobsScreen({super.key});

  @override
  State<StudentJobsScreen> createState() => _StudentJobsScreenState();
}

class _StudentJobsScreenState extends State<StudentJobsScreen> {
  String _selectedJobType = 'Software Engineering';
  final List<_JobAssistantMessage> _assistantMessages = [];
  final TextEditingController _assistantController = TextEditingController();
  _AssistantStep _assistantStep = _AssistantStep.intent;
  _JobAssistantProfile _assistantProfile = _JobAssistantProfile();
  bool _assistantIsTyping = false;
  final String _studentCourse = 'CSE';

  @override
  void initState() {
    super.initState();
    _resetAssistant();
  }

  @override
  void dispose() {
    _assistantController.dispose();
    super.dispose();
  }

  void _resetAssistant() {
    _assistantMessages
      ..clear()
      ..add(
        const _JobAssistantMessage(
          text:
              'Hi! I am Scion, your AI job assistant. What kind of job are you looking for?\nSoftware, Marketing, Data, Not sure.',
          isUser: false,
        ),
      );
    _assistantStep = _AssistantStep.intent;
    _assistantProfile = _JobAssistantProfile();
    _assistantIsTyping = false;
  }

  List<String> _assistantSuggestions() {
    switch (_assistantStep) {
      case _AssistantStep.intent:
        return const ['Software', 'Marketing', 'Data', 'Not sure'];
      case _AssistantStep.skills:
        return const ['React', 'Python', 'Figma', 'Communication'];
      case _AssistantStep.preferences:
        return const ['Remote', 'Onsite', 'Full-time', 'Internship', 'High Salary'];
      case _AssistantStep.experience:
        return const ['Fresher', 'Experienced'];
      case _AssistantStep.constraints:
        return const ['Remote', 'Bengaluru', 'No constraints', 'Google'];
      case _AssistantStep.recommendations:
        return const ['Higher salary', 'Remote only', 'Internship', 'Reset'];
    }
  }

  String _normalizeIntent(String input) {
    final lower = input.toLowerCase();
    if (lower.contains('software') ||
        lower.contains('developer') ||
        lower.contains('engineer')) {
      return 'Software Engineering';
    }
    if (lower.contains('data') || lower.contains('analytics')) {
      return 'Data Analytics';
    }
    if (lower.contains('marketing')) {
      return 'Marketing';
    }
    if (lower.contains('design')) {
      return 'Design';
    }
    if (lower.contains('product')) {
      return 'Product Management';
    }
    if (lower.contains('not sure') || lower.contains('any')) {
      return 'Not sure';
    }
    return input.trim();
  }

  List<String> _parseSkills(String input) {
    return input
        .split(RegExp(r'[,\n]'))
        .map((skill) => skill.trim())
        .where((skill) => skill.isNotEmpty)
        .toList();
  }

  void _applyPreferences(String input) {
    final lower = input.toLowerCase();
    if (lower.contains('remote')) {
      _assistantProfile.workMode = 'Remote';
      _assistantProfile.locationPreference = 'Remote';
    } else if (lower.contains('onsite') || lower.contains('on-site')) {
      _assistantProfile.workMode = 'Onsite';
    } else if (lower.contains('hybrid')) {
      _assistantProfile.workMode = 'Hybrid';
    }

    if (lower.contains('intern')) {
      _assistantProfile.jobType = 'Internship';
    } else if (lower.contains('part')) {
      _assistantProfile.jobType = 'Part-time';
    } else if (lower.contains('contract')) {
      _assistantProfile.jobType = 'Contract';
    } else if (lower.contains('full')) {
      _assistantProfile.jobType = 'Full-time';
    }

    final salaryMatch = RegExp(
      r'(\\d+\\s*(?:-|to)\\s*\\d+\\s*(?:lpa|lakhs|k|kpm|per\\s*month))',
      caseSensitive: false,
    ).firstMatch(input);
    if (salaryMatch != null) {
      _assistantProfile.salaryRange = salaryMatch.group(0);
    } else if (lower.contains('high')) {
      _assistantProfile.salaryRange = 'High salary';
    } else if (lower.contains('mid')) {
      _assistantProfile.salaryRange = 'Mid salary';
    }
  }

  void _applyConstraints(String input) {
    _assistantProfile.constraints = input;
    final lower = input.toLowerCase();
    if (lower.contains('remote')) {
      _assistantProfile.workMode = 'Remote';
      _assistantProfile.locationPreference = 'Remote';
    }
    if (lower.contains('onsite') || lower.contains('on-site')) {
      _assistantProfile.workMode = 'Onsite';
    }
    if (lower.contains('hybrid')) {
      _assistantProfile.workMode = 'Hybrid';
    }
    const cities = [
      'bengaluru',
      'bangalore',
      'hyderabad',
      'mumbai',
      'gurugram',
      'delhi',
    ];
    for (final city in cities) {
      if (lower.contains(city)) {
        _assistantProfile.locationPreference =
            city[0].toUpperCase() + city.substring(1);
        break;
      }
    }
    for (final company in [
      'google',
      'microsoft',
      'amazon',
      'uber',
      'adobe',
      'flipkart',
      'swiggy',
      'zomato',
    ]) {
      if (lower.contains(company)) {
        _assistantProfile.preferredCompany =
            company[0].toUpperCase() + company.substring(1);
        break;
      }
    }
  }

  bool _matchesRole(JobItem job) {
    final role = _assistantProfile.rolePreference;
    if (role == null || role.isEmpty || role == 'Not sure') {
      return true;
    }
    final normalized = role.toLowerCase();
    return job.type.toLowerCase().contains(normalized) ||
        job.title.toLowerCase().contains(normalized);
  }

  bool _matchesSkills(JobItem job) {
    if (_assistantProfile.skills.isEmpty) {
      return true;
    }
    return _assistantProfile.skills.any(
      (skill) => job.skills.any(
        (jobSkill) => jobSkill.toLowerCase().contains(skill.toLowerCase()),
      ),
    );
  }

  bool _matchesJobType(JobItem job) {
    final pref = _assistantProfile.jobType;
    if (pref == null || pref.isEmpty) {
      return true;
    }
    final typeLower = job.type.toLowerCase();
    final prefLower = pref.toLowerCase();
    if (prefLower.contains('intern')) {
      return typeLower.contains('intern');
    }
    if (prefLower.contains('part')) {
      return typeLower.contains('part');
    }
    if (prefLower.contains('contract')) {
      return typeLower.contains('contract');
    }
    if (prefLower.contains('full')) {
      return !typeLower.contains('intern');
    }
    return true;
  }

  bool _matchesLocation(JobItem job) {
    final workMode = _assistantProfile.workMode;
    final locationPref = _assistantProfile.locationPreference;
    final locationLower = job.location.toLowerCase();
    if (workMode != null) {
      if (workMode == 'Remote' && !locationLower.contains('remote')) {
        return false;
      }
      if (workMode == 'Onsite' && locationLower.contains('remote')) {
        return false;
      }
    }
    if (locationPref != null && locationPref.isNotEmpty) {
      if (!locationLower.contains(locationPref.toLowerCase())) {
        return false;
      }
    }
    return true;
  }

  bool _matchesCourse(JobItem job) {
    if (_studentCourse.isEmpty) {
      return true;
    }
    if (job.eligibleCourses.isEmpty) {
      return true;
    }
    return job.eligibleCourses.any(
      (course) => course.toLowerCase() == _studentCourse.toLowerCase(),
    );
  }

  _AssistantMatchResult _assistantMatches() {
    final allJobs = <JobItem>[];
    for (final jobs in jobsByType.values) {
      allJobs.addAll(jobs);
    }

    List<JobItem> filtered = allJobs.where((job) {
      return _matchesRole(job) &&
          _matchesCourse(job) &&
          _matchesJobType(job) &&
          _matchesLocation(job) &&
          _matchesSkills(job);
    }).toList();

    var broadened = false;
    if (filtered.isEmpty) {
      broadened = true;
      filtered = allJobs.where((job) {
        return _matchesRole(job) && _matchesCourse(job) && _matchesJobType(job);
      }).toList();
    }

    if (filtered.isEmpty) {
      filtered = allJobs;
    }

    final results = filtered
        .map(_scoreJob)
        .toList()
      ..sort((a, b) => b.score.compareTo(a.score));

    return _AssistantMatchResult(
      results: results.take(3).toList(),
      broadened: broadened,
    );
  }

  _AssistantJobResult _scoreJob(JobItem job) {
    final matchedSkills = _assistantProfile.skills
        .where(
          (skill) => job.skills.any(
            (jobSkill) => jobSkill.toLowerCase().contains(skill.toLowerCase()),
          ),
        )
        .toList();

    final skillScore = _assistantProfile.skills.isEmpty
        ? 20
        : ((matchedSkills.length / job.skills.length) * 40).round();
    final normalizedSkillScore = skillScore.clamp(0, 40).toInt();
    final courseScore = _matchesCourse(job) ? 20 : 0;

    var preferenceScore = 0;
    if (_assistantProfile.workMode == null &&
        _assistantProfile.locationPreference == null) {
      preferenceScore += 10;
    } else if (_matchesLocation(job)) {
      preferenceScore += 10;
    }
    if (_assistantProfile.jobType == null) {
      preferenceScore += 10;
    } else if (_matchesJobType(job)) {
      preferenceScore += 10;
    }
    if (_assistantProfile.preferredCompany != null &&
        job.company
            .toLowerCase()
            .contains(_assistantProfile.preferredCompany!.toLowerCase())) {
      preferenceScore = (preferenceScore + 5).clamp(0, 20).toInt();
    }

    final behaviorScore = (job.matchScore * 0.2).round();
    final totalScore =
        (normalizedSkillScore + courseScore + preferenceScore + behaviorScore)
            .clamp(0, 100)
            .toInt();

    final reason = _buildReason(
      job,
      matchedSkills,
      _matchesLocation(job),
      _matchesJobType(job),
      _matchesCourse(job),
    );

    return _AssistantJobResult(
      job: job,
      score: totalScore,
      reason: reason,
    );
  }

  String _buildReason(
    JobItem job,
    List<String> matchedSkills,
    bool locationMatch,
    bool typeMatch,
    bool courseMatch,
  ) {
    final parts = <String>[];
    if (matchedSkills.isNotEmpty) {
      parts.add('Skills: ${matchedSkills.take(3).join(', ')}');
    }
    if (courseMatch) {
      parts.add('Course: $_studentCourse eligible');
    }
    if (locationMatch) {
      parts.add('Location fit');
    }
    if (typeMatch) {
      parts.add('Type: ${job.type}');
    }
    parts.add('History: ${job.matchScore}%');
    return parts.join(' | ');
  }

  String _buildProfileSummary() {
    final role = _assistantProfile.rolePreference ?? 'Open to explore';
    final skills =
        _assistantProfile.skills.isEmpty ? 'Skills TBD' : _assistantProfile.skills.take(4).join(', ');
    final location = _assistantProfile.workMode ??
        _assistantProfile.locationPreference ??
        'Any location';
    final type = _assistantProfile.jobType ?? 'Any type';
    final exp = _assistantProfile.experience ?? 'Fresher';
    final salary = _assistantProfile.salaryRange ?? 'Flexible';
    return 'Profile locked: $role | $skills | $location | $type | $exp | $salary.';
  }

  String? _buildImprovementTip(List<_AssistantJobResult> results) {
    if (results.isEmpty) {
      return null;
    }
    final topJob = results.first.job;
    final missing = topJob.skills
        .where(
          (skill) => !_assistantProfile.skills.any(
            (owned) => owned.toLowerCase() == skill.toLowerCase(),
          ),
        )
        .toList();
    if (missing.isEmpty) {
      return null;
    }
    return 'Improve profile: learn ${missing.take(2).join(' & ')} to unlock more roles.';
  }

  Future<void> _assistantReply(
    List<_JobAssistantMessage> responses,
  ) async {
    for (final message in responses) {
      setState(() => _assistantIsTyping = true);
      await Future.delayed(const Duration(milliseconds: 450));
      if (!mounted) {
        return;
      }
      setState(() {
        _assistantIsTyping = false;
        _assistantMessages.add(message);
      });
    }
  }

  Future<void> _handleAssistantSubmit([String? quickReply]) async {
    final input =
        (quickReply ?? _assistantController.text).trim();
    if (input.isEmpty) {
      return;
    }

    if (input.toLowerCase() == 'reset') {
      setState(_resetAssistant);
      return;
    }

    List<_JobAssistantMessage> responses = [];
    setState(() {
      _assistantMessages.add(_JobAssistantMessage(text: input, isUser: true));
      if (quickReply == null) {
        _assistantController.clear();
      }
      responses = _applyAssistantInput(input);
    });

    if (responses.isEmpty) {
      return;
    }

    await _assistantReply(responses);
  }

  List<_JobAssistantMessage> _applyAssistantInput(String input) {
    final responses = <_JobAssistantMessage>[];
    switch (_assistantStep) {
      case _AssistantStep.intent:
        _assistantProfile.rolePreference = _normalizeIntent(input);
        _assistantStep = _AssistantStep.skills;
        responses.add(
          const _JobAssistantMessage(
            text: 'Nice. What skills do you have? (comma separated)',
            isUser: false,
          ),
        );
        break;
      case _AssistantStep.skills:
        _assistantProfile.skills = _parseSkills(input);
        _assistantStep = _AssistantStep.preferences;
        responses.add(
          const _JobAssistantMessage(
            text:
                'What do you prefer? Remote/Onsite, salary expectation, Internship/Full-time.',
            isUser: false,
          ),
        );
        break;
      case _AssistantStep.preferences:
        _applyPreferences(input);
        _assistantStep = _AssistantStep.experience;
        responses.add(
          const _JobAssistantMessage(
            text: 'Are you a fresher or experienced?',
            isUser: false,
          ),
        );
        break;
      case _AssistantStep.experience:
        _assistantProfile.experience = input.trim().isEmpty ? 'Fresher' : input;
        _assistantStep = _AssistantStep.constraints;
        responses.add(
          const _JobAssistantMessage(
            text: 'Any specific company or location?',
            isUser: false,
          ),
        );
        break;
      case _AssistantStep.constraints:
        _applyConstraints(input);
        _assistantStep = _AssistantStep.recommendations;
        responses.add(
          _JobAssistantMessage(
            text: _buildProfileSummary(),
            isUser: false,
          ),
        );
        final matchResult = _assistantMatches();
        if (matchResult.results.isEmpty) {
          responses.add(
            const _JobAssistantMessage(
              text:
                  'I could not find matches yet. Try refining skills or type "reset" to start over.',
              isUser: false,
            ),
          );
          break;
        }
        responses.add(
          _JobAssistantMessage(
            text: matchResult.broadened
                ? 'I broadened the search to find matches. Here are the best jobs below.'
                : 'Here are the best Scion jobs for you below.',
            isUser: false,
            results: matchResult.results,
          ),
        );
        final improvement = _buildImprovementTip(matchResult.results);
        if (improvement != null) {
          responses.add(_JobAssistantMessage(text: improvement, isUser: false));
        }
        responses.add(
          const _JobAssistantMessage(
            text:
                'Want higher salary or easier roles? Reply with a preference or type "reset".',
            isUser: false,
          ),
        );
        break;
      case _AssistantStep.recommendations:
        _applyPreferences(input);
        _applyConstraints(input);
        final matchResult = _assistantMatches();
        responses.add(
          _JobAssistantMessage(
            text: 'Updated matches based on your new preference below.',
            isUser: false,
            results: matchResult.results,
          ),
        );
        break;
    }
    return responses;
  }

  void _showMatchDetails(BuildContext context, _AssistantJobResult result) {
    showDialog(
      context: context,
      builder: (_) => DetailModal(
        title: result.job.title,
        subtitle: result.job.company,
        description: result.reason,
        details: {
          'Company': result.job.company,
          'Location': result.job.location,
          'Salary': result.job.salary,
          'Job type': result.job.type,
          'Match score': '${result.score}%',
          'Skills': result.job.skills.join(', '),
          'Course eligibility': result.job.eligibleCourses.join(', '),
        },
        tags: [result.job.type],
        actionLabel: 'Quick apply',
        onAction: () {
          Navigator.pop(context);
          _applyJob(context, result.job);
        },
      ),
    );
  }

  void _applyJob(BuildContext context, JobItem job) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Applied to ${job.title} at ${job.company}')),
    );
  }

  Widget _buildAssistantBubble(
    BuildContext context, {
    required String text,
    required bool isUser,
  }) {
    final alignment = isUser ? Alignment.centerRight : Alignment.centerLeft;
    final color =
        isUser ? AppColors.teal.withOpacity(0.12) : AppColors.mint;
    final textColor = isUser ? AppColors.teal : AppColors.slate;
    return Align(
      alignment: alignment,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          text,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: textColor,
                height: 1.3,
              ),
        ),
      ),
    );
  }

  Widget _buildAssistantResults(
    BuildContext context,
    _JobAssistantMessage message,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (message.text.isNotEmpty)
          _buildAssistantBubble(
            context,
            text: message.text,
            isUser: false,
          ),
        ...message.results.map(
          (result) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _buildAssistantJobCard(context, result),
          ),
        ),
      ],
    );
  }

  Widget _buildAssistantJobCard(
    BuildContext context,
    _AssistantJobResult result,
  ) {
    final job = result.job;
    final matchColor = _matchColor(result.score);
    return AppCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  job.title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: matchColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${result.score}% match',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: matchColor,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '${job.company} | ${job.location}',
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: AppColors.slate),
          ),
          const SizedBox(height: 4),
          Text(
            '${job.salary} | ${job.type}',
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: AppColors.slate),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: job.skills
                .take(3)
                .map((skill) => TagChip(label: skill))
                .toList(),
          ),
          const SizedBox(height: 8),
          Text(
            result.reason,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: AppColors.slate),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              TextButton(
                onPressed: () => _showMatchDetails(context, result),
                child: const Text('Why this match'),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () => _applyJob(context, job),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.teal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                ),
                child: const Text(
                  'Quick apply',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTypingIndicator(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation(AppColors.teal),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            'Scion AI is typing...',
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: AppColors.slate),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final allJobTypes = jobsByType.keys.toList();
    final selectedJobs = jobsByType[_selectedJobType] ?? [];
    final suggestions = _assistantSuggestions();

    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(
            title: 'Smart Matching',
            subtitle: 'AI-ranked roles with explainable scores.',
          ),
          const SizedBox(height: 16),
          SectionHeader(
            title: 'Scion AI chat',
            subtitle: 'Answer step-by-step to get best-fit roles.',
          ),
          const SizedBox(height: 10),
          AppCard(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 320),
                  child: ListView.builder(
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    itemCount: _assistantMessages.length,
                    itemBuilder: (context, index) {
                      final message = _assistantMessages[index];
                      if (message.isTyping) {
                        return _buildTypingIndicator(context);
                      }
                      if (message.results.isNotEmpty) {
                        return _buildAssistantResults(context, message);
                      }
                      return _buildAssistantBubble(
                        context,
                        text: message.text,
                        isUser: message.isUser,
                      );
                    },
                  ),
                ),
                if (_assistantIsTyping) _buildTypingIndicator(context),
                if (suggestions.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: suggestions
                        .map(
                          (suggestion) => ActionChip(
                            label: Text(suggestion),
                            onPressed: () => _handleAssistantSubmit(suggestion),
                          ),
                        )
                        .toList(),
                  ),
                ],
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _assistantController,
                        decoration: const InputDecoration(
                          hintText: 'Type your answer...',
                        ),
                        onSubmitted: (_) => _handleAssistantSubmit(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () => _handleAssistantSubmit(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.teal,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                      ),
                      child: const Icon(Icons.send_rounded, color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Filter by job type',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: allJobTypes
                .map(
                  (jobType) => ChoiceChip(
                    label: Text(jobType),
                    selected: _selectedJobType == jobType,
                    onSelected: (selected) {
                      if (selected) {
                        setState(() => _selectedJobType = jobType);
                      }
                    },
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 24),
          SectionHeader(
            title: '$_selectedJobType opportunities',
            subtitle: '${selectedJobs.length} positions available.',
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 3,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.3,
            children: selectedJobs
                .map(
                  (job) => ItemCard(
                    title: job.title,
                    subtitle: job.company,
                    meta:
                        '${job.location} | ${job.salary} | ${job.type}',
                    status: '${job.matchScore}% match',
                    statusColor: _matchColor(job.matchScore),
                    skills: job.skills,
                    tags: [
                      'Eligible: ${job.eligibleCourses.join(', ')}',
                    ],
                    onViewTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => DetailModal(
                          title: job.title,
                          subtitle: job.company,
                          description:
                              'Explainable AI reasons for this match.',
                          details: {
                            'Company': job.company,
                            'Location': job.location,
                            'Salary': job.salary,
                            'Job Type': job.type,
                            'Match score': '${job.matchScore}%',
                            'Eligible courses':
                                job.eligibleCourses.join(', '),
                            'Required skills': job.skills.join(', '),
                          },
                          tags: [job.type],
                          actionLabel: 'Apply Now',
                          onAction: () {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content:
                                    Text('Applied to ${job.title} at ${job.company}'),
                              ),
                            );
                          },
                        ),
                      );
                    },
                    onApplyTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content:
                              Text('Applied to ${job.title} at ${job.company}'),
                        ),
                      );
                    },
                    onSaveTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Saved ${job.title}')),
                      );
                    },
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class StudentProfileScreen extends StatelessWidget {
  final String userName;
  final String userEmail;

  const StudentProfileScreen({
    super.key,
    this.userName = 'Aisha Verma',
    this.userEmail = 'aisha@test.com',
  });

  @override
  Widget build(BuildContext context) {
    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(
            title: 'Profile',
            subtitle: 'Showcase your strengths with transparent scoring.',
          ),
          const SizedBox(height: 16),
          AppCard(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: AppColors.teal.withOpacity(0.15),
                      child: const Icon(
                        Icons.person_rounded,
                        color: AppColors.teal,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          userName,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          userEmail,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: AppColors.slate),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Divider(),
                const SizedBox(height: 16),
                const InfoRow(label: 'Resume', value: 'Aisha_Verma_Resume.pdf'),
                const SizedBox(height: 12),
                const InfoRow(label: 'Course', value: 'B.Tech CSE'),
                const SizedBox(height: 12),
                const InfoRow(label: 'College', value: 'NIT Trichy'),
                const SizedBox(height: 12),
                const InfoRow(label: 'Graduation', value: '2026'),
                const SizedBox(height: 12),
                const InfoRow(label: 'Performance', value: '82/100'),
                const SizedBox(height: 12),
                const InfoRow(label: 'Projects', value: '4 active'),
                const SizedBox(height: 20),
                Text(
                  'Skills',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                const Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    TagChip(label: 'React'),
                    TagChip(label: 'Flutter'),
                    TagChip(label: 'UI Design'),
                    TagChip(label: 'Data Structures'),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  'Projects',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                const Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    TagChip(label: 'Campus Hiring Portal'),
                    TagChip(label: 'AI Interview Coach'),
                    TagChip(label: 'Portfolio Builder'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
