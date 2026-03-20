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

String roleLabel(UserRole role) {
  switch (role) {
    case UserRole.student:
      return 'Student workspace';
    case UserRole.college:
      return 'College workspace';
    case UserRole.company:
      return 'Company workspace';
  }
}
