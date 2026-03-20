import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const CampusFlowApp());
}

enum UserRole { student, college, company }

class DemoUser {
  final String name;
  final String email;
  final String password;
  final UserRole role;

  const DemoUser({
    required this.name,
    required this.email,
    required this.password,
    required this.role,
  });
}

const List<DemoUser> demoUsers = [
  DemoUser(
    name: 'Aisha Verma',
    email: 'student@test.com',
    password: '123456',
    role: UserRole.student,
  ),
  DemoUser(
    name: 'IIT Delhi Admissions',
    email: 'college@test.com',
    password: '123456',
    role: UserRole.college,
  ),
  DemoUser(
    name: 'Google Campus Hiring',
    email: 'company@test.com',
    password: '123456',
    role: UserRole.company,
  ),
];

class UserSession {
  final UserRole role;
  final String email;
  final String name;

  const UserSession({
    required this.role,
    required this.email,
    required this.name,
  });
}

class AppColors {
  static const Color ink = Color(0xFF102A2A);
  static const Color slate = Color(0xFF355C5C);
  static const Color teal = Color(0xFF0EA5A3);
  static const Color coral = Color(0xFFF26D5B);
  static const Color amber = Color(0xFFF6B352);
  static const Color mint = Color(0xFFDFF3F2);
  static const Color sand = Color(0xFFF7F1E8);
  static const Color shell = Color(0xFFF8F4EE);
  static const Color sidebar = Color(0xFF0F2D2E);
  static const Color sidebarSurface = Color(0xFF13383A);
  static const Color success = Color(0xFF2A9D8F);
  static const Color warning = Color(0xFFF4A261);
  static const Color danger = Color(0xFFE76F51);
  static const Color info = Color(0xFF457B9D);
}

class CampusFlowApp extends StatelessWidget {
  const CampusFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.teal,
          brightness: Brightness.light,
        ).copyWith(
          primary: AppColors.teal,
          secondary: AppColors.coral,
          surface: Colors.white,
          background: AppColors.shell,
          onSurface: AppColors.ink,
          onBackground: AppColors.ink,
          error: AppColors.danger,
        );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CampusFlow',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: AppColors.shell,
        textTheme: GoogleFonts.spaceGroteskTextTheme().apply(
          bodyColor: AppColors.ink,
          displayColor: AppColors.ink,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.shell,
          foregroundColor: AppColors.ink,
          elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.mint),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.mint),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.teal, width: 1.5),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
      ),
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
  }

  Future<void> _restoreSession() async {
    try {
      final prefs = await SharedPreferences.getInstance();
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
      // Handle MissingPluginException on web platform
      debugPrint('SharedPreferences not available: $e');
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
      // Handle MissingPluginException on web platform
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
      // Handle MissingPluginException on web platform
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

class AuthFlow extends StatefulWidget {
  final ValueChanged<UserSession> onLogin;

  const AuthFlow({super.key, required this.onLogin});

  @override
  State<AuthFlow> createState() => _AuthFlowState();
}

class _AuthFlowState extends State<AuthFlow> {
  bool _showSignup = false;

  @override
  Widget build(BuildContext context) {
    if (_showSignup) {
      return SignupScreen(
        onBackToLogin: () {
          setState(() {
            _showSignup = false;
          });
        },
      );
    }

    return LoginScreen(
      onLogin: widget.onLogin,
      onSignup: () {
        setState(() {
          _showSignup = true;
        });
      },
    );
  }
}

class LoginScreen extends StatefulWidget {
  final ValueChanged<UserSession> onLogin;
  final VoidCallback onSignup;

  const LoginScreen({super.key, required this.onLogin, required this.onSignup});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String? _error;
  bool _submitting = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  DemoUser? _matchUser(String email, String password) {
    for (final user in demoUsers) {
      if (user.email.toLowerCase() == email.toLowerCase() &&
          user.password == password) {
        return user;
      }
    }
    return null;
  }

  Future<void> _submit() async {
    setState(() {
      _error = null;
    });

    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _submitting = true;
    });

    await Future.delayed(const Duration(milliseconds: 450));

    final user = _matchUser(
      _emailController.text.trim(),
      _passwordController.text.trim(),
    );

    if (user == null) {
      setState(() {
        _error = 'Invalid credentials. Use the demo accounts below.';
        _submitting = false;
      });
      return;
    }

    widget.onLogin(
      UserSession(role: user.role, email: user.email, name: user.name),
    );
  }

  void _quickLogin(UserRole role) {
    final user = demoUsers.firstWhere((demo) => demo.role == role);
    widget.onLogin(
      UserSession(role: user.role, email: user.email, name: user.name),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const AuthBackground(),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: AppCard(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Login',
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Role based entry to Student, College, and Company workflows.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.slate,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: const InputDecoration(
                                labelText: 'Email',
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Enter your email.';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: true,
                              decoration: const InputDecoration(
                                labelText: 'Password',
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Enter your password.';
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                      if (_error != null) ...[
                        const SizedBox(height: 12),
                        Text(
                          _error!,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: AppColors.danger),
                        ),
                      ],
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _submitting ? null : _submit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.teal,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: _submitting
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Text('Login'),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Text(
                            'New here?',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: AppColors.slate),
                          ),
                          TextButton(
                            onPressed: widget.onSignup,
                            child: const Text('Create an account'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Demo access',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          ActionButton(
                            label: 'Login as Student',
                            icon: Icons.school_rounded,
                            onPressed: () => _quickLogin(UserRole.student),
                          ),
                          ActionButton(
                            label: 'Login as College',
                            icon: Icons.apartment_rounded,
                            onPressed: () => _quickLogin(UserRole.college),
                          ),
                          ActionButton(
                            label: 'Login as Company',
                            icon: Icons.business_center_rounded,
                            onPressed: () => _quickLogin(UserRole.company),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Demo credentials',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: AppColors.slate,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: demoUsers
                            .map(
                              (user) => Padding(
                                padding: const EdgeInsets.only(bottom: 6),
                                child: Text(
                                  '${user.email} / ${user.password}',
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(color: AppColors.slate),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SignupScreen extends StatefulWidget {
  final VoidCallback onBackToLogin;

  const SignupScreen({super.key, required this.onBackToLogin});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  UserRole _selectedRole = UserRole.student;
  bool _submitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _submitting = true;
    });

    await Future.delayed(const Duration(milliseconds: 500));

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Signup successful. Please login.')),
    );

    widget.onBackToLogin();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const AuthBackground(),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: AppCard(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Create account',
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Signup is demo-only. We will redirect you to login.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.slate,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            TextFormField(
                              controller: _nameController,
                              decoration: const InputDecoration(
                                labelText: 'Full name',
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Enter your name.';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: const InputDecoration(
                                labelText: 'Email',
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Enter your email.';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: true,
                              decoration: const InputDecoration(
                                labelText: 'Password',
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Enter your password.';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            DropdownButtonFormField<UserRole>(
                              value: _selectedRole,
                              decoration: const InputDecoration(
                                labelText: 'Role',
                              ),
                              items: UserRole.values
                                  .map(
                                    (role) => DropdownMenuItem(
                                      value: role,
                                      child: Text(_roleLabel(role)),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (role) {
                                if (role == null) {
                                  return;
                                }
                                setState(() {
                                  _selectedRole = role;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _submitting ? null : _submit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.teal,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: _submitting
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Text('Signup'),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextButton(
                        onPressed: widget.onBackToLogin,
                        child: const Text('Back to login'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AuthBackground extends StatelessWidget {
  const AuthBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.shell, AppColors.mint, AppColors.sand],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -80,
            left: -60,
            child: _Orb(color: AppColors.teal.withOpacity(0.12), size: 220),
          ),
          Positioned(
            top: 120,
            right: -90,
            child: _Orb(color: AppColors.coral.withOpacity(0.16), size: 260),
          ),
          Positioned(
            bottom: -100,
            left: 40,
            child: _Orb(color: AppColors.amber.withOpacity(0.18), size: 240),
          ),
        ],
      ),
    );
  }
}

class _Orb extends StatelessWidget {
  final Color color;
  final double size;

  const _Orb({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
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
  bool _collegeHiringOpen = true;
  bool _collegeAdmissionsOpen = true;
  bool _companyHiringActive = true;

  final List<FeedItem> _studentFeed = const [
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

  final List<ApplicationItem> _applications = const [
    ApplicationItem(
      name: 'IIT Delhi',
      stage: 'Applied',
      status: 'Under Review',
    ),
    ApplicationItem(name: 'Google', stage: 'Interview', status: 'Shortlisted'),
    ApplicationItem(name: 'TCS', stage: 'Applied', status: 'Rejected'),
  ];

  final List<ExploreCardData> _exploreColleges = const [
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

  final List<SavedItem> _savedItems = const [
    SavedItem(title: 'IIT Delhi', subtitle: 'B.Tech CSE | Open'),
    SavedItem(title: 'Google Frontend Intern', subtitle: 'Bengaluru | 12 LPA'),
  ];

  final List<ChatThread> _studentThreads = const [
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

  final List<CourseItem> _courses = [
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

  final List<StudentItem> _collegeStudents = const [
    StudentItem(name: 'Rahul Sharma', course: 'CSE', status: 'Applied'),
    StudentItem(name: 'Ankita Rao', course: 'CSE', status: 'Applied'),
    StudentItem(name: 'Ishaan Gupta', course: 'ECE', status: 'Interview'),
  ];

  final List<CompanyItem> _collegeCompanies = const [
    CompanyItem(name: 'Google', status: 'Hiring'),
    CompanyItem(name: 'TCS', status: 'Hiring'),
    CompanyItem(name: 'Flipkart', status: 'Pending'),
  ];

  final List<InvitationItem> _collegeInvitations = const [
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

  final List<ChatThread> _collegeThreads = const [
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

  final List<RoleItem> _companyRoles = [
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

  final List<CollegeItem> _companyColleges = const [
    CollegeItem(name: 'IIT Delhi', status: 'Open'),
    CollegeItem(name: 'BITS Pilani', status: 'Open'),
    CollegeItem(name: 'NIT Trichy', status: 'Limited'),
  ];

  final List<CandidateItem> _companyCandidates = const [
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

  final List<CompanyInviteItem> _companyInvites = const [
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

  final List<ChatThread> _companyThreads = const [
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

  List<_NavItem> _navItems() {
    switch (widget.session.role) {
      case UserRole.student:
        return [
          _NavItem('Home', Icons.home_rounded, _buildStudentHome),
          _NavItem('Explore', Icons.search_rounded, _buildStudentExplore),
          _NavItem(
            'Applications',
            Icons.folder_rounded,
            _buildStudentApplications,
          ),
          _NavItem(
            'Messages',
            Icons.chat_bubble_rounded,
            _buildStudentMessages,
          ),
          _NavItem('Saved', Icons.bookmark_rounded, _buildStudentSaved),
          _NavItem('Profile', Icons.person_rounded, _buildStudentProfile),
        ];
      case UserRole.college:
        return [
          _NavItem(
            'Dashboard',
            Icons.dashboard_rounded,
            _buildCollegeDashboard,
          ),
          _NavItem('Courses', Icons.school_rounded, _buildCollegeCourses),
          _NavItem('Students', Icons.people_rounded, _buildCollegeStudents),
          _NavItem('Companies', Icons.business_rounded, _buildCollegeCompanies),
          _NavItem('Invitations', Icons.mail_rounded, _buildCollegeInvitations),
          _NavItem(
            'Messages',
            Icons.chat_bubble_rounded,
            _buildCollegeMessages,
          ),
          _NavItem('Settings', Icons.settings_rounded, _buildCollegeSettings),
        ];
      case UserRole.company:
        return [
          _NavItem(
            'Dashboard',
            Icons.dashboard_rounded,
            _buildCompanyDashboard,
          ),
          _NavItem('Roles', Icons.work_rounded, _buildCompanyRoles),
          _NavItem('Colleges', Icons.apartment_rounded, _buildCompanyColleges),
          _NavItem(
            'Candidates',
            Icons.people_alt_rounded,
            _buildCompanyCandidates,
          ),
          _NavItem('Invitations', Icons.mail_rounded, _buildCompanyInvitations),
          _NavItem(
            'Messages',
            Icons.chat_bubble_rounded,
            _buildCompanyMessages,
          ),
          _NavItem('Settings', Icons.settings_rounded, _buildCompanySettings),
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
                  title: Text(_roleLabel(widget.session.role)),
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
                    session: widget.session,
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
                    session: widget.session,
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

  Widget _buildStudentHome() {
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
            children: _studentFeed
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

  Widget _buildStudentExplore() {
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
          LayoutBuilder(
            builder: (context, constraints) {
              final cardWidth = constraints.maxWidth >= 900
                  ? 360.0
                  : constraints.maxWidth;
              return Wrap(
                spacing: 16,
                runSpacing: 16,
                children: _exploreColleges
                    .map(
                      (college) => SizedBox(
                        width: cardWidth,
                        child: CollegeCard(data: college),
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

  Widget _buildStudentApplications() {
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
            children: _applications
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

  Widget _buildStudentMessages() {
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
            children: _studentThreads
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

  Widget _buildStudentSaved() {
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
            children: _savedItems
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

  Widget _buildStudentProfile() {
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
                          widget.session.name,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.session.email,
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

  Widget _buildCollegeDashboard() {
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

  Widget _buildCollegeCourses() {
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

  Widget _buildCollegeStudents() {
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
            children: _collegeStudents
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

  Widget _buildCollegeCompanies() {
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
            children: _collegeCompanies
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

  Widget _buildCollegeInvitations() {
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
            children: _collegeInvitations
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

  Widget _buildCollegeMessages() {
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
            children: _collegeThreads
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

  Widget _buildCollegeSettings() {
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

  Widget _buildCompanyDashboard() {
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

  Widget _buildCompanyRoles() {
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
            children: _companyRoles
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

  Widget _buildCompanyColleges() {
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
            children: _companyColleges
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

  Widget _buildCompanyCandidates() {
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
            children: _companyCandidates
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

  Widget _buildCompanyInvitations() {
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
            children: _companyInvites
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

  Widget _buildCompanyMessages() {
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
            children: _companyThreads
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

  Widget _buildCompanySettings() {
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

class _NavItem {
  final String label;
  final IconData icon;
  final Widget Function() builder;

  const _NavItem(this.label, this.icon, this.builder);
}

class SidebarMenu extends StatelessWidget {
  final UserSession session;
  final List<_NavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelect;
  final VoidCallback onLogout;
  final bool inDrawer;

  const SidebarMenu({
    super.key,
    required this.session,
    required this.items,
    required this.selectedIndex,
    required this.onSelect,
    required this.onLogout,
    this.inDrawer = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: inDrawer ? double.infinity : 260,
      decoration: const BoxDecoration(color: AppColors.sidebar),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'CampusFlow',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _roleLabel(session.role),
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: Colors.white70),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  final selected = index == selectedIndex;
                  return Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                      color: selected
                          ? AppColors.sidebarSurface
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: ListTile(
                      leading: Icon(item.icon, color: Colors.white),
                      title: Text(
                        item.label,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: selected
                              ? FontWeight.w600
                              : FontWeight.w500,
                        ),
                      ),
                      onTap: () => onSelect(index),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              child: AppCard(
                color: AppColors.sidebarSurface,
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.white24,
                      child: const Icon(
                        Icons.person_rounded,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            session.name,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            session.email,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: Colors.white70),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: onLogout,
                      icon: const Icon(
                        Icons.logout_rounded,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ContentScroll extends StatelessWidget {
  final Widget child;

  const ContentScroll({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
      child: child,
    );
  }
}

class PageHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget? trailing;

  const PageHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: AppColors.slate),
              ),
            ],
          ),
        ),
        if (trailing != null) ...[const SizedBox(width: 12), trailing!],
      ],
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const SectionHeader({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: AppColors.slate),
        ),
      ],
    );
  }
}

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? color;

  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.mint),
        boxShadow: [
          BoxShadow(
            color: AppColors.ink.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}

class StatCard extends StatelessWidget {
  final String label;
  final String value;
  final String helper;
  final IconData icon;
  final Color tint;

  const StatCard({
    super.key,
    required this.label,
    required this.value,
    required this.helper,
    required this.icon,
    required this.tint,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(18),
      child: SizedBox(
        width: 220,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 44,
              width: 44,
              decoration: BoxDecoration(
                color: tint.withOpacity(0.14),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: tint),
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(
              helper,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppColors.slate),
            ),
          ],
        ),
      ),
    );
  }
}

class StatusStyle {
  final Color background;
  final Color foreground;

  const StatusStyle(this.background, this.foreground);
}

StatusStyle statusStyle(String status) {
  final normalized = status.toLowerCase();
  switch (normalized) {
    case 'open':
    case 'hiring':
    case 'hiring open':
    case 'hiring active':
    case 'accepted':
    case 'shortlisted':
      return const StatusStyle(AppColors.success, Colors.white);
    case 'limited':
    case 'pending':
    case 'under review':
      return const StatusStyle(AppColors.warning, Colors.white);
    case 'closed':
    case 'rejected':
    case 'hiring closed':
    case 'hiring paused':
      return const StatusStyle(AppColors.danger, Colors.white);
    case 'applied':
    case 'interview':
      return const StatusStyle(AppColors.info, Colors.white);
    case 'email verified':
      return const StatusStyle(AppColors.teal, Colors.white);
    default:
      return const StatusStyle(AppColors.slate, Colors.white);
  }
}

class StatusPill extends StatelessWidget {
  final String label;
  final StatusStyle style;

  const StatusPill({super.key, required this.label, required this.style});

  factory StatusPill.fromStatus(String status) {
    return StatusPill(label: status, style: statusStyle(status));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: style.background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: style.foreground,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class TagChip extends StatelessWidget {
  final String label;

  const TagChip({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.mint,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.teal.withOpacity(0.2)),
      ),
      child: Text(
        label,
        style: Theme.of(
          context,
        ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }
}

class ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  final bool filled;
  final bool compact;
  final Color? color;

  const ActionButton({
    super.key,
    required this.label,
    required this.icon,
    this.onPressed,
    this.filled = false,
    this.compact = true,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final baseColor = color ?? Theme.of(context).colorScheme.primary;
    final padding = compact
        ? const EdgeInsets.symmetric(horizontal: 12, vertical: 10)
        : const EdgeInsets.symmetric(horizontal: 16, vertical: 14);
    final resolvedOnPressed = onPressed ?? () {};

    if (filled) {
      return ElevatedButton.icon(
        onPressed: resolvedOnPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: baseColor,
          foregroundColor: Colors.white,
          padding: padding,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        icon: Icon(icon, size: 18),
        label: Text(label),
      );
    }

    return OutlinedButton.icon(
      onPressed: resolvedOnPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: baseColor,
        padding: padding,
        side: BorderSide(color: baseColor.withOpacity(0.4)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      icon: Icon(icon, size: 18),
      label: Text(label),
    );
  }
}

class InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const InfoRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: AppColors.slate),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}

class FeedItem {
  final String title;
  final String subtitle;
  final String tag;
  final String meta;
  final String status;

  const FeedItem({
    required this.title,
    required this.subtitle,
    required this.tag,
    required this.meta,
    required this.status,
  });
}

class FeedCard extends StatelessWidget {
  final FeedItem item;

  const FeedCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              TagChip(label: item.tag),
              const Spacer(),
              StatusPill.fromStatus(item.status),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            item.title,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            item.subtitle,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: AppColors.slate),
          ),
          const SizedBox(height: 8),
          Text(
            item.meta,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: AppColors.slate),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              ActionButton(label: 'View', icon: Icons.visibility_rounded),
              ActionButton(
                label: 'Apply',
                icon: Icons.edit_rounded,
                filled: true,
              ),
              ActionButton(
                label: 'Chat',
                icon: Icons.chat_bubble_outline_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ExploreCardData {
  final String name;
  final String course;
  final String fees;
  final String placement;
  final String intake;
  final String location;
  final String status;

  const ExploreCardData({
    required this.name,
    required this.course,
    required this.fees,
    required this.placement,
    required this.intake,
    required this.location,
    required this.status,
  });
}

class CollegeCard extends StatelessWidget {
  final ExploreCardData data;

  const CollegeCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  data.name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              StatusPill.fromStatus(data.status),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '${data.course} | ${data.location}',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: AppColors.slate),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _Metric(label: 'Fees', value: data.fees),
              ),
              Expanded(
                child: _Metric(label: 'Placement', value: data.placement),
              ),
              Expanded(
                child: _Metric(label: 'Intake', value: data.intake),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              ActionButton(label: 'View', icon: Icons.visibility_rounded),
              ActionButton(
                label: 'Apply',
                icon: Icons.edit_rounded,
                filled: true,
              ),
              ActionButton(
                label: 'Chat',
                icon: Icons.chat_bubble_outline_rounded,
              ),
              ActionButton(label: 'Enquire', icon: Icons.help_outline_rounded),
              ActionButton(label: 'Email', icon: Icons.email_rounded),
            ],
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  final String label;
  final String value;

  const _Metric({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.labelSmall?.copyWith(color: AppColors.slate),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(
            context,
          ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

class ApplicationItem {
  final String name;
  final String stage;
  final String status;

  const ApplicationItem({
    required this.name,
    required this.stage,
    required this.status,
  });
}

class ApplicationCard extends StatelessWidget {
  final ApplicationItem item;

  const ApplicationCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${item.stage} | ${item.status}',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: AppColors.slate),
                ),
              ],
            ),
          ),
          StatusPill.fromStatus(item.status),
          const SizedBox(width: 12),
          Wrap(
            spacing: 8,
            children: const [
              ActionButton(label: 'View', icon: Icons.visibility_rounded),
              ActionButton(
                label: 'Chat',
                icon: Icons.chat_bubble_outline_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ChatThread {
  final String name;
  final String snippet;
  final String time;
  final String tag;

  const ChatThread({
    required this.name,
    required this.snippet,
    required this.time,
    required this.tag,
  });
}

class ChatCard extends StatelessWidget {
  final ChatThread thread;

  const ChatCard({super.key, required this.thread});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: AppColors.teal.withOpacity(0.15),
            child: const Icon(Icons.chat_bubble_rounded, color: AppColors.teal),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      thread.name,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 8),
                    TagChip(label: thread.tag),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  thread.snippet,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppColors.slate),
                ),
              ],
            ),
          ),
          Text(
            thread.time,
            style: Theme.of(
              context,
            ).textTheme.labelSmall?.copyWith(color: AppColors.slate),
          ),
        ],
      ),
    );
  }
}

class SavedItem {
  final String title;
  final String subtitle;

  const SavedItem({required this.title, required this.subtitle});
}

class SavedCard extends StatelessWidget {
  final SavedItem item;

  const SavedCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(Icons.bookmark_rounded, color: AppColors.amber.withOpacity(0.8)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  item.subtitle,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppColors.slate),
                ),
              ],
            ),
          ),
          Wrap(
            spacing: 8,
            children: const [
              ActionButton(label: 'View', icon: Icons.visibility_rounded),
              ActionButton(label: 'Remove', icon: Icons.delete_outline_rounded),
            ],
          ),
        ],
      ),
    );
  }
}

class CourseItem {
  final String name;
  final String fees;
  final String placement;
  final String intake;
  final String cutoff;
  bool hiringEnabled;
  final List<String> roles;

  CourseItem({
    required this.name,
    required this.fees,
    required this.placement,
    required this.intake,
    required this.cutoff,
    required this.hiringEnabled,
    required this.roles,
  });
}

class CourseCard extends StatelessWidget {
  final CourseItem course;
  final ValueChanged<bool> onToggle;

  const CourseCard({super.key, required this.course, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  course.name,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              StatusPill.fromStatus(course.hiringEnabled ? 'Open' : 'Closed'),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _Metric(label: 'Fees', value: course.fees),
              ),
              Expanded(
                child: _Metric(label: 'Placement', value: course.placement),
              ),
              Expanded(
                child: _Metric(label: 'Intake', value: course.intake),
              ),
              Expanded(
                child: _Metric(label: 'Cutoff', value: course.cutoff),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Enable hiring for this course',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              Switch(
                value: course.hiringEnabled,
                activeColor: AppColors.teal,
                onChanged: onToggle,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Allowed roles',
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: course.roles.map((role) => TagChip(label: role)).toList(),
          ),
          const SizedBox(height: 12),
          ActionButton(label: 'Edit roles', icon: Icons.edit_rounded),
        ],
      ),
    );
  }
}

class StudentItem {
  final String name;
  final String course;
  final String status;

  const StudentItem({
    required this.name,
    required this.course,
    required this.status,
  });
}

class StudentCard extends StatelessWidget {
  final StudentItem student;

  const StudentCard({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: AppColors.teal.withOpacity(0.15),
            child: const Icon(Icons.person_rounded, color: AppColors.teal),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  student.name,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  '${student.course} | ${student.status}',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppColors.slate),
                ),
              ],
            ),
          ),
          Wrap(
            spacing: 8,
            children: const [
              ActionButton(
                label: 'Accept',
                icon: Icons.check_rounded,
                filled: true,
              ),
              ActionButton(label: 'Reject', icon: Icons.close_rounded),
              ActionButton(
                label: 'Chat',
                icon: Icons.chat_bubble_outline_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CompanyItem {
  final String name;
  final String status;

  const CompanyItem({required this.name, required this.status});
}

class CompanyCard extends StatelessWidget {
  final CompanyItem item;

  const CompanyCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: AppColors.coral.withOpacity(0.15),
            child: const Icon(Icons.business_rounded, color: AppColors.coral),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  item.status,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppColors.slate),
                ),
              ],
            ),
          ),
          Wrap(
            spacing: 8,
            children: const [
              ActionButton(label: 'View', icon: Icons.visibility_rounded),
              ActionButton(
                label: 'Chat',
                icon: Icons.chat_bubble_outline_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class InvitationItem {
  final String company;
  final String role;
  final String salary;
  final String status;

  const InvitationItem({
    required this.company,
    required this.role,
    required this.salary,
    required this.status,
  });
}

class InvitationCard extends StatelessWidget {
  final InvitationItem item;

  const InvitationCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(Icons.mail_rounded, color: AppColors.info.withOpacity(0.8)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${item.company} | ${item.role}',
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  'Salary ${item.salary}',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppColors.slate),
                ),
              ],
            ),
          ),
          Wrap(
            spacing: 8,
            children: const [
              ActionButton(
                label: 'Accept',
                icon: Icons.check_rounded,
                filled: true,
              ),
              ActionButton(label: 'Reject', icon: Icons.close_rounded),
            ],
          ),
        ],
      ),
    );
  }
}

class SettingToggle extends StatelessWidget {
  final String title;
  final String description;
  final bool value;
  final ValueChanged<bool> onChanged;

  const SettingToggle({
    super.key,
    required this.title,
    required this.description,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 6),
              Text(
                description,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: AppColors.slate),
              ),
            ],
          ),
        ),
        Switch(value: value, activeColor: AppColors.teal, onChanged: onChanged),
      ],
    );
  }
}

class RoleItem {
  final String title;
  final String jobType;
  final String salary;
  bool accepting;

  RoleItem({
    required this.title,
    required this.jobType,
    required this.salary,
    required this.accepting,
  });
}

class RoleCard extends StatelessWidget {
  final RoleItem role;
  final ValueChanged<bool> onToggle;

  const RoleCard({super.key, required this.role, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  role.title,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              StatusPill.fromStatus(role.accepting ? 'Open' : 'Closed'),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _Metric(label: 'Type', value: role.jobType),
              ),
              Expanded(
                child: _Metric(label: 'Salary', value: role.salary),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Accept applications',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              Switch(
                value: role.accepting,
                activeColor: AppColors.teal,
                onChanged: onToggle,
              ),
            ],
          ),
          const SizedBox(height: 12),
          ActionButton(
            label: 'View applicants',
            icon: Icons.people_rounded,
            filled: true,
          ),
        ],
      ),
    );
  }
}

class CollegeItem {
  final String name;
  final String status;

  const CollegeItem({required this.name, required this.status});
}

class CompanyCollegeCard extends StatelessWidget {
  final CollegeItem college;

  const CompanyCollegeCard({super.key, required this.college});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: AppColors.teal.withOpacity(0.15),
            child: const Icon(Icons.school_rounded, color: AppColors.teal),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  college.name,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  college.status,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppColors.slate),
                ),
              ],
            ),
          ),
          Wrap(
            spacing: 8,
            children: const [
              ActionButton(
                label: 'Send invite',
                icon: Icons.send_rounded,
                filled: true,
              ),
              ActionButton(
                label: 'Chat',
                icon: Icons.chat_bubble_outline_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CandidateItem {
  final String name;
  final String course;
  final List<String> skills;

  const CandidateItem({
    required this.name,
    required this.course,
    required this.skills,
  });
}

class CandidateCard extends StatelessWidget {
  final CandidateItem candidate;

  const CandidateCard({super.key, required this.candidate});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: AppColors.amber.withOpacity(0.18),
            child: const Icon(Icons.person_rounded, color: AppColors.amber),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  candidate.name,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  candidate.course,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppColors.slate),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: candidate.skills
                      .map((skill) => TagChip(label: skill))
                      .toList(),
                ),
              ],
            ),
          ),
          Wrap(
            spacing: 8,
            children: const [
              ActionButton(
                label: 'Shortlist',
                icon: Icons.star_border_rounded,
                filled: true,
              ),
              ActionButton(label: 'Hire', icon: Icons.verified_rounded),
              ActionButton(
                label: 'Chat',
                icon: Icons.chat_bubble_outline_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CompanyInviteItem {
  final String college;
  final String role;
  final String status;

  const CompanyInviteItem({
    required this.college,
    required this.role,
    required this.status,
  });
}

class CompanyInviteCard extends StatelessWidget {
  final CompanyInviteItem item;

  const CompanyInviteCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(Icons.send_rounded, color: AppColors.info.withOpacity(0.8)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${item.college} | ${item.role}',
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  'Status: ${item.status}',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppColors.slate),
                ),
              ],
            ),
          ),
          StatusPill.fromStatus(item.status),
        ],
      ),
    );
  }
}

String _roleLabel(UserRole role) {
  switch (role) {
    case UserRole.student:
      return 'Student workspace';
    case UserRole.college:
      return 'College workspace';
    case UserRole.company:
      return 'Company workspace';
  }
}
