import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Global role visibility toggles
/// College: "Campus Hiring Open" - signals college is ready for company hiring
/// Company: "Campus Hiring Active" - signals company is actively hiring from colleges

class RoleToggles {
  static const String _collegeHiringOpenKey = 'role_toggle_college_hiring_open';
  static const String _companyHiringActiveKey =
      'role_toggle_company_hiring_active';

  /// Notifiers for reactive updates
  static final ValueNotifier<bool> collegeHiringOpen = ValueNotifier<bool>(
    true,
  );
  static final ValueNotifier<bool> companyHiringActive = ValueNotifier<bool>(
    true,
  );

  /// Load toggles from persistent storage
  static Future<void> loadToggles() async {
    try {
      final prefs = await SharedPreferences.getInstance().timeout(
        const Duration(seconds: 2),
        onTimeout: () {
          debugPrint('SharedPreferences timeout in RoleToggles.loadToggles');
          throw Exception('Timeout');
        },
      );

      collegeHiringOpen.value = prefs.getBool(_collegeHiringOpenKey) ?? true;
      companyHiringActive.value =
          prefs.getBool(_companyHiringActiveKey) ?? true;
    } catch (e) {
      debugPrint('loadToggles error (using defaults): $e');
      // Continue with default values
      collegeHiringOpen.value = true;
      companyHiringActive.value = true;
    }
  }

  /// Save college toggle state
  static Future<void> setCollegeHiringOpen(bool value) async {
    collegeHiringOpen.value = value;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_collegeHiringOpenKey, value);
    } catch (e) {
      debugPrint('Failed to save college toggle: $e');
    }
  }

  /// Save company toggle state
  static Future<void> setCompanyHiringActive(bool value) async {
    companyHiringActive.value = value;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_companyHiringActiveKey, value);
    } catch (e) {
      debugPrint('Failed to save company toggle: $e');
    }
  }

  /// Check if interaction is allowed between college and company
  /// RULE: Connection happens ONLY when BOTH toggles are ON
  static bool isInteractionAllowed() {
    return collegeHiringOpen.value && companyHiringActive.value;
  }

  /// Get status message for UI display
  static String getInteractionStatus() {
    if (collegeHiringOpen.value && companyHiringActive.value) {
      return 'Ready for hiring';
    } else if (!collegeHiringOpen.value && !companyHiringActive.value) {
      return 'No hiring activity';
    } else if (collegeHiringOpen.value) {
      return 'Waiting for company hiring';
    } else {
      return 'College not ready for hiring';
    }
  }

  /// Check if college is visible to companies
  static bool isCollegeVisible() => collegeHiringOpen.value;

  /// Check if company is visible to colleges
  static bool isCompanyVisible() => companyHiringActive.value;
}
