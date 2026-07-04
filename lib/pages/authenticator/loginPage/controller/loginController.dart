import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mess_management/commonController/messDBHelper.dart';
import 'package:mess_management/commonWidget/alertBox/message_box.dart';
import 'package:mess_management/routingPage/routingPage.dart';
import 'package:mess_management/service/authService.dart';
import 'package:mess_management/service/messApp.dart';

class LoginController extends GetxController {
  final userIdController = TextEditingController();
  final passwordController = TextEditingController();
  final db = MessDBHelper();
  final boxStorage = GetStorage();

  var isLoading = false.obs;
  var checkBoxBool = true.obs;

  // ----------------------------- User ID + Password -----------------------------
  Future<void> loginWithUserId() async {
    final userId = userIdController.text.trim();
    if (userId.isEmpty || passwordController.text.isEmpty) {
      warningMessageWidget("Required", "Enter User ID and password", "Close", () => Get.back());
      return;
    }
    await _runAuth(() => AuthService.signInWithEmail(
          MessAppConfig.userIdToEmail(userId),
          passwordController.text,
        ), userId: userId);
  }

  // ----------------------------- Google -----------------------------
  Future<void> loginWithGoogle() async {
    await _runAuth(() => AuthService.signInWithGoogle());
  }

  // ----------------------------- Facebook -----------------------------
  Future<void> loginWithFacebook() async {
    await _runAuth(() => AuthService.signInWithFacebook());
  }

  /// Shared auth runner — calls Firebase, then resolves the member record
  /// (by userId when logging in with User ID, otherwise by email), persists
  /// the session, and navigates home.
  Future<void> _runAuth(Future<User?> Function() authCall, {String? userId}) async {
    try {
      isLoading(true);
      final User? user = await authCall();
      if (user == null) {
        isLoading(false);
        return; // cancelled
      }
      await _onAuthenticated(user: user, userId: userId);
    } on FirebaseAuthException catch (e) {
      isLoading(false);
      warningMessageWidget("Login Failed", e.message ?? e.code, "Close", () => Get.back());
    } catch (e) {
      isLoading(false);
      warningMessageWidget("Login Failed", "Could not sign in.\n\n$e", "Close", () => Get.back());
    }
  }

  Future<void> _onAuthenticated({required User user, String? userId}) async {
    final email = user.email ?? "";
    // Find the member record: prefer userId, then email.
    List<Map<String, dynamic>> existing = [];
    if (userId != null && userId.isNotEmpty) {
      existing = await db.query("members", where: "userId = ?", whereArgs: [userId]);
    }
    if (existing.isEmpty && email.isNotEmpty) {
      existing = await db.query("members", where: "email = ?", whereArgs: [email]);
    }
    final totalMembers = await db.count("members");

    String role = MessAppConfig.roleMember;
    int memberId;
    String name = user.displayName ?? (userId ?? (email.isNotEmpty ? email.split('@').first : "User"));
    String phone = "";
    String photo = user.photoURL ?? "";

    if (existing.isNotEmpty) {
      final row = existing.first;
      memberId = row["id"] as int;
      role = (row["role"] as String?) ?? MessAppConfig.roleMember;
      name = (row["name"] as String?)?.isNotEmpty == true ? row["name"] as String : name;
      phone = (row["phone"] as String?) ?? "";
      photo = (row["photoUrl"] as String?)?.isNotEmpty == true ? row["photoUrl"] as String : photo;
    } else {
      role = totalMembers == 0 ? MessAppConfig.roleAdmin : MessAppConfig.roleMember;
      memberId = await db.insert("members", {
        "name": name,
        "userId": userId ?? "",
        "email": email,
        "phone": phone,
        "password": "",
        "role": role,
        "photoUrl": photo,
        "joinDate": DateTime.now().toIso8601String(),
      });
    }

    boxStorage.write(MessAppConfig.keyLoggedIn, true);
    boxStorage.write(MessAppConfig.keyUserUid, user.uid);
    boxStorage.write(MessAppConfig.keyUserName, name);
    boxStorage.write(MessAppConfig.keyUserId, userId ?? "");
    boxStorage.write(MessAppConfig.keyUserEmail, email);
    boxStorage.write(MessAppConfig.keyUserPhone, phone);
    boxStorage.write(MessAppConfig.keyUserPhoto, photo);
    boxStorage.write(MessAppConfig.keyUserRole, role);
    boxStorage.write(MessAppConfig.keyMemberId, memberId);

    isLoading(false);
    Get.offAllNamed(RoutingClass.getHomePageRouting());
    messSnackbar("Welcome", "Signed in as $name");
  }

  Future<void> forgetPassword() async {
    final userId = userIdController.text.trim();
    if (userId.isEmpty) {
      warningMessageWidget("Required", "Enter your User ID first", "Close", () => Get.back());
      return;
    }
    // Look up the member's real email to send the reset link.
    final rows = await db.query("members", where: "userId = ?", whereArgs: [userId]);
    final realEmail = rows.isNotEmpty ? (rows.first["email"] as String? ?? "") : "";
    if (realEmail.isEmpty) {
      warningMessageWidget("Not found", "No email on file for this User ID.", "Close", () => Get.back());
      return;
    }
    try {
      await AuthService.resetPassword(realEmail);
      successMessageWidget("Sent", "Password reset email sent to $realEmail.", "Close", () => Get.back());
    } catch (e) {
      warningMessageWidget("Failed", "$e", "Close", () => Get.back());
    }
  }
}
