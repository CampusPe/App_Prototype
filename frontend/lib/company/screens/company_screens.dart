import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../models/data_models.dart';
import '../../common/widgets/content_scroll.dart';
import '../../common/widgets/page_header.dart';
import '../../common/widgets/section_header.dart';
import '../../common/widgets/app_card.dart';
import '../../common/widgets/status_pill.dart';
import '../../common/widgets/stat_card.dart';
import '../../common/widgets/action_button.dart';
import '../../common/widgets/setting_toggle.dart';
import '../widgets/company_cards.dart';

// Demo data for Company screens
final List<RoleItem> companyRoles = [
  RoleItem(
    title: 'Frontend Dev',
    jobType: 'Full-time',
    salary: '12 LPA',
    accepting: true,
  ),
  RoleItem(
    title: 'Data Analyst',
    jobType: 'Intern',
    salary: '8 LPA',
    accepting: true,
  ),
];

const List<CollegeItem> companyColleges = [
  CollegeItem(name: 'IIT Delhi', status: 'Open'),
  CollegeItem(name: 'BITS Pilani', status: 'Open'),
  CollegeItem(name: 'NIT Trichy', status: 'Limited'),
];

const List<CandidateItem> companyCandidates = [
  CandidateItem(
    name: 'Rahul Sharma',
    course: 'CSE',
    skills: ['React', 'Node', 'UI'],
  ),
  CandidateItem(
    name: 'Aisha Verma',
    course: 'IT',
    skills: ['Flutter', 'Dart', 'Firebase'],
  ),
];

const List<CompanyInviteItem> companyInvites = [
  CompanyInviteItem(
    college: 'IIT Delhi',
    role: 'Frontend Dev',
    status: 'Pending',
  ),
  CompanyInviteItem(
    college: 'BITS Pilani',
    role: 'Data Analyst',
    status: 'Accepted',
  ),
];

const List<ChatThread> companyThreads = [
  ChatThread(
    name: 'IIT Delhi Placement Cell',
    snippet: 'We have shared the candidate shortlist.',
    time: '4h',
    tag: 'College',
  ),
  ChatThread(
    name: 'Rahul Sharma',
    snippet: 'Thank you for the update!',
    time: '1d',
    tag: 'Candidate',
  ),
];

class CompanyDashboardScreen extends StatefulWidget {
  const CompanyDashboardScreen({super.key});

  @override
  State<CompanyDashboardScreen> createState() =>
      _CompanyDashboardScreenState();
}

class _CompanyDashboardScreenState extends State<CompanyDashboardScreen> {
  bool _companyHiringActive = true;

  @override
  Widget build(BuildContext context) {
    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PageHeader(
            title: 'Company Dashboard',
            subtitle: 'Quick overview of hiring operations.',
            trailing: StatusPill.fromStatus(
              _companyHiringActive ? 'Hiring Active' : 'Hiring Paused',
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: const [
              StatCard(
                label: 'Open roles',
                value: '2',
                helper: 'Both accepting applications',
                icon: Icons.work_rounded,
                tint: AppColors.teal,
              ),
              StatCard(
                label: 'Colleges connected',
                value: '6',
                helper: '3 invites pending',
                icon: Icons.apartment_rounded,
                tint: AppColors.info,
              ),
              StatCard(
                label: 'Candidates',
                value: '42',
                helper: '12 shortlisted',
                icon: Icons.people_alt_rounded,
                tint: AppColors.coral,
              ),
            ],
          ),
          const SizedBox(height: 24),
          SectionHeader(
            title: 'Hiring status',
            subtitle: 'Visibility signals seen by colleges.',
          ),
          const SizedBox(height: 12),
          AppCard(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hiring Active',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 8),
                      StatusPill.fromStatus(
                        _companyHiringActive ? 'Open' : 'Closed',
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Use Settings to toggle visibility. Roles remain controlled per item.',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: AppColors.slate),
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

class CompanyRolesScreen extends StatefulWidget {
  const CompanyRolesScreen({super.key});

  @override
  State<CompanyRolesScreen> createState() => _CompanyRolesScreenState();
}

class _CompanyRolesScreenState extends State<CompanyRolesScreen> {
  late List<RoleItem> _roles;

  @override
  void initState() {
    super.initState();
    _roles = List.from(companyRoles);
  }

  @override
  Widget build(BuildContext context) {
    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(
            title: 'Roles',
            subtitle: 'Control each role with clear toggles and actions.',
          ),
          const SizedBox(height: 16),
          Column(
            children: _roles
                .map(
                  (role) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: RoleCard(
                      role: role,
                      onToggle: (value) {
                        setState(() {
                          role.accepting = value;
                        });
                      },
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class CompanyCollegesScreen extends StatelessWidget {
  const CompanyCollegesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(
            title: 'Colleges',
            subtitle: 'Find colleges open for campus hiring.',
          ),
          const SizedBox(height: 16),
          Column(
            children: companyColleges
                .map(
                  (college) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: CompanyCollegeCard(college: college),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class CompanyCandidatesScreen extends StatelessWidget {
  const CompanyCandidatesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(
            title: 'Candidates',
            subtitle: 'Shortlist, hire, or chat with students.',
          ),
          const SizedBox(height: 16),
          Column(
            children: companyCandidates
                .map(
                  (candidate) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: CandidateCard(candidate: candidate),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class CompanyInvitationsScreen extends StatelessWidget {
  const CompanyInvitationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(
            title: 'Invitations',
            subtitle: 'Track invitations sent to colleges.',
          ),
          const SizedBox(height: 16),
          Column(
            children: companyInvites
                .map(
                  (invite) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: CompanyInviteCard(item: invite),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class CompanyMessagesScreen extends StatelessWidget {
  const CompanyMessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(
            title: 'Messages',
            subtitle: 'Chat with colleges and candidates.',
          ),
          const SizedBox(height: 16),
          Column(
            children: companyThreads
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

class CompanySettingsScreen extends StatefulWidget {
  const CompanySettingsScreen({super.key});

  @override
  State<CompanySettingsScreen> createState() => _CompanySettingsScreenState();
}

class _CompanySettingsScreenState extends State<CompanySettingsScreen> {
  bool _companyHiringActive = true;

  @override
  Widget build(BuildContext context) {
    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(
            title: 'Settings',
            subtitle: 'Global visibility toggle for your company.',
          ),
          const SizedBox(height: 16),
          AppCard(
            padding: const EdgeInsets.all(20),
            child: SettingToggle(
              title: 'Hiring Active',
              description: 'Controls whether colleges can view your roles.',
              value: _companyHiringActive,
              onChanged: (value) {
                setState(() {
                  _companyHiringActive = value;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
