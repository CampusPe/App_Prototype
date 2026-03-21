import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../models/data_models.dart';
import '../../common/widgets/content_scroll.dart';
import '../../common/widgets/page_header.dart';
import '../../common/widgets/section_header.dart';
import '../../common/widgets/app_card.dart';
import '../../common/widgets/stat_card.dart';
import '../../common/widgets/action_button.dart';
import '../../common/widgets/setting_toggle.dart';
import '../../common/widgets/info_row.dart';
import '../../common/widgets/status_ribbon.dart';
import '../../common/widgets/grid_card.dart';
import '../../common/widgets/item_card.dart';
import '../../common/widgets/detail_modal.dart';
import '../../common/feature_flags.dart';
import '../../common/profile_store.dart';
import '../../common/role_toggles.dart';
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
  State<CompanyDashboardScreen> createState() => _CompanyDashboardScreenState();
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
              trailing: StatusRibbon(
                label: 'Hiring Status',
                status: hiringActive ? 'Open to Hire' : 'Hiring Paused',
                backgroundColor: hiringActive
                    ? AppColors.teal
                    : AppColors.slate,
              ),
            ),
          ),
          const SizedBox(height: 20),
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
          const SizedBox(height: 32),
          SectionHeader(
            title: 'Quick actions',
            subtitle: 'Manage your recruitment process.',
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
                title: 'Roles',
                subtitle: '2 open positions',
                icon: Icons.work_rounded,
                iconColor: AppColors.teal,
                badge: 2,
                badgeLabel: 'open',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Navigate to Roles')),
                  );
                },
              ),
              GridCard(
                title: 'Colleges',
                subtitle: '6 connected',
                icon: Icons.apartment_rounded,
                iconColor: AppColors.info,
                badge: 3,
                badgeLabel: 'pending',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Navigate to Colleges')),
                  );
                },
              ),
              GridCard(
                title: 'Candidates',
                subtitle: '42 total candidates',
                icon: Icons.people_alt_rounded,
                iconColor: AppColors.coral,
                badge: 12,
                badgeLabel: 'shortlisted',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Navigate to Candidates')),
                  );
                },
              ),
              GridCard(
                title: 'Invitations',
                subtitle: '2 pending',
                icon: Icons.mail_rounded,
                iconColor: AppColors.amber,
                badge: 2,
                badgeLabel: 'pending',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Navigate to Invitations')),
                  );
                },
              ),
              GridCard(
                title: 'Messages',
                subtitle: '2 chat threads',
                icon: Icons.chat_bubble_rounded,
                iconColor: AppColors.teal,
                badge: 1,
                badgeLabel: 'unread',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Navigate to Messages')),
                  );
                },
              ),
              GridCard(
                title: 'Settings',
                subtitle: 'Configure your profile',
                icon: Icons.settings_rounded,
                iconColor: AppColors.slate,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Navigate to Settings')),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 32),
          ValueListenableBuilder<bool>(
            valueListenable: companyCampusHiringEnabled,
            builder: (context, campusHiringOn, _) {
              if (!campusHiringOn) {
                return const SizedBox.shrink();
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionHeader(
                    title: 'Campus Hiring',
                    subtitle: 'Active campus recruitment drives.',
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
                        title: 'IIT Delhi',
                        subtitle: '15 applications',
                        icon: Icons.apartment_rounded,
                        iconColor: AppColors.teal,
                        badge: 15,
                        badgeLabel: 'applications',
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('View IIT Delhi campus drive')),
                          );
                        },
                      ),
                      GridCard(
                        title: 'BITS Pilani',
                        subtitle: '8 applications',
                        icon: Icons.apartment_rounded,
                        iconColor: AppColors.info,
                        badge: 8,
                        badgeLabel: 'applications',
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('View BITS Pilani campus drive')),
                          );
                        },
                      ),
                      GridCard(
                        title: 'NIT Trichy',
                        subtitle: '5 applications',
                        icon: Icons.apartment_rounded,
                        iconColor: AppColors.coral,
                        badge: 5,
                        badgeLabel: 'applications',
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('View NIT Trichy campus drive')),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                ],
              );
            },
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
          GridView.count(
            crossAxisCount: 3,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.1,
            children: _roles
                .map(
                  (role) => ItemCard(
                    title: role.title,
                    subtitle: role.jobType,
                    meta: role.salary,
                    status: role.accepting ? 'Accepting' : 'Closed',
                    statusColor: role.accepting
                        ? AppColors.teal
                        : AppColors.slate,
                    onViewTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => DetailModal(
                          title: role.title,
                          subtitle: role.jobType,
                          description: 'View and manage this job role.',
                          details: {
                            'Job Type': role.jobType,
                            'Salary': role.salary,
                            'Status': role.accepting ? 'Accepting' : 'Closed',
                          },
                          tags: [role.accepting ? 'Accepting' : 'Closed'],
                          actionLabel: 'Toggle Status',
                        ),
                      );
                    },
                    onApplyTap: () {
                      setState(() {
                        role.accepting = !role.accepting;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '${role.title} is now ${role.accepting ? 'accepting' : 'closed'}',
                          ),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Campus Hiring'),
              ValueListenableBuilder<bool>(
                valueListenable: companyCampusHiringEnabled,
                builder: (context, value, _) => Switch(
                  value: value,
                  onChanged: (newValue) {
                    setCompanyCampusHiringEnabled(newValue);
                  },
                  activeColor: AppColors.teal,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ValueListenableBuilder<bool>(
            valueListenable: companyCampusHiringEnabled,
            builder: (context, campusHiringOn, _) {
              if (!campusHiringOn) {
                return const AppCard(
                  child: Text(
                    'Campus hiring is off. Turn it on to see available colleges.',
                  ),
                );
              }

              return GridView.count(
                crossAxisCount: 3,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 1.2,
                children: companyColleges
                    .map(
                      (college) => ItemCard(
                        title: college.name,
                        subtitle: college.status,
                        meta: 'Campus hiring opportunity',
                        status: college.status,
                        statusColor: college.status == 'Open'
                            ? AppColors.teal
                            : AppColors.amber,
                        tags: ['College'],
                        onViewTap: () {
                          showDialog(
                            context: context,
                            builder: (_) => DetailModal(
                              title: college.name,
                              subtitle: college.status,
                              description: 'Campus hiring opportunity details.',
                              details: {
                                'Status': college.status,
                                'Type': 'Campus Hiring',
                              },
                              tags: ['College', college.status],
                              actionLabel: 'Send Invite',
                            ),
                          );
                        },
                        onApplyTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Send invite to ${college.name}'),
                            ),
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
          GridView.count(
            crossAxisCount: 3,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.05,
            children: companyCandidates
                .map(
                  (candidate) => ItemCard(
                    title: candidate.name,
                    subtitle: candidate.course,
                    meta: 'Student',
                    skills: candidate.skills,
                    onViewTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => DetailModal(
                          title: candidate.name,
                          subtitle: candidate.course,
                          description: 'Candidate profile and qualifications.',
                          details: {
                            'Course': candidate.course,
                            'Type': 'Student',
                          },
                          tags: candidate.skills.take(2).toList(),
                          actionLabel: 'Send Offer',
                        ),
                      );
                    },
                    onApplyTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Send offer to ${candidate.name}'),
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
    try {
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

      if (!mounted) return;

      _nameController.text = data['name'] ?? widget.companyName;
      _emailController.text = data['email'] ?? widget.companyEmail;
      _industryController.text = data['industry'] ?? 'Product & SaaS';
      _openRolesController.text = data['open_roles'] ?? '2 Active';
      _locationsController.text = data['locations'] ?? 'Bengaluru, Pune';
      _partnersController.text = data['partners'] ?? '6 Colleges';

      setState(() {
        _loading = false;
      });
    } catch (e) {
      debugPrint('Error loading profile: $e');
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  Future<void> _saveProfile() async {
    try {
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

      if (!mounted) return;

      setState(() {
        _editing = false;
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Company profile updated')));
    } catch (e) {
      debugPrint('Error saving profile: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to save profile (web limitation)'),
        ),
      );
    }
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
                    decoration: const InputDecoration(
                      labelText: 'Company Name',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _emailController,
                    decoration: const InputDecoration(
                      labelText: 'Contact Email',
                    ),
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
                    decoration: const InputDecoration(
                      labelText: 'Hiring Locations',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _partnersController,
                    decoration: const InputDecoration(
                      labelText: 'Campus Partners',
                    ),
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
                  InfoRow(
                    label: 'Open Roles',
                    value: _openRolesController.text,
                  ),
                  const SizedBox(height: 12),
                  InfoRow(
                    label: 'Hiring Locations',
                    value: _locationsController.text,
                  ),
                  const SizedBox(height: 12),
                  InfoRow(
                    label: 'Campus Partners',
                    value: _partnersController.text,
                  ),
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
  void initState() {
    super.initState();
    RoleToggles.loadToggles();
  }

  @override
  Widget build(BuildContext context) {
    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(
            title: 'Settings',
            subtitle: 'Global visibility toggles for your company.',
          ),
          const SizedBox(height: 16),
          AppCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                ValueListenableBuilder<bool>(
                  valueListenable: RoleToggles.companyHiringActive,
                  builder: (context, value, _) => SettingToggle(
                    title: 'Campus Hiring Active',
                    description:
                        'Signal that your company is actively hiring students from colleges.',
                    value: value,
                    onChanged: (next) {
                      RoleToggles.setCompanyHiringActive(next);
                    },
                  ),
                ),
                const Divider(height: 32),
                ValueListenableBuilder<bool>(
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
              ],
            ),
          ),
        ],
      ),
    );
  }
}
