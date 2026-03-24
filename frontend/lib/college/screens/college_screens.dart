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
import '../widgets/college_cards.dart';

// Demo data for College screens
final List<CourseItem> collegeCourses = [
  CourseItem(
    name: 'B.Tech CSE',
    fees: '2.2L',
    placement: '98%',
    intake: '320',
    cutoff: 'JEE 180',
    hiringEnabled: true,
    roles: ['Frontend Engineer', 'Backend Engineer', 'Data Analyst'],
  ),
  CourseItem(
    name: 'B.Tech ECE',
    fees: '2.0L',
    placement: '92%',
    intake: '260',
    cutoff: 'JEE 165',
    hiringEnabled: true,
    roles: ['Embedded Systems', 'IoT Engineer', 'Hardware QA'],
  ),
];

const List<CollegeApplicantItem> collegeApplicants = [
  CollegeApplicantItem(
    name: 'Rahul Sharma',
    course: 'B.Tech CSE',
    role: 'Frontend Engineer',
    status: 'Applied',
    stage: 'Review',
    skills: ['React', 'Flutter', 'DSA'],
    resume: 'Rahul_Sharma_Resume.pdf',
  ),
  CollegeApplicantItem(
    name: 'Ankita Rao',
    course: 'B.Tech CSE',
    role: 'Data Analyst',
    status: 'Shortlisted',
    stage: 'Interview',
    skills: ['SQL', 'Python', 'Tableau'],
    resume: 'Ankita_Rao_Resume.pdf',
  ),
  CollegeApplicantItem(
    name: 'Ishaan Gupta',
    course: 'B.Tech ECE',
    role: 'Embedded Systems',
    status: 'Selected',
    stage: 'Offer',
    skills: ['C++', 'IoT', 'RTOS'],
    resume: 'Ishaan_Gupta_Resume.pdf',
  ),
];

const List<CollegeConnectionItem> collegeConnections = [
  CollegeConnectionItem(
    company: 'Google',
    roles: 'Frontend Engineer, ML Intern',
    status: 'Connected',
    hiring: 'Active',
    connectionId: 'CON-201',
  ),
  CollegeConnectionItem(
    company: 'TCS',
    roles: 'Systems Engineer',
    status: 'Connected',
    hiring: 'Active',
    connectionId: 'CON-198',
  ),
  CollegeConnectionItem(
    company: 'Flipkart',
    roles: 'Business Analyst',
    status: 'Requested',
    hiring: 'Pending',
    connectionId: 'CON-244',
  ),
];

const List<InvitationItem> collegeInvitations = [
  InvitationItem(
    company: 'Google',
    role: 'Frontend Engineer',
    salary: '12 LPA',
    status: 'Pending',
  ),
  InvitationItem(
    company: 'TCS',
    role: 'Data Analyst',
    salary: '6 LPA',
    status: 'Accepted',
  ),
  InvitationItem(
    company: 'Adobe',
    role: 'UX Designer',
    salary: '10 LPA',
    status: 'Rejected',
  ),
];

const List<ChatThread> collegeThreads = [
  ChatThread(
    name: 'Application Thread | Google',
    snippet: 'Interview panel confirmed for next week.',
    time: '3h',
    tag: 'Application',
  ),
  ChatThread(
    name: 'Placement Cell | TCS',
    snippet: 'We shared the shortlisted students.',
    time: '1d',
    tag: 'Company',
  ),
];

class CollegeApplicantItem {
  final String name;
  final String course;
  final String role;
  final String status;
  final String stage;
  final List<String> skills;
  final String resume;

  const CollegeApplicantItem({
    required this.name,
    required this.course,
    required this.role,
    required this.status,
    required this.stage,
    required this.skills,
    required this.resume,
  });
}

class CollegeConnectionItem {
  final String company;
  final String roles;
  final String status;
  final String hiring;
  final String connectionId;

  const CollegeConnectionItem({
    required this.company,
    required this.roles,
    required this.status,
    required this.hiring,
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

class CollegeDashboardScreen extends StatefulWidget {
  const CollegeDashboardScreen({super.key});

  @override
  State<CollegeDashboardScreen> createState() => _CollegeDashboardScreenState();
}

class _CollegeDashboardScreenState extends State<CollegeDashboardScreen> {
  bool _collegeHiringOpen = true;

  @override
  Widget build(BuildContext context) {
    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PageHeader(
            title: 'College Dashboard',
            subtitle: 'Manage courses, students, and company hiring in one flow.',
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                StatusRibbon(
                  label: 'Hiring Status',
                  status: _collegeHiringOpen
                      ? 'Hiring Open'
                      : 'Hiring Closed',
                  backgroundColor: _collegeHiringOpen
                      ? AppColors.teal
                      : AppColors.slate,
                ),
                const SizedBox(width: 12),
                Switch(
                  value: _collegeHiringOpen,
                  activeColor: AppColors.teal,
                  onChanged: (value) {
                    setState(() {
                      _collegeHiringOpen = value;
                    });
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: const [
              StatCard(
                label: 'Total courses',
                value: '2',
                helper: '2 hiring enabled',
                icon: Icons.school_rounded,
                tint: AppColors.teal,
              ),
              StatCard(
                label: 'Student applications',
                value: '3',
                helper: 'Application is the core model',
                icon: Icons.folder_rounded,
                tint: AppColors.info,
              ),
              StatCard(
                label: 'Company invites',
                value: '3',
                helper: '1 pending response',
                icon: Icons.mail_rounded,
                tint: AppColors.coral,
              ),
            ],
          ),
          const SizedBox(height: 24),
          SectionHeader(
            title: 'Quick actions',
            subtitle: 'Jump to the right module fast.',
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
                title: 'Courses',
                subtitle: '2 active programs',
                icon: Icons.school_rounded,
                iconColor: AppColors.teal,
                badge: 2,
                badgeLabel: 'hiring',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Navigate to Courses')),
                  );
                },
              ),
              GridCard(
                title: 'Students',
                subtitle: '3 applications',
                icon: Icons.people_alt_rounded,
                iconColor: AppColors.info,
                badge: 1,
                badgeLabel: 'new',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Navigate to Students')),
                  );
                },
              ),
              GridCard(
                title: 'Companies',
                subtitle: '3 connections',
                icon: Icons.apartment_rounded,
                iconColor: AppColors.coral,
                badge: 1,
                badgeLabel: 'requests',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Navigate to Companies')),
                  );
                },
              ),
              GridCard(
                title: 'Invitations',
                subtitle: '3 total requests',
                icon: Icons.mail_rounded,
                iconColor: AppColors.amber,
                badge: 1,
                badgeLabel: 'pending',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Navigate to Invitations')),
                  );
                },
              ),
              GridCard(
                title: 'Messages',
                subtitle: '2 threads',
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
            valueListenable: collegeCampusHiringEnabled,
            builder: (context, campusHiringOn, _) {
              if (!campusHiringOn) {
                return const SizedBox.shrink();
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionHeader(
                    title: 'Connections snapshot',
                    subtitle: 'Company partners linked to your courses.',
                  ),
                  const SizedBox(height: 16),
                  GridView.count(
                    crossAxisCount: 3,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    childAspectRatio: 1.2,
                    children: collegeConnections
                        .map(
                          (connection) => GridCard(
                            title: connection.company,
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

class CollegeCoursesScreen extends StatefulWidget {
  const CollegeCoursesScreen({super.key});

  @override
  State<CollegeCoursesScreen> createState() => _CollegeCoursesScreenState();
}

class _CollegeCoursesScreenState extends State<CollegeCoursesScreen> {
  late List<CourseItem> _courses;

  @override
  void initState() {
    super.initState();
    _courses = List.from(collegeCourses);
  }

  @override
  Widget build(BuildContext context) {
    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(
            title: 'Courses',
            subtitle: 'Add, edit, and link courses to hiring roles.',
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              ActionButton(
                label: 'Add course',
                icon: Icons.add_rounded,
                filled: true,
              ),
              ActionButton(label: 'Edit course', icon: Icons.edit_rounded),
              ActionButton(
                label: 'Delete course',
                icon: Icons.delete_outline_rounded,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Column(
            children: _courses
                .map(
                  (course) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: CourseCard(
                      course: course,
                      onToggle: (value) {
                        setState(() {
                          course.hiringEnabled = value;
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

class CollegeStudentsScreen extends StatelessWidget {
  const CollegeStudentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(
            title: 'Students',
            subtitle: 'Manage student profiles from the Application pipeline.',
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 3,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.35,
            children: collegeApplicants
                .map(
                  (student) => ItemCard(
                    title: student.name,
                    subtitle: student.course,
                    meta: 'Role: ${student.role} | Stage: ${student.stage}',
                    status: student.status,
                    statusColor: _applicationStatusColor(student.status),
                    skills: student.skills,
                    onViewTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => DetailModal(
                          title: student.name,
                          subtitle: student.course,
                          description:
                              'Student profile linked to a single application.',
                          details: {
                            'Course': student.course,
                            'Role': student.role,
                            'Stage': student.stage,
                            'Status': student.status,
                            'Resume': student.resume,
                            'Application ID': 'APP-10${student.name.length}',
                          },
                          tags: [student.status],
                          onAction: () {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Approved ${student.name} for placement',
                                ),
                              ),
                            );
                          },
                          actionLabel: 'Approve for placement',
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

class CollegeCompaniesScreen extends StatelessWidget {
  const CollegeCompaniesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(
            title: 'Companies',
            subtitle: 'Manage collegeId <-> companyId connections.',
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Campus Hiring'),
              ValueListenableBuilder<bool>(
                valueListenable: collegeCampusHiringEnabled,
                builder: (context, value, _) => Switch(
                  value: value,
                  onChanged: (newValue) {
                    setCollegeCampusHiringEnabled(newValue);
                  },
                  activeColor: AppColors.teal,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ValueListenableBuilder<bool>(
            valueListenable: collegeCampusHiringEnabled,
            builder: (context, campusHiringOn, _) {
              if (!campusHiringOn) {
                return const AppCard(
                  child: Text(
                    'Campus hiring is off. Turn it on to view connections.',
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
                children: collegeConnections
                    .map(
                      (company) => ItemCard(
                        title: company.company,
                        subtitle: company.roles,
                        meta:
                            'Status: ${company.status} | Hiring: ${company.hiring}',
                        status: company.status,
                        statusColor: company.status == 'Connected'
                            ? AppColors.teal
                            : AppColors.amber,
                        tags: ['Connection', company.connectionId],
                        onViewTap: () {
                          showDialog(
                            context: context,
                            builder: (_) => DetailModal(
                              title: company.company,
                              subtitle: company.status,
                              description:
                                  'Connection details for campus hiring.',
                              details: {
                                'Connection ID': company.connectionId,
                                'Status': company.status,
                                'Hiring': company.hiring,
                                'Roles': company.roles,
                                'Model': 'collegeId <-> companyId',
                              },
                              tags: ['Connection', company.status],
                              actionLabel: 'View roles',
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

class CollegeInvitationsScreen extends StatelessWidget {
  const CollegeInvitationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(
            title: 'Invitations',
            subtitle: 'Manage incoming hiring requests from companies.',
          ),
          const SizedBox(height: 16),
          Column(
            children: collegeInvitations
                .map(
                  (invite) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: InvitationCard(item: invite),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class CollegeMessagesScreen extends StatelessWidget {
  const CollegeMessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(
            title: 'Messages',
            subtitle: 'One unified thread for companies and students.',
          ),
          const SizedBox(height: 16),
          Column(
            children: collegeThreads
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

class CollegeProfileScreen extends StatefulWidget {
  final String collegeName;
  final String collegeEmail;

  const CollegeProfileScreen({
    super.key,
    this.collegeName = 'National Institute of Technology',
    this.collegeEmail = 'placements@nit.edu',
  });

  @override
  State<CollegeProfileScreen> createState() => _CollegeProfileScreenState();
}

class _CollegeProfileScreenState extends State<CollegeProfileScreen> {
  bool _editing = false;
  bool _loading = true;

  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _campusController;
  late final TextEditingController _coursesController;
  late final TextEditingController _placementStatsController;
  late final TextEditingController _connectionsController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _campusController = TextEditingController();
    _coursesController = TextEditingController();
    _placementStatsController = TextEditingController();
    _connectionsController = TextEditingController();
    _loadProfile();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _campusController.dispose();
    _coursesController.dispose();
    _placementStatsController.dispose();
    _connectionsController.dispose();
    super.dispose();
  }

  Future<void> _loadProfile() async {
    try {
      final data = await loadProfileData(
        role: 'college',
        identity: widget.collegeEmail,
        defaults: {
          'name': widget.collegeName,
          'email': widget.collegeEmail,
          'campus': 'Main Campus',
          'courses': '2 Courses',
          'placement_stats': '92% Placement',
          'connections': '3 Connections',
        },
      );

      if (!mounted) return;

      _nameController.text = data['name'] ?? widget.collegeName;
      _emailController.text = data['email'] ?? widget.collegeEmail;
      _campusController.text = data['campus'] ?? 'Main Campus';
      _coursesController.text = data['courses'] ?? '2 Courses';
      _placementStatsController.text =
          data['placement_stats'] ?? '92% Placement';
      _connectionsController.text = data['connections'] ?? '3 Connections';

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
        role: 'college',
        identity: widget.collegeEmail,
        values: {
          'name': _nameController.text,
          'email': _emailController.text,
          'campus': _campusController.text,
          'courses': _coursesController.text,
          'placement_stats': _placementStatsController.text,
          'connections': _connectionsController.text,
        },
      );

      if (!mounted) return;

      setState(() {
        _editing = false;
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('College profile updated')));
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
            subtitle:
                'Keep your college details ready for students and companies.',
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
                      backgroundColor: AppColors.info.withOpacity(0.14),
                      child: const Icon(
                        Icons.school_rounded,
                        color: AppColors.info,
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
                      labelText: 'College Name',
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
                    controller: _campusController,
                    decoration: const InputDecoration(labelText: 'Location'),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _coursesController,
                    decoration: const InputDecoration(
                      labelText: 'Courses',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _placementStatsController,
                    decoration: const InputDecoration(
                      labelText: 'Placement Stats',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _connectionsController,
                    decoration: const InputDecoration(
                      labelText: 'Company Connections',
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
                  InfoRow(label: 'Location', value: _campusController.text),
                  const SizedBox(height: 12),
                  InfoRow(
                    label: 'Courses',
                    value: _coursesController.text,
                  ),
                  const SizedBox(height: 12),
                  InfoRow(
                    label: 'Placement Stats',
                    value: _placementStatsController.text,
                  ),
                  const SizedBox(height: 12),
                  InfoRow(
                    label: 'Company Connections',
                    value: _connectionsController.text,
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

class CollegeSettingsScreen extends StatefulWidget {
  const CollegeSettingsScreen({super.key});

  @override
  State<CollegeSettingsScreen> createState() => _CollegeSettingsScreenState();
}

class _CollegeSettingsScreenState extends State<CollegeSettingsScreen> {
  bool _collegeAdmissionsOpen = true;
  bool _notificationsEnabled = true;
  bool _adminAccessEnabled = true;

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
            subtitle: 'Hiring, notifications, and admin access controls.',
          ),
          const SizedBox(height: 16),
          AppCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                SettingToggle(
                  title: 'Admissions Open',
                  description:
                      'Controls whether students can apply to courses.',
                  value: _collegeAdmissionsOpen,
                  onChanged: (value) {
                    setState(() {
                      _collegeAdmissionsOpen = value;
                    });
                  },
                ),
                const Divider(height: 32),
                ValueListenableBuilder<bool>(
                  valueListenable: RoleToggles.collegeHiringOpen,
                  builder: (context, value, _) => SettingToggle(
                    title: 'Campus Hiring Open',
                    description:
                        'Signal that your college is ready for companies to visit and hire students.',
                    value: value,
                    onChanged: (next) {
                      RoleToggles.setCollegeHiringOpen(next);
                    },
                  ),
                ),
                const Divider(height: 32),
                ValueListenableBuilder<bool>(
                  valueListenable: collegeGetCompaniesEnabled,
                  builder: (context, value, _) => SettingToggle(
                    title: 'Get Companies',
                    description:
                        'Controls whether your college can access connected companies.',
                    value: value,
                    onChanged: (next) {
                      setCollegeGetCompaniesEnabled(next);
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
                const Divider(height: 32),
                SettingToggle(
                  title: 'Admin Access',
                  description: 'Allow placement admins to manage hiring.',
                  value: _adminAccessEnabled,
                  onChanged: (next) {
                    setState(() {
                      _adminAccessEnabled = next;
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
