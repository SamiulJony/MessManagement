import 'package:get_storage/get_storage.dart';

/// Small app-level helpers and constants (analogue of the Dealer app's
/// crmApp.dart, but for local app config instead of remote API endpoints).
class MessAppConfig {
  static const String appName = "Mess Management";
  static const String appVersion = "1.0.0";

  // Roles
  static const String roleAdmin = "admin"; // manager / full control
  static const String roleMember = "member"; // view + add own meal

  // GetStorage keys
  static const String keyUserUid = "userUid";
  static const String keyUserName = "userName";
  static const String keyUserId = "userIdLogin";
  static const String keyUserEmail = "userEmail";
  static const String keyUserPhone = "userPhone";
  static const String keyUserPhoto = "userPhoto";
  static const String keyUserRole = "userRole";
  static const String keyMemberId = "memberId";
  static const String keyLoggedIn = "isLoggedIn";

  /// Firebase requires an email, but users log in with a User ID.
  /// We map a User ID to a deterministic synthetic email so login-by-id
  /// works without any lookup and even on a fresh install.
  static const String userIdEmailDomain = "@mess.app";
  static String userIdToEmail(String userId) =>
      "${userId.trim().toLowerCase()}$userIdEmailDomain";

  /// Formats a number with the configured currency symbol.
  static String money(num value) {
    final symbol = GetStorage().read('currency') ?? '৳';
    return "$symbol ${value.toStringAsFixed(2)}";
  }

  static bool get isAdmin =>
      (GetStorage().read(keyUserRole) ?? roleAdmin) == roleAdmin;
}
