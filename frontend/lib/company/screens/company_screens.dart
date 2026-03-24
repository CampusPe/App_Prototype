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
    requiredSkills: ['React', 'TypeScript', 'UI'],
    eligibleCourses: ['CSE', 'IT'],
  ),
  RoleItem(
    title: 'Data Analyst',
    jobType: 'Intern',
    salary: '8 LPA',
    accepting: true,
    requiredSkills: ['SQL', 'Python', 'BI'],
    eligibleCourses: ['CSE', 'IT', 'Statistics'],
  ),
];

const List<CompanyConnectionItem> companyConnections = [
  CompanyConnectionItem(
    college: 'IIT Delhi',
    status: 'Connected',
    roles: 'Frontend Dev, Data Analyst',
    connectionId: 'CON-501',
  ),
  CompanyConnectionItem(
    college: 'BITS Pilani',
    status: 'Invited',
    roles: 'Data Analyst',
    connectionId: 'CON-508',
  ),
  CompanyConnectionItem(
    college: 'NIT Trichy',
    status: 'Connected',
    roles: 'Frontend Dev',
    connectionId: 'CON-512',
  ),
];

const List<CompanyApplicationItem> companyApplications = [
  CompanyApplicationItem(
    name: 'Rahul Sharma',
    course: 'B.Tech CSE',
    role: 'Frontend Dev',
    stage: 'Review',
    status: 'Applied',
    skills: ['React', 'Node', 'UI'],
    applicationId: 'APP-2001',
  ),
  CompanyApplicationItem(
    name: 'Aisha Verma',
    course: 'B.Tech IT',
    role: 'Data Analyst',
    stage: 'Interview',
    status: 'Shortlisted',
    skills: ['Flutter', 'Dart', 'SQL'],
    applicationId: 'APP-2003',
  ),
  CompanyApplicationItem(
    name: 'Neha Singh',
    course: 'B.Tech CSE',
    role: 'Frontend Dev',
    stage: 'Offer',
    status: 'Selected',
    skills: ['React', 'UX', 'Testing'],
    applicationId: 'APP-2006',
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
    snippet: 'We have shared the application shortlist.',
    time: '4h',
    tag: 'College',
  ),
  ChatThread(
    name: 'Application Thread | Rahul Sharma',
    snippet: 'Interview feedback is now available.',
    time: '1d',
    tag: 'Application',
  ),
];

class CompanyApplicationItem {
  final String name;
  final String course;
  final String role;
  final String stage;
  final String status;
  final List<String> skills;
  final String applicationId;

  const CompanyApplicationItem({
    required this.name,
    required this.course,
    required this.role,
    required this.stage,
    required this.status,
    required this.skills,
    required this.applicationId,
  });
}

class CompanyConnectionItem {
  final String college;
  final String status;
  final String roles;
  final String connectionId;

  const CompanyConnectionItem({
    required this.college,
    required this.status,
    required this.roles,
    required this.connectionId,
  });
}

Color _applicationStatusColor(String status) {
  final normalized = status.toLowerCase();
  if (normalized.contains('selected') || normalized.contains('offer')) {
    return AppColors.teal;
  }
  if (normalized.contains('shortlist') || normalized.contains('interview')) {
    return AppColors.info;
  }
  if (normalized.contains('rejected')) {
    return AppColors.coral;
  }
  return AppColors.amber;
}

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
              subtitle: 'Manage roles, colleges, and applications in one flow.',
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
                label: 'Connected colleges',
                value: '3',
                helper: '1 invite pending',
                icon: Icons.apartment_rounded,
                tint: AppColors.info,
              ),
              StatCard(
                label: 'Applications',
                value: '3',
                helper: '1 shortlisted',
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
            childAspectRatio: 1.2,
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
                subtitle: '3 connections',
                icon: Icons.apartment_rounded,
                iconColor: AppColors.info,
                badge: 1,
                badgeLabel: 'pending',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Navigate to Colleges')),
                  );
                },
              ),
              GridCard(
                title: 'Candidates',
                subtitle: '3 applications',
                icon: Icons.people_alt_rounded,
                iconColor: AppColors.coral,
                badge: 1,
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
                    title: 'Connections snapshot',
                    subtitle: 'Partner colleges linked to your roles.',
                  ),
                  const SizedBox(height: 16),
                  GridView.count(
                    crossAxisCount: 3,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    childAspectRatio: 1.2,
                    children: companyConnections
                        .map(
                          (connection) => GridCard(
                            title: connection.college,
                            subtitle: connection.roles,
                            icon: Icons.apartment_rounded,
                            iconColor: connection.status == 'Connected'
                                ? AppColors.teal
                                : AppColors.amber,
                            badge: connection.status == 'Connected' ? 1 : 0,
                            badgeLabel:
                                connection.status == 'Connected' ? 'live' : null,
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'View connection ${connection.connectionId}',
                                  ),
                                ),
                              );
                            },
                          ),
                        )
                        .toList(),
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
            subtitle: 'Create roles with skills and eligible courses.',
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              ActionButton(
                label: 'Add role',
                icon: Icons.add_rounded,
                filled: true,
              ),
              ActionButton(label: 'Edit role', icon: Icons.edit_rounded),
              ActionButton(
                label: 'Delete role',
                icon: Icons.delete_outline_rounded,
              ),
            ],
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 3,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.3,
            children: _roles
                .map(
                  (role) => ItemCard(
                    title: role.title,
                    subtitle: role.jobType,
                    meta: '${role.salary} | ${role.jobType}',
                    status: role.accepting ? 'Accepting' : 'Closed',
                    statusColor: role.accepting
                        ? AppColors.teal
                        : AppColors.slate,
                    skills: role.requiredSkills ?? const [],
                    tags: [
                      if ((role.eligibleCourses ?? const []).isNotEmpty)
                        'Eligible: ${(role.eligibleCourses ?? const []).join(', ')}',
                    ],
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
                            'Required skills':
                                (role.requiredSkills ?? const []).join(', '),
                            'Eligible courses':
                                (role.eligibleCourses ?? const []).join(', '),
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

class CompanyPostJobScreen extends StatefulWidget {
  const CompanyPostJobScreen({super.key});

  @override
  State<CompanyPostJobScreen> createState() => _CompanyPostJobScreenState();
}

class _CompanyPostJobScreenState extends State<CompanyPostJobScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _salaryController = TextEditingController();
  final TextEditingController _skillsController = TextEditingController();
  final TextEditingController _coursesController = TextEditingController();
  String _jobType = 'Full-time';
  bool _aiAssist = true;

  @override
  void dispose() {
    _titleController.dispose();
    _locationController.dispose();
    _salaryController.dispose();
    _skillsController.dispose();
    _coursesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final jobTypes = ['Full-time', 'Internship', 'Part-time', 'Contract'];

    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(
            title: 'Post a Job',
            subtitle: 'AI-assisted job creation in a few steps.',
          ),
          const SizedBox(height: 16),
          AppCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    labelText: 'Job title',
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Job type',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: jobTypes
                      .map(
                        (type) => ChoiceChip(
                          label: Text(type),
                          selected: _jobType == type,
                          onSelected: (selected) {
                            if (selected) {
                              setState(() => _jobType = type);
                            }
                          },
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _locationController,
                  decoration: const InputDecoration(
                    labelText: 'Location',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _salaryController,
                  decoration: const InputDecoration(
                    labelText: 'Salary range',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _skillsController,
                  decoration: const InputDecoration(
                    labelText: 'Required skills (comma separated)',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _coursesController,
                  decoration: const InputDecoration(
                    labelText: 'Eligible courses (comma separated)',
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'AI assist',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Switch(
                      value: _aiAssist,
                      activeColor: AppColors.teal,
                      onChanged: (value) {
                        setState(() {
                          _aiAssist = value;
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  _aiAssist
                      ? 'AI will suggest skills and matching courses.'
                      : 'AI assist is off.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.slate,
                  ),
                ),
                const SizedBox(height: 16),
                ActionButton(
                  label: 'Post job',
                  icon: Icons.send_rounded,
                  filled: true,
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Job posted successfully')),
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
            subtitle: 'Manage partner connections and invitations.',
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
                    'Campus hiring is off. Turn it on to view colleges.',
                  ),
                );
              }

              return GridView.count(
                crossAxisCount: 3,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 1.35,
                children: companyConnections
                    .map(
                      (college) => ItemCard(
                        title: college.college,
                        subtitle: college.roles,
                        meta: 'Status: ${college.status}',
                        status: college.status,
                        statusColor: college.status == 'Connected'
                            ? AppColors.teal
                            : AppColors.amber,
                        tags: ['Connection', college.connectionId],
                        onViewTap: () {
                          showDialog(
                            context: context,
                            builder: (_) => DetailModal(
                              title: college.college,
                              subtitle: college.status,
                              description: 'College connection details.',
                              details: {
                                'Connection ID': college.connectionId,
                                'Status': college.status,
                                'Roles': college.roles,
                                'Model': 'collegeId <-> companyId',
                              },
                              tags: ['Connection', college.status],
                              actionLabel: college.status == 'Connected'
                                  ? 'View roles'
                                  : 'Send invite',
                            ),
                          );
                        },
                        onApplyTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content:
                                  Text('Send invite to ${college.college}'),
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
            subtitle: 'Application-first view of candidates.',
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 3,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.3,
            children: companyApplications
                .map(
                  (candidate) => ItemCard(
                    title: candidate.name,
                    subtitle: candidate.course,
                    meta:
                        'Role: ${candidate.role} | Stage: ${candidate.stage}',
                    status: candidate.status,
                    statusColor: _applicationStatusColor(candidate.status),
                    skills: candidate.skills,
                    onViewTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => DetailModal(
                          title: candidate.name,
                          subtitle: candidate.course,
                          description:
                              'Application record driving candidate decisions.',
                          details: {
                            'Course': candidate.course,
                            'Role': candidate.role,
                            'Stage': candidate.stage,
                            'Status': candidate.status,
                            'Application ID': candidate.applicationId,
                            'Actions':
                                'Shortlist | Reject | Schedule interview',
                          },
                          tags: candidate.skills.take(2).toList(),
                          actionLabel: 'Schedule interview',
                          onAction: () {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Schedule interview for ${candidate.name}',
                                ),
                              ),
                            );
                          },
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
            subtitle: 'Track sent invites and connection status.',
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
            subtitle: 'Unified communication for colleges and candidates.',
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
  late final TextEditingController _hiringStatsController;
  late final TextEditingController _locationsController;
  late final TextEditingController _partnersController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _industryController = TextEditingController();
    _openRolesController = TextEditingController();
    _hiringStatsController = TextEditingController();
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
    _hiringStatsController.dispose();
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
          'open_roles': '2 Roles',
          'hiring_stats': '3 applications | 1 shortlisted',
          'locations': 'Bengaluru, Pune',
          'partners': '3 Colleges',
        },
      );

      if (!mounted) return;

      _nameController.text = data['name'] ?? widget.companyName;
      _emailController.text = data['email'] ?? widget.companyEmail;
      _industryController.text = data['industry'] ?? 'Product & SaaS';
      _openRolesController.text = data['open_roles'] ?? '2 Roles';
      _hiringStatsController.text =
          data['hiring_stats'] ?? '3 applications | 1 shortlisted';
      _locationsController.text = data['locations'] ?? 'Bengaluru, Pune';
      _partnersController.text = data['partners'] ?? '3 Colleges';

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
          'hiring_stats': _hiringStatsController.text,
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
            subtitle: 'Company details, roles, and hiring stats.',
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
                    decoration: const InputDecoration(labelText: 'Roles'),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _hiringStatsController,
                    decoration: const InputDecoration(
                      labelText: 'Hiring Stats',
                    ),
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
                    label: 'Roles',
                    value: _openRolesController.text,
                  ),
                  const SizedBox(height: 12),
                  InfoRow(
                    label: 'Hiring Stats',
                    value: _hiringStatsController.text,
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
  bool _notificationsEnabled = true;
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
            subtitle: 'Hiring and notification controls.',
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
                const Divider(height: 32),
                SettingToggle(
                  title: 'Notification Preferences',
                  description: 'Enable real-time updates for applications.',
                  value: _notificationsEnabled,
                  onChanged: (next) {
                    setState(() {
                      _notificationsEnabled = next;
                    });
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
