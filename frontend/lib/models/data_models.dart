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

class SavedItem {
  final String title;
  final String subtitle;

  const SavedItem({required this.title, required this.subtitle});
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

class CompanyItem {
  final String name;
  final String status;

  const CompanyItem({required this.name, required this.status});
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

class RoleItem {
  final String title;
  final String jobType;
  final String salary;
  bool accepting;
  final List<String>? requiredSkills;
  final List<String>? eligibleCourses;

  RoleItem({
    required this.title,
    required this.jobType,
    required this.salary,
    required this.accepting,
    this.requiredSkills = const [],
    this.eligibleCourses = const [],
  });
}

class CollegeItem {
  final String name;
  final String status;

  const CollegeItem({required this.name, required this.status});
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
