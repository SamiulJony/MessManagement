import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mess_management/commonController/messDBHelper.dart';
import 'package:mess_management/commonWidget/alertBox/message_box.dart';
import 'package:mess_management/routingPage/routingPage.dart';
import 'package:mess_management/service/authService.dart';
import 'package:mess_management/service/imageHelper.dart';
import 'package:mess_management/service/messApp.dart';

class SignUpController extends GetxController {
  final nameController = TextEditingController();
  final userIdController = TextEditingController();
  final mobileController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  var photoPath = "".obs;
  var isLoading = false.obs;

  final db = MessDBHelper();
  final boxStorage = GetStorage();

  Future<void> pickPhoto() async {
    final path = await ImageHelper.pickAndSave();
    if (path != null) photoPath.value = path;
  }

  Future<void> signUp() async {
    final name = nameController.text.trim();
    final userId = userIdController.text.trim();
    if (name.isEmpty || userId.isEmpty || passwordController.text.length < 6) {
      warningMessageWidget(
        "Required",
        "Name, User ID and a 6+ character password are required.",
        "Close",
        () => Get.back(),
      );
      return;
    }
    try {
      isLoading(true);
      // Firebase account uses a synthetic email derived from the User ID.
      final User? user = await AuthService.registerWithEmail(
        MessAppConfig.userIdToEmail(userId),
        passwordController.text,
      );
      if (user == null) {
        isLoading(false);
        return;
      }

      final totalMembers = await db.count("members");
      final role = totalMembers == 0 ? MessAppConfig.roleAdmin : MessAppConfig.roleMember;

      final memberId = await db.insert("members", {
        "name": name,
        "userId": userId,
        "email": emailController.text.trim(),
        "phone": mobileController.text.trim(),
        "password": passwordController.text,
        "role": role,
        "photoUrl": photoPath.value,
        "joinDate": DateTime.now().toIso8601String(),
      });

      boxStorage.write(MessAppConfig.keyLoggedIn, true);
      boxStorage.write(MessAppConfig.keyUserUid, user.uid);
      boxStorage.write(MessAppConfig.keyUserName, name);
      boxStorage.write(MessAppConfig.keyUserId, userId);
      boxStorage.write(MessAppConfig.keyUserEmail, emailController.text.trim());
      boxStorage.write(MessAppConfig.keyUserPhone, mobileController.text.trim());
      boxStorage.write(MessAppConfig.keyUserPhoto, photoPath.value);
      boxStorage.write(MessAppConfig.keyUserRole, role);
      boxStorage.write(MessAppConfig.keyMemberId, memberId);

      isLoading(false);
      Get.offAllNamed(RoutingClass.getHomePageRouting());
      messSnackbar("Welcome", "Account created for $name");
    } on FirebaseAuthException catch (e) {
      isLoading(false);
      final msg = e.code == "email-already-in-use"
          ? "This User ID is already taken. Choose another."
          : (e.message ?? e.code);
      warningMessageWidget("Sign Up Failed", msg, "Close", () => Get.back());
    } catch (e) {
      isLoading(false);
      warningMessageWidget("Sign Up Failed", "$e", "Close", () => Get.back());
    }
  }
}
