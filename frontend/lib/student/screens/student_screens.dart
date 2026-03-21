import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../models/data_models.dart';
import '../../common/widgets/content_scroll.dart';
import '../../common/widgets/page_header.dart';
import '../../common/widgets/section_header.dart';
import '../../common/widgets/stat_card.dart';
import '../../common/widgets/tag_chip.dart';
import '../../common/widgets/app_card.dart';
import '../../common/widgets/action_button.dart';
import '../../common/widgets/info_row.dart';
import '../../common/widgets/setting_toggle.dart';
import '../../common/widgets/status_ribbon.dart';
import '../../common/widgets/grid_card.dart';
import '../../common/widgets/item_card.dart';
import '../../common/widgets/detail_modal.dart';
import '../../common/feature_flags.dart';
import '../widgets/student_cards.dart';

// Demo data for student screens
final List<FeedItem> studentFeed = const [
  FeedItem(
    title: 'IIT Delhi',
    subtitle: 'B.Tech CSE | Placement 98%',
    tag: 'College',
    meta: 'Fees 2.2L | Intake 320',
    status: 'Open',
  ),
  FeedItem(
    title: 'Frontend Intern - Google',
    subtitle: 'Bengaluru | 12 LPA',
    tag: 'Job',
    meta: 'Apply by Apr 10',
    status: 'Hiring',
  ),
  FeedItem(
    title: 'NIT Trichy',
    subtitle: 'B.Tech IT | Placement 94%',
    tag: 'College',
    meta: 'Fees 1.8L | Intake 280',
    status: 'Limited',
  ),
];

final List<ApplicationItem> studentApplications = const [
  ApplicationItem(name: 'IIT Delhi', stage: 'Applied', status: 'Under Review'),
  ApplicationItem(name: 'Google', stage: 'Interview', status: 'Shortlisted'),
  ApplicationItem(name: 'TCS', stage: 'Applied', status: 'Rejected'),
];

final List<ExploreCardData> exploreColleges = const [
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

final List<SavedItem> studentSaved = const [
  SavedItem(title: 'IIT Delhi', subtitle: 'B.Tech CSE | Open'),
  SavedItem(title: 'Google Frontend Intern', subtitle: 'Bengaluru | 12 LPA'),
];

final List<ChatThread> studentChatThreads = const [
  ChatThread(
    name: 'IIT Delhi Admissions',
    snippet: 'Please upload your latest mark sheet.',
    time: '2h',
    tag: 'College',
  ),
  ChatThread(
    name: 'Google Recruiter',
    snippet: 'Interview slots are open for next week.',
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
  ),
  JobItem(
    company: 'Microsoft',
    title: 'Backend Developer',
    location: 'Hyderabad',
    salary: '11-14 LPA',
    type: 'Software Engineering',
  ),
];

final List<JobItem> dataAnalyticsJobs = const [
  JobItem(
    company: 'Amazon',
    title: 'Data Analyst',
    location: 'Bengaluru',
    salary: '10-12 LPA',
    type: 'Data Analytics',
  ),
  JobItem(
    company: 'Flipkart',
    title: 'Business Analyst',
    location: 'Mumbai',
    salary: '9-11 LPA',
    type: 'Data Analytics',
  ),
];

final List<JobItem> designJobs = const [
  JobItem(
    company: 'Adobe',
    title: 'UX Designer',
    location: 'Remote',
    salary: '10-13 LPA',
    type: 'Design',
  ),
];

final List<JobItem> productManagementJobs = const [
  JobItem(
    company: 'Uber',
    title: 'Associate Product Manager',
    location: 'Gurugram',
    salary: '12-14 LPA',
    type: 'Product Management',
  ),
];

final List<JobItem> internshipJobs = const [
  JobItem(
    company: 'Google',
    title: 'Summer Intern - Engineering',
    location: 'Bengaluru',
    salary: '25k/month',
    type: 'Internship',
  ),
];

// All job categories
final Map<String, List<JobItem>> jobsByType = {
  'Software Engineering': softwareEngineeringJobs,
  'Data Analytics': dataAnalyticsJobs,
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

  const JobItem({
    required this.company,
    required this.title,
    required this.location,
    required this.salary,
    required this.type,
  });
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
            title: 'Student Home',
            subtitle: 'Explore colleges and jobs, then track your progress.',
            trailing: StatusRibbon(
              label: 'Account Status',
              status: 'Email Verified',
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
                value: '3',
                helper: '2 under review',
                icon: Icons.folder_rounded,
                tint: AppColors.info,
              ),
              StatCard(
                label: 'Saved items',
                value: '6',
                helper: 'Colleges and roles',
                icon: Icons.bookmark_rounded,
                tint: AppColors.amber,
              ),
              StatCard(
                label: 'Unread messages',
                value: '4',
                helper: 'From colleges and recruiters',
                icon: Icons.chat_bubble_rounded,
                tint: AppColors.coral,
              ),
            ],
          ),
          const SizedBox(height: 24),
          SectionHeader(
            title: 'Alerts',
            subtitle: 'Stay ahead of campus hiring windows.',
          ),
          const SizedBox(height: 12),
          AppCard(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  height: 48,
                  width: 48,
                  decoration: BoxDecoration(
                    color: AppColors.teal.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.campaign_rounded,
                    color: AppColors.teal,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '5 companies are hiring now',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Shortlist your top 2 roles today.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.slate,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                ActionButton(
                  label: 'View roles',
                  icon: Icons.arrow_forward_rounded,
                  filled: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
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
            children: [
              GridCard(
                title: 'Explore',
                subtitle: '3 colleges available',
                icon: Icons.search_rounded,
                iconColor: AppColors.teal,
                badge: 3,
                badgeLabel: 'open',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Explore colleges now')),
                  );
                },
              ),
              GridCard(
                title: 'Applications',
                subtitle: '3 in progress',
                icon: Icons.folder_open_rounded,
                iconColor: AppColors.info,
                badge: 2,
                badgeLabel: 'pending',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('View applications')),
                  );
                },
              ),
              GridCard(
                title: 'Messages',
                subtitle: '2 chat threads',
                icon: Icons.chat_bubble_outline_rounded,
                iconColor: AppColors.coral,
                badge: 4,
                badgeLabel: 'unread',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Open messages')),
                  );
                },
              ),
              GridCard(
                title: 'Saved',
                subtitle: '6 items saved',
                icon: Icons.bookmark_rounded,
                iconColor: AppColors.amber,
                badge: 6,
                badgeLabel: 'saved',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('View saved items')),
                  );
                },
              ),
              GridCard(
                title: 'Hiring',
                subtitle: '5 companies active',
                icon: Icons.work_rounded,
                iconColor: AppColors.teal,
                badge: 5,
                badgeLabel: 'companies',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('View hiring companies')),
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
            title: 'Feed',
            subtitle: 'Colleges and roles matched to your interests.',
          ),
          const SizedBox(height: 12),
          Column(
            children: studentFeed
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
    final selectedRequirement = studentRequirementPreset.value;

    if (selectedRequirement == 'High Placement') {
      return exploreColleges
          .where((item) => _parsePercent(item.placement) >= 95)
          .toList();
    }
    if (selectedRequirement == 'Low Fees') {
      return exploreColleges
          .where((item) => _parseFee(item.fees) <= 2.0)
          .toList();
    }
    if (selectedRequirement == 'High Intake') {
      return exploreColleges
          .where((item) => _parseInt(item.intake) >= 280)
          .toList();
    }
    return exploreColleges;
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
            title: 'Explore',
            subtitle: 'Search colleges or jobs with quick filters.',
          ),
          const SizedBox(height: 16),
          TextField(
            decoration: InputDecoration(
              hintText: 'Search colleges, roles, or companies',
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
                    title: 'College Search',
                    description:
                        'Enable search and recommendations for colleges.',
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
                    title: 'Job Search',
                    description: 'Enable job discovery and instant role cards.',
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
          Text(
            'College search as per your requirement',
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
                  selected: selectedRequirement == 'All',
                  onSelected: (_) {
                    setStudentRequirementPreset('All');
                    setState(() {});
                  },
                ),
                ChoiceChip(
                  label: const Text('High Placement'),
                  selected: selectedRequirement == 'High Placement',
                  onSelected: (_) {
                    setStudentRequirementPreset('High Placement');
                    setState(() {});
                  },
                ),
                ChoiceChip(
                  label: const Text('Low Fees'),
                  selected: selectedRequirement == 'Low Fees',
                  onSelected: (_) {
                    setStudentRequirementPreset('Low Fees');
                    setState(() {});
                  },
                ),
                ChoiceChip(
                  label: const Text('High Intake'),
                  selected: selectedRequirement == 'High Intake',
                  onSelected: (_) {
                    setStudentRequirementPreset('High Intake');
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
              ActionChip(label: const Text('Course'), onPressed: () {}),
              ActionChip(label: const Text('Budget'), onPressed: () {}),
              ActionChip(label: const Text('Location'), onPressed: () {}),
              ActionChip(label: const Text('Open seats'), onPressed: () {}),
            ],
          ),
          const SizedBox(height: 24),
          SectionHeader(
            title: 'College cards',
            subtitle: 'View, apply, or start a conversation.',
          ),
          const SizedBox(height: 12),
          ValueListenableBuilder<bool>(
            valueListenable: studentCollegeSearchEnabled,
            builder: (context, enabled, _) {
              if (!enabled) {
                return const AppCard(
                  child: Text(
                    'College search is currently turned off in settings.',
                  ),
                );
              }

              return GridView.count(
                crossAxisCount: 3,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: colleges
                    .map(
                      (college) => ItemCard(
                        title: college.name,
                        subtitle: college.course,
                        meta: '${college.fees} | Placement ${college.placement}',
                        status: college.status,
                        tags: ['${college.location}', 'Intake: ${college.intake}'],
                        onViewTap: () {
                          showDialog(
                            context: context,
                            builder: (_) => DetailModal(
                              title: college.name,
                              subtitle: college.course,
                              description: 'A leading institution offering quality education.',
                              details: {
                                'Course': college.course,
                                'Fees': college.fees,
                                'Placement': '${college.placement}%',
                                'Intake': college.intake,
                                'Location': college.location,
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
            title: 'Job cards',
            subtitle: 'Instant role list based on your profile.',
          ),
          const SizedBox(height: 12),
          ValueListenableBuilder<bool>(
            valueListenable: studentJobSearchEnabled,
            builder: (context, enabled, _) {
              if (!enabled) {
                return const AppCard(
                  child: Text(
                    'Job search is currently turned off in settings.',
                  ),
                );
              }
              return GridView.count(
                crossAxisCount: 3,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: jobs
                    .map(
                      (job) => ItemCard(
                        title: job.title,
                        subtitle: job.company,
                        meta: '${job.location} | ${job.salary}',
                        status: job.type,
                        tags: [],
                        onViewTap: () {
                          showDialog(
                            context: context,
                            builder: (_) => DetailModal(
                              title: job.title,
                              subtitle: job.company,
                              description: 'An exciting opportunity to grow your career.',
                              details: {
                                'Company': job.company,
                                'Location': job.location,
                                'Salary': job.salary,
                                'Job Type': job.type,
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
            subtitle: 'Control search visibility for your student account.',
          ),
          const SizedBox(height: 16),
          AppCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                ValueListenableBuilder<bool>(
                  valueListenable: studentCollegeSearchEnabled,
                  builder: (context, value, _) => SettingToggle(
                    title: 'Search Colleges',
                    description:
                        'Turn on/off college search according to requirements.',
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
                    title: 'Look for Jobs',
                    description:
                        'Turn on/off job discovery and hiring updates.',
                    value: value,
                    onChanged: (next) {
                      setStudentJobSearchEnabled(next);
                    },
                  ),
                ),
                const Divider(height: 32),
                ValueListenableBuilder<String>(
                  valueListenable: studentRequirementPreset,
                  builder: (context, value, _) =>
                      DropdownButtonFormField<String>(
                        value: value,
                        decoration: const InputDecoration(
                          labelText: 'Default College Requirement',
                        ),
                        items: const [
                          DropdownMenuItem(value: 'All', child: Text('All')),
                          DropdownMenuItem(
                            value: 'High Placement',
                            child: Text('High Placement'),
                          ),
                          DropdownMenuItem(
                            value: 'Low Fees',
                            child: Text('Low Fees'),
                          ),
                          DropdownMenuItem(
                            value: 'High Intake',
                            child: Text('High Intake'),
                          ),
                        ],
                        onChanged: (next) {
                          if (next != null) {
                            setStudentRequirementPreset(next);
                          }
                        },
                      ),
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
            subtitle: 'Track every application and move forward fast.',
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 3,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.1,
            children: studentApplications
                .map(
                  (app) => ItemCard(
                    title: app.name,
                    subtitle: app.stage,
                    meta: 'Status: ${app.status}',
                    statusColor: app.status == 'Shortlisted'
                        ? AppColors.teal
                        : app.status == 'Rejected'
                            ? AppColors.coral
                            : AppColors.amber,
                    onViewTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => DetailModal(
                          title: app.name,
                          subtitle: app.stage,
                          description: 'Your application details and progress.',
                          details: {
                            'Stage': app.stage,
                            'Status': app.status,
                            'Applied': 'Jan 15, 2024',
                          },
                          tags: [app.status],
                          actionLabel: 'View More',
                        ),
                      );
                    },
                    onApplyTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Update application - ${app.name}')),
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
            subtitle: 'Chat with colleges and recruiters.',
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 3,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 0.95,
            children: studentChatThreads
                .map(
                  (thread) => ItemCard(
                    title: thread.name,
                    subtitle: thread.snippet,
                    meta: thread.time,
                    status: thread.tag,
                    statusColor: thread.tag == 'College'
                        ? AppColors.teal
                        : AppColors.coral,
                    onViewTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => DetailModal(
                          title: thread.name,
                          subtitle: thread.tag,
                          description: thread.snippet,
                          details: {
                            'Type': thread.tag,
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
            title: 'Saved',
            subtitle: 'Keep your short list close.',
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 3,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.15,
            children: studentSaved
                .map(
                  (item) => ItemCard(
                    title: item.title,
                    subtitle: item.subtitle,
                    onViewTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => DetailModal(
                          title: item.title,
                          subtitle: item.subtitle,
                          description: 'A saved item from your search.',
                          details: {
                            'Type': 'Saved Item',
                            'Saved': 'Recently',
                          },
                          tags: ['Saved'],
                          actionLabel: 'Apply Now',
                        ),
                      );
                    },
                    onApplyTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Apply to ${item.title}')),
                      );
                    },
                    onSaveTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Removed ${item.title} from saved')),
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

  @override
  Widget build(BuildContext context) {
    final allJobTypes = jobsByType.keys.toList();
    final selectedJobs = jobsByType[_selectedJobType] ?? [];

    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(
            title: 'Jobs',
            subtitle: 'Explore opportunities by job type.',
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
            childAspectRatio: 1.05,
            children: selectedJobs
                .map(
                  (job) => ItemCard(
                    title: job.title,
                    subtitle: job.company,
                    meta: '${job.location} | ${job.salary}',
                    status: job.type,
                    statusColor: AppColors.teal,
                    onViewTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => DetailModal(
                          title: job.title,
                          subtitle: job.company,
                          description: 'An exciting opportunity to grow your career.',
                          details: {
                            'Company': job.company,
                            'Location': job.location,
                            'Salary': job.salary,
                            'Job Type': job.type,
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
            subtitle: 'Showcase your strengths in one place.',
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
                const InfoRow(label: 'College', value: 'NIT Trichy'),
                const SizedBox(height: 12),
                const InfoRow(label: 'Graduation', value: '2026'),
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
              ],
            ),
          ),
        ],
      ),
    );
  }
}
