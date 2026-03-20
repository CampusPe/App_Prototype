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
import '../../common/widgets/info_row.dart';
import '../../common/feature_flags.dart';
import '../../common/profile_store.dart';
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
  @override
  Widget build(BuildContext context) {
    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ValueListenableBuilder<bool>(
            valueListenable: companyInstantHiringEnabled,
            builder: (context, hiringActive, _) => PageHeader(
              title: 'Company Dashboard',
              subtitle: 'Quick overview of hiring operations.',
              trailing: StatusPill.fromStatus(
                hiringActive ? 'Hiring Active' : 'Hiring Paused',
              ),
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
          ValueListenableBuilder<bool>(
            valueListenable: companyInstantHiringEnabled,
            builder: (context, hiringActive, _) => AppCard(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Instant Hiring',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 8),
                        StatusPill.fromStatus(hiringActive ? 'Open' : 'Closed'),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Use Settings to instantly enable or pause company hiring visibility.',
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(color: AppColors.slate),
                    ),
                  ),
                ],
              ),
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
          ValueListenableBuilder<bool>(
            valueListenable: companyInstantHiringEnabled,
            builder: (context, enabled, _) {
              if (!enabled) {
                return const AppCard(
                  child: Text(
                    'Instant hiring is off. Turn it on in Settings to get colleges.',
                  ),
                );
              }

              return Column(
                children: companyColleges
                    .map(
                      (college) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: CompanyCollegeCard(college: college),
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

class CompanyProfileScreen extends StatefulWidget {
  final String companyName;
  final String companyEmail;

  const CompanyProfileScreen({
    super.key,
    this.companyName = 'TechNova Pvt Ltd',
    this.companyEmail = 'hiring@technova.com',
  });

  @override
  State<CompanyProfileScreen> createState() => _CompanyProfileScreenState();
}

class _CompanyProfileScreenState extends State<CompanyProfileScreen> {
  bool _editing = false;
  bool _loading = true;

  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _industryController;
  late final TextEditingController _openRolesController;
  late final TextEditingController _locationsController;
  late final TextEditingController _partnersController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _industryController = TextEditingController();
    _openRolesController = TextEditingController();
    _locationsController = TextEditingController();
    _partnersController = TextEditingController();
    _loadProfile();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _industryController.dispose();
    _openRolesController.dispose();
    _locationsController.dispose();
    _partnersController.dispose();
    super.dispose();
  }

  Future<void> _loadProfile() async {
    final data = await loadProfileData(
      role: 'company',
      identity: widget.companyEmail,
      defaults: {
        'name': widget.companyName,
        'email': widget.companyEmail,
        'industry': 'Product & SaaS',
        'open_roles': '2 Active',
        'locations': 'Bengaluru, Pune',
        'partners': '6 Colleges',
      },
    );

    _nameController.text = data['name'] ?? widget.companyName;
    _emailController.text = data['email'] ?? widget.companyEmail;
    _industryController.text = data['industry'] ?? 'Product & SaaS';
    _openRolesController.text = data['open_roles'] ?? '2 Active';
    _locationsController.text = data['locations'] ?? 'Bengaluru, Pune';
    _partnersController.text = data['partners'] ?? '6 Colleges';

    if (mounted) {
      setState(() {
        _loading = false;
      });
    }
  }

  Future<void> _saveProfile() async {
    await saveProfileData(
      role: 'company',
      identity: widget.companyEmail,
      values: {
        'name': _nameController.text,
        'email': _emailController.text,
        'industry': _industryController.text,
        'open_roles': _openRolesController.text,
        'locations': _locationsController.text,
        'partners': _partnersController.text,
      },
    );

    if (!mounted) {
      return;
    }

    setState(() {
      _editing = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Company profile updated')),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const ContentScroll(
        child: Center(child: CircularProgressIndicator()),
      );
    }

    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PageHeader(
            title: 'Profile',
            subtitle: 'Keep your company profile clear and updated.',
            trailing: ActionButton(
              label: _editing ? 'Cancel' : 'Edit',
              icon: _editing ? Icons.close_rounded : Icons.edit_rounded,
              onPressed: () {
                setState(() {
                  _editing = !_editing;
                });
              },
            ),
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
                        Icons.business_rounded,
                        color: AppColors.teal,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _nameController.text,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _emailController.text,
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
                if (_editing) ...[
                  TextField(
                    controller: _nameController,
                    decoration: const InputDecoration(labelText: 'Company Name'),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _emailController,
                    decoration: const InputDecoration(labelText: 'Contact Email'),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _industryController,
                    decoration: const InputDecoration(labelText: 'Industry'),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _openRolesController,
                    decoration: const InputDecoration(labelText: 'Open Roles'),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _locationsController,
                    decoration: const InputDecoration(labelText: 'Hiring Locations'),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _partnersController,
                    decoration: const InputDecoration(labelText: 'Campus Partners'),
                  ),
                  const SizedBox(height: 20),
                  ActionButton(
                    label: 'Save Profile',
                    icon: Icons.save_rounded,
                    filled: true,
                    onPressed: _saveProfile,
                  ),
                ] else ...[
                  InfoRow(label: 'Industry', value: _industryController.text),
                  const SizedBox(height: 12),
                  InfoRow(label: 'Open Roles', value: _openRolesController.text),
                  const SizedBox(height: 12),
                  InfoRow(
                    label: 'Hiring Locations',
                    value: _locationsController.text,
                  ),
                  const SizedBox(height: 12),
                  InfoRow(label: 'Campus Partners', value: _partnersController.text),
                ],
              ],
            ),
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
            child: ValueListenableBuilder<bool>(
              valueListenable: companyInstantHiringEnabled,
              builder: (context, value, _) => SettingToggle(
                title: 'Instant Hiring',
                description:
                    'Controls whether colleges can instantly view your hiring status.',
                value: value,
                onChanged: (next) {
                  setCompanyInstantHiringEnabled(next);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
