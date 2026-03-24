import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'config/app_colors.dart';
import 'config/app_theme.dart';
import 'models/user_models.dart';
import 'auth/auth_flow.dart';
import 'common/widgets/sidebar_menu.dart';
import 'common/feature_flags.dart';
import 'common/role_toggles.dart';
import 'student/screens/student_screens.dart';
import 'college/screens/college_screens.dart';
import 'company/screens/company_screens.dart';

void main() {
  runApp(const CampusFlowApp());
}

class CampusFlowApp extends StatelessWidget {
  const CampusFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CampusFlow',
      theme: getAppTheme(),
      home: const AppShell(),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  static const _roleKey = 'session_role';
  static const _emailKey = 'session_email';
  static const _nameKey = 'session_name';

  UserSession? _session;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _restoreSession();

    // Safety timeout - force loading to complete after 5 seconds max
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted && _loading) {
        debugPrint('Loading timeout - forcing completion');
        setState(() {
          _loading = false;
        });
      }
    });
  }

  Future<void> _restoreSession() async {
    try {
      // Load all async data with timeout protection
      await Future.wait([
        loadFeatureFlags().timeout(
          const Duration(seconds: 2),
          onTimeout: () {
            debugPrint('Feature flags load timeout');
          },
        ),
        RoleToggles.loadToggles().timeout(
          const Duration(seconds: 2),
          onTimeout: () {
            debugPrint('Role toggles load timeout');
          },
        ),
      ], eagerError: false).catchError((e) {
        debugPrint('Error loading initial data: $e');
      });

      final prefs = await SharedPreferences.getInstance().timeout(
        const Duration(seconds: 2),
        onTimeout: () {
          debugPrint('SharedPreferences timeout on web');
          throw Exception('SharedPreferences timeout');
        },
      );

      final roleName = prefs.getString(_roleKey);
      final email = prefs.getString(_emailKey);
      final name = prefs.getString(_nameKey);

      if (roleName != null && email != null) {
        final role = UserRole.values.firstWhere(
          (role) => role.name == roleName,
          orElse: () => UserRole.student,
        );
        final demo = demoUsers.where((user) => user.email == email).toList();
        final resolvedName = demo.isNotEmpty
            ? demo.first.name
            : name ?? email.split('@').first;
        _session = UserSession(role: role, email: email, name: resolvedName);
      }
    } catch (e) {
      debugPrint('Session restore error (non-blocking): $e');
      // Continue anyway - session will be null and user goes to login
    }

    if (mounted) {
      setState(() {
        _loading = false;
      });
    }
  }

  Future<void> _persistSession(UserSession session) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_roleKey, session.role.name);
      await prefs.setString(_emailKey, session.email);
      await prefs.setString(_nameKey, session.name);
    } catch (e) {
      debugPrint('Failed to persist session: $e');
    }
  }

  Future<void> _clearSession() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_roleKey);
      await prefs.remove(_emailKey);
      await prefs.remove(_nameKey);
    } catch (e) {
      debugPrint('Failed to clear session: $e');
    }
  }

  void _handleLogin(UserSession session) {
    setState(() {
      _session = session;
    });
    _persistSession(session);
  }

  void _handleLogout() {
    setState(() {
      _session = null;
    });
    _clearSession();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const SplashScreen();
    }

    if (_session == null) {
      return AuthFlow(onLogin: _handleLogin);
    }

    return RoleScaffold(session: _session!, onLogout: _handleLogout);
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}

class RoleScaffold extends StatefulWidget {
  final UserSession session;
  final VoidCallback onLogout;

  const RoleScaffold({
    super.key,
    required this.session,
    required this.onLogout,
  });

  @override
  State<RoleScaffold> createState() => _RoleScaffoldState();
}

class _RoleScaffoldState extends State<RoleScaffold> {
  int _selectedIndex = 0;

  // Safely access session to avoid type mismatch issues with hot reload
  // by converting through dynamic to bypass type checking
  dynamic get _sessionDynamic => widget.session;

  UserRole get _userRole {
    try {
      return (_sessionDynamic as dynamic).role ?? UserRole.student;
    } catch (_) {
      return UserRole.student;
    }
  }

  UserSession get _safeSession {
    try {
      final dyn = _sessionDynamic as dynamic;
      return UserSession(
        role: dyn.role ?? UserRole.student,
        email: dyn.email ?? '',
        name: dyn.name ?? '',
      );
    } catch (_) {
      return const UserSession(
        role: UserRole.student,
        email: 'guest@campus.flow',
        name: 'Guest',
      );
    }
  }

  List<NavItem> _navItems() {
    switch (_userRole) {
      case UserRole.student:
        return [
          NavItem(
            'Dashboard',
            Icons.dashboard_rounded,
            () => _buildStudentHome(),
          ),
          NavItem(
            'Opportunities',
            Icons.search_rounded,
            () => _buildStudentJobs(),
          ),
          NavItem(
            'Applications',
            Icons.folder_rounded,
            () => _buildStudentApplications(),
          ),
          NavItem(
            'Connections',
            Icons.link,
            () => _buildStudentSaved(),
          ),
          NavItem(
            'Messages',
            Icons.chat_bubble_rounded,
            () => _buildStudentMessages(),
          ),
          NavItem(
            'Profile',
            Icons.person_rounded,
            () => _buildStudentProfile(),
          ),
          NavItem(
            'Settings',
            Icons.settings_rounded,
            () => _buildStudentSettings(),
          ),
        ];
      case UserRole.college:
        return [
          NavItem(
            'Dashboard',
            Icons.dashboard_rounded,
            () => _buildCollegeDashboard(),
          ),
          NavItem(
            'Courses',
            Icons.school_rounded,
            () => _buildCollegeCourses(),
          ),
          NavItem(
            'Students',
            Icons.people_rounded,
            () => _buildCollegeStudents(),
          ),
          NavItem(
            'Companies',
            Icons.business_rounded,
            () => _buildCollegeCompanies(),
          ),
          NavItem(
            'Invitations',
            Icons.mail_rounded,
            () => _buildCollegeInvitations(),
          ),
          NavItem(
            'Messages',
            Icons.chat_bubble_rounded,
            () => _buildCollegeMessages(),
          ),
          NavItem(
            'Profile',
            Icons.person_rounded,
            () => _buildCollegeProfile(),
          ),
          NavItem(
            'Settings',
            Icons.settings_rounded,
            () => _buildCollegeSettings(),
          ),
        ];
      case UserRole.company:
        return [
          NavItem(
            'Dashboard',
            Icons.dashboard_rounded,
            () => _buildCompanyDashboard(),
          ),
          NavItem('Roles', Icons.work_rounded, () => _buildCompanyRoles()),
          NavItem(
            'Post a Job',
            Icons.add_box_rounded,
            () => _buildCompanyPostJob(),
          ),
          NavItem(
            'Colleges',
            Icons.apartment_rounded,
            () => _buildCompanyColleges(),
          ),
          NavItem(
            'Candidates',
            Icons.people_alt_rounded,
            () => _buildCompanyCandidates(),
          ),
          NavItem(
            'Invitations',
            Icons.mail_rounded,
            () => _buildCompanyInvitations(),
          ),
          NavItem(
            'Messages',
            Icons.chat_bubble_rounded,
            () => _buildCompanyMessages(),
          ),
          NavItem(
            'Profile',
            Icons.person_rounded,
            () => _buildCompanyProfile(),
          ),
          NavItem(
            'Settings',
            Icons.settings_rounded,
            () => _buildCompanySettings(),
          ),
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final navItems = _navItems();
    final current = navItems[_selectedIndex];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 1000;

        void handleSelect(int index) {
          setState(() {
            _selectedIndex = index;
          });
          if (!isWide) {
            Navigator.of(context).pop();
          }
        }

        return Scaffold(
          backgroundColor: AppColors.shell,
          appBar: isWide
              ? null
              : AppBar(
                  title: Text(roleLabel(_userRole)),
                  actions: [
                    IconButton(
                      onPressed: widget.onLogout,
                      icon: const Icon(Icons.logout_rounded),
                    ),
                  ],
                ),
          drawer: isWide
              ? null
              : Drawer(
                  child: SidebarMenu(
                    session: _safeSession,
                    items: navItems,
                    selectedIndex: _selectedIndex,
                    onSelect: handleSelect,
                    onLogout: widget.onLogout,
                    inDrawer: true,
                  ),
                ),
          body: SafeArea(
            child: Row(
              children: [
                if (isWide)
                  SidebarMenu(
                    session: _safeSession,
                    items: navItems,
                    selectedIndex: _selectedIndex,
                    onSelect: handleSelect,
                    onLogout: widget.onLogout,
                  ),
                Expanded(
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.shell,
                          AppColors.mint,
                          AppColors.shell,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1200),
                        child: current.builder(),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Student screens
  Widget _buildStudentHome() => const StudentHomeScreen();
  Widget _buildStudentExplore() => const StudentExploreScreen();
  Widget _buildStudentApplications() => const StudentApplicationsScreen();
  Widget _buildStudentMessages() => const StudentMessagesScreen();
  Widget _buildStudentSaved() => const StudentSavedScreen();
  Widget _buildStudentJobs() => const StudentJobsScreen();
  Widget _buildStudentProfile() => StudentProfileScreen(
    userName: _safeSession.name,
    userEmail: _safeSession.email,
  );
  Widget _buildStudentSettings() => const StudentSettingsScreen();

  // College screens
  Widget _buildCollegeDashboard() => const CollegeDashboardScreen();
  Widget _buildCollegeCourses() => const CollegeCoursesScreen();
  Widget _buildCollegeStudents() => const CollegeStudentsScreen();
  Widget _buildCollegeCompanies() => const CollegeCompaniesScreen();
  Widget _buildCollegeInvitations() => const CollegeInvitationsScreen();
  Widget _buildCollegeMessages() => const CollegeMessagesScreen();
  Widget _buildCollegeProfile() => CollegeProfileScreen(
    collegeName: _safeSession.name,
    collegeEmail: _safeSession.email,
  );
  Widget _buildCollegeSettings() => const CollegeSettingsScreen();

  // Company screens
  Widget _buildCompanyDashboard() => const CompanyDashboardScreen();
  Widget _buildCompanyRoles() => const CompanyRolesScreen();
  Widget _buildCompanyPostJob() => const CompanyPostJobScreen();
  Widget _buildCompanyColleges() => const CompanyCollegesScreen();
  Widget _buildCompanyCandidates() => const CompanyCandidatesScreen();
  Widget _buildCompanyInvitations() => const CompanyInvitationsScreen();
  Widget _buildCompanyMessages() => const CompanyMessagesScreen();
  Widget _buildCompanyProfile() => CompanyProfileScreen(
    companyName: _safeSession.name,
    companyEmail: _safeSession.email,
  );
  Widget _buildCompanySettings() => const CompanySettingsScreen();
}
