import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mess_management/commonController/messDBHelper.dart';
import 'package:mess_management/commonWidget/alertBox/message_box.dart';
import 'package:mess_management/pages/deshboard/controller/deshboardController.dart';
import 'package:mess_management/service/imageHelper.dart';
import 'package:mess_management/service/messApp.dart';

/// Lets the logged-in user view and update their own profile
/// (name, mobile, email, photo). User ID and role are read-only.
class ProfileController extends GetxController {
  final db = MessDBHelper();
  final boxStorage = GetStorage();

  final nameController = TextEditingController();
  final mobileController = TextEditingController();
  final emailController = TextEditingController();

  var userId = "".obs;
  var role = "".obs;
  var photoPath = "".obs;
  var isLoading = false.obs;
  var isSaving = false.obs;
  int? memberId;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    isLoading(true);
    memberId = boxStorage.read(MessAppConfig.keyMemberId);
    if (memberId != null) {
      final rows = await db.query("members", where: "id = ?", whereArgs: [memberId]);
      if (rows.isNotEmpty) {
        final m = rows.first;
        nameController.text = (m["name"] ?? "") as String;
        mobileController.text = (m["phone"] ?? "") as String;
        emailController.text = (m["email"] ?? "") as String;
        userId.value = (m["userId"] ?? "") as String;
        role.value = (m["role"] ?? "") as String;
        photoPath.value = (m["photoUrl"] ?? "") as String;
      }
    }
    // Fall back to stored session values if no DB row.
    if (nameController.text.isEmpty) {
      nameController.text = boxStorage.read(MessAppConfig.keyUserName) ?? "";
    }
    if (userId.value.isEmpty) userId.value = boxStorage.read(MessAppConfig.keyUserId) ?? "";
    if (role.value.isEmpty) role.value = boxStorage.read(MessAppConfig.keyUserRole) ?? "";
    isLoading(false);
  }

  Future<void> pickPhoto() async {
    final path = await ImageHelper.pickAndSave();
    if (path != null) photoPath.value = path;
  }

  Future<void> save() async {
    if (nameController.text.trim().isEmpty) {
      warningMessageWidget("Required", "Name cannot be empty", "Close", () => Get.back());
      return;
    }
    try {
      isSaving(true);
      final data = {
        "name": nameController.text.trim(),
        "phone": mobileController.text.trim(),
        "email": emailController.text.trim(),
        "photoUrl": photoPath.value,
      };
      if (memberId != null) {
        await db.update("members", memberId!, data);
      }
      // Keep the session cache in sync so the drawer/dashboard update.
      boxStorage.write(MessAppConfig.keyUserName, nameController.text.trim());
      boxStorage.write(MessAppConfig.keyUserPhone, mobileController.text.trim());
      boxStorage.write(MessAppConfig.keyUserEmail, emailController.text.trim());
      boxStorage.write(MessAppConfig.keyUserPhoto, photoPath.value);

      if (Get.isRegistered<DeshboardController>()) {
        Get.find<DeshboardController>().userName.value = nameController.text.trim();
      }
      isSaving(false);
      messSnackbar("Saved", "Profile updated");
    } catch (e) {
      isSaving(false);
      warningMessageWidget("Save Failed", "$e", "Close", () => Get.back());
    }
  }
}
