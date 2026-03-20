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
import '../../common/widgets/tag_chip.dart';
import '../../common/widgets/setting_toggle.dart';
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
    roles: ['Software Engineer', 'Data Analyst', 'AI Engineer'],
  ),
  CourseItem(
    name: 'B.Tech ECE',
    fees: '2.0L',
    placement: '92%',
    intake: '260',
    cutoff: 'JEE 165',
    hiringEnabled: false,
    roles: ['Embedded', 'Hardware', 'IoT'],
  ),
];

const List<StudentItem> collegeStudents = [
  StudentItem(name: 'Rahul Sharma', course: 'CSE', status: 'Applied'),
  StudentItem(name: 'Ankita Rao', course: 'CSE', status: 'Applied'),
  StudentItem(name: 'Ishaan Gupta', course: 'ECE', status: 'Interview'),
];

const List<CompanyItem> collegeCompanies = [
  CompanyItem(name: 'Google', status: 'Hiring'),
  CompanyItem(name: 'TCS', status: 'Hiring'),
  CompanyItem(name: 'Flipkart', status: 'Pending'),
];

const List<InvitationItem> collegeInvitations = [
  InvitationItem(
    company: 'Google',
    role: 'Frontend Dev',
    salary: '12 LPA',
    status: 'Pending',
  ),
  InvitationItem(
    company: 'TCS',
    role: 'Data Analyst',
    salary: '6 LPA',
    status: 'Pending',
  ),
];

const List<ChatThread> collegeThreads = [
  ChatThread(
    name: 'Google Campus Hiring',
    snippet: 'We are ready to schedule the drive.',
    time: '3h',
    tag: 'Company',
  ),
  ChatThread(
    name: 'Rahul Sharma',
    snippet: 'Can I update my resume?',
    time: '1d',
    tag: 'Student',
  ),
];

class CollegeDashboardScreen extends StatefulWidget {
  const CollegeDashboardScreen({super.key});

  @override
  State<CollegeDashboardScreen> createState() => _CollegeDashboardScreenState();
}

class _CollegeDashboardScreenState extends State<CollegeDashboardScreen> {
  bool _collegeAdmissionsOpen = true;
  bool _collegeHiringOpen = true;

  @override
  Widget build(BuildContext context) {
    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PageHeader(
            title: 'College Dashboard',
            subtitle: 'Summary view of admissions and campus hiring.',
            trailing: StatusPill.fromStatus(
              _collegeHiringOpen ? 'Hiring Open' : 'Hiring Closed',
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: const [
              StatCard(
                label: 'Active courses',
                value: '5',
                helper: '2 hiring enabled',
                icon: Icons.school_rounded,
                tint: AppColors.teal,
              ),
              StatCard(
                label: 'Applications',
                value: '182',
                helper: '36 new this week',
                icon: Icons.folder_rounded,
                tint: AppColors.info,
              ),
              StatCard(
                label: 'Company invites',
                value: '7',
                helper: '3 pending response',
                icon: Icons.mail_rounded,
                tint: AppColors.coral,
              ),
            ],
          ),
          const SizedBox(height: 24),
          SectionHeader(
            title: 'Status overview',
            subtitle: 'Visibility signals seen by companies.',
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
                        'Admissions',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 8),
                      StatusPill.fromStatus(
                        _collegeAdmissionsOpen ? 'Open' : 'Closed',
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Campus hiring',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 8),
                      StatusPill.fromStatus(
                        _collegeHiringOpen ? 'Open' : 'Closed',
                      ),
                    ],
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
            subtitle: 'Enable hiring per course and control role access.',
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
            subtitle: 'Review real applications and respond quickly.',
          ),
          const SizedBox(height: 16),
          Column(
            children: collegeStudents
                .map(
                  (student) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: StudentCard(student: student),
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
            subtitle: 'Connect and chat with hiring partners.',
          ),
          const SizedBox(height: 16),
          Column(
            children: collegeCompanies
                .map(
                  (company) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: CompanyCard(item: company),
                  ),
                )
                .toList(),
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
            subtitle: 'Accept or reject incoming company requests.',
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
            subtitle: 'Chat with companies and students.',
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

class CollegeSettingsScreen extends StatefulWidget {
  const CollegeSettingsScreen({super.key});

  @override
  State<CollegeSettingsScreen> createState() => _CollegeSettingsScreenState();
}

class _CollegeSettingsScreenState extends State<CollegeSettingsScreen> {
  bool _collegeAdmissionsOpen = true;
  bool _collegeHiringOpen = true;

  @override
  Widget build(BuildContext context) {
    return ContentScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(
            title: 'Settings',
            subtitle: 'Global visibility toggles for your college.',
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
                SettingToggle(
                  title: 'Campus Hiring Open',
                  description:
                      'Controls whether companies can view your college.',
                  value: _collegeHiringOpen,
                  onChanged: (value) {
                    setState(() {
                      _collegeHiringOpen = value;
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
