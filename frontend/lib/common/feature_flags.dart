import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String _studentCollegeSearchKey = 'feature_student_college_search';
const String _studentJobSearchKey = 'feature_student_job_search';
const String _studentRequirementKey = 'feature_student_requirement';
const String _companyInstantHiringKey = 'feature_company_instant_hiring';
const String _collegeGetCompaniesKey = 'feature_college_get_companies';

final ValueNotifier<bool> studentCollegeSearchEnabled = ValueNotifier<bool>(
  true,
);
final ValueNotifier<bool> studentJobSearchEnabled = ValueNotifier<bool>(true);
final ValueNotifier<String> studentRequirementPreset = ValueNotifier<String>(
  'All',
);
final ValueNotifier<bool> companyInstantHiringEnabled = ValueNotifier<bool>(
  true,
);
final ValueNotifier<bool> collegeGetCompaniesEnabled = ValueNotifier<bool>(
  true,
);

Future<void> loadFeatureFlags() async {
  final prefs = await SharedPreferences.getInstance();

  studentCollegeSearchEnabled.value =
      prefs.getBool(_studentCollegeSearchKey) ?? true;
  studentJobSearchEnabled.value = prefs.getBool(_studentJobSearchKey) ?? true;
  studentRequirementPreset.value =
      prefs.getString(_studentRequirementKey) ?? 'All';
  companyInstantHiringEnabled.value =
      prefs.getBool(_companyInstantHiringKey) ?? true;
  collegeGetCompaniesEnabled.value =
      prefs.getBool(_collegeGetCompaniesKey) ?? true;
}

Future<void> setStudentCollegeSearchEnabled(bool value) async {
  studentCollegeSearchEnabled.value = value;
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool(_studentCollegeSearchKey, value);
}

Future<void> setStudentJobSearchEnabled(bool value) async {
  studentJobSearchEnabled.value = value;
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool(_studentJobSearchKey, value);
}

Future<void> setStudentRequirementPreset(String value) async {
  studentRequirementPreset.value = value;
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString(_studentRequirementKey, value);
}

Future<void> setCompanyInstantHiringEnabled(bool value) async {
  companyInstantHiringEnabled.value = value;
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool(_companyInstantHiringKey, value);
}

Future<void> setCollegeGetCompaniesEnabled(bool value) async {
  collegeGetCompaniesEnabled.value = value;
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool(_collegeGetCompaniesKey, value);
}
