import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../models/data_models.dart';
import '../../common/widgets/content_scroll.dart';
import '../../common/widgets/page_header.dart';
import '../../common/widgets/section_header.dart';
import '../../common/widgets/stat_card.dart';
import '../../common/widgets/status_pill.dart';
import '../../common/widgets/tag_chip.dart';
import '../../common/widgets/app_card.dart';
import '../../common/widgets/action_button.dart';
import '../../common/widgets/info_row.dart';
import '../../common/widgets/setting_toggle.dart';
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
  ApplicationItem(
    name: 'IIT Delhi',
    stage: 'Applied',
    status: 'Under Review',
  ),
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
            trailing: StatusPill.fromStatus('Email Verified'),
          ),
          const SizedBox(height: 16),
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
          const SizedBox(height: 24),
          SectionHeader(
            title: 'Quick actions',
            subtitle: 'Jump to the next step in 1 tap.',
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: const [
              ActionButton(
                label: 'Explore colleges',
                icon: Icons.search_rounded,
                filled: true,
              ),
              ActionButton(
                label: 'Track applications',
                icon: Icons.folder_open_rounded,
              ),
              ActionButton(
                label: 'Open messages',
                icon: Icons.chat_bubble_outline_rounded,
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
      return exploreColleges.where((item) => _parseFee(item.fees) <= 2.0).toList();
    }
    if (selectedRequirement == 'High Intake') {
      return exploreColleges.where((item) => _parseInt(item.intake) >= 280).toList();
    }
    return exploreColleges;
  }

  List<FeedItem> _jobFeed() {
    return studentFeed.where((item) => item.tag == 'Job').toList();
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
                    description: 'Enable search and recommendations for colleges.',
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
                  child: Text('College search is currently turned off in settings.'),
                );
              }

              return LayoutBuilder(
                builder: (context, constraints) {
                  final cardWidth = constraints.maxWidth >= 900
                      ? 360.0
                      : constraints.maxWidth;
                  return Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    children: colleges
                        .map(
                          (college) => SizedBox(
                            width: cardWidth,
                            child: CollegeCard(data: college),
                          ),
                        )
                        .toList(),
                  );
                },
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
                  child: Text('Job search is currently turned off in settings.'),
                );
              }
              return Column(
                children: jobs
                    .map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: FeedCard(item: item),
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
                    description: 'Turn on/off job discovery and hiring updates.',
                    value: value,
                    onChanged: (next) {
                      setStudentJobSearchEnabled(next);
                    },
                  ),
                ),
                const Divider(height: 32),
                ValueListenableBuilder<String>(
                  valueListenable: studentRequirementPreset,
                  builder: (context, value, _) => DropdownButtonFormField<String>(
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
                      DropdownMenuItem(value: 'Low Fees', child: Text('Low Fees')),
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
          Column(
            children: studentApplications
                .map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: ApplicationCard(item: item),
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
          Column(
            children: studentChatThreads
                .map(
                  (thread) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: ChatCard(thread: thread),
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
          Column(
            children: studentSaved
                .map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: SavedCard(item: item),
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
