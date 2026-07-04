import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mess_management/commonController/messDBHelper.dart';
import 'package:mess_management/commonWidget/alertBox/message_box.dart';
import 'package:mess_management/pages/deshboard/controller/deshboardController.dart';
import 'package:mess_management/pages/members/model/memberModel.dart';
import 'package:mess_management/service/authService.dart';
import 'package:mess_management/service/messApp.dart';

class MemberController extends GetxController {
  final db = MessDBHelper();

  var isLoading = false.obs;
  var isSaving = false.obs;
  var members = <MemberModel>[].obs;

  // form fields (add / edit)
  final nameController = TextEditingController();
  final userIdController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  var selectedRole = MessAppConfig.roleMember.obs;
  int? editingId;

  @override
  void onInit() {
    super.onInit();
    loadMembers();
  }

  Future<void> loadMembers() async {
    isLoading(true);
    final rows = await db.getAll("members", orderBy: "name ASC");
    members.value = rows.map((e) => MemberModel.fromMap(e)).toList();
    isLoading(false);
  }

  void prepareAdd() {
    editingId = null;
    nameController.clear();
    userIdController.clear();
    emailController.clear();
    phoneController.clear();
    passwordController.clear();
    selectedRole.value = MessAppConfig.roleMember;
  }

  void prepareEdit(MemberModel m) {
    editingId = m.id;
    nameController.text = m.name;
    userIdController.text = m.userId;
    emailController.text = m.email;
    phoneController.text = m.phone;
    passwordController.text = m.password;
    selectedRole.value = m.role;
  }

  Future<void> saveMember() async {
    final name = nameController.text.trim();
    final userId = userIdController.text.trim();
    if (name.isEmpty) {
      warningMessageWidget("Required", "Member name is required", "Close", () => Get.back());
      return;
    }

    final isNew = editingId == null;
    // On add, a login account is created automatically from User ID + password.
    if (isNew && (userId.isEmpty || passwordController.text.length < 6)) {
      warningMessageWidget(
        "Required",
        "A User ID and a 6+ character password are required to create the member's login.",
        "Close",
        () => Get.back(),
      );
      return;
    }

    final data = {
      "name": name,
      "userId": userId,
      "email": emailController.text.trim(),
      "phone": phoneController.text.trim(),
      "password": passwordController.text.trim(),
      "role": selectedRole.value,
      "photoUrl": "",
      "joinDate": DateTime.now().toIso8601String(),
    };

    try {
      isSaving(true);
      if (isNew) {
        // Auto-create the Firebase login WITHOUT logging out the manager.
        await AuthService.createMemberAccountKeepingSession(
          MessAppConfig.userIdToEmail(userId),
          passwordController.text,
        );
        data["photoUrl"] = "";
        await db.insert("members", data);
      } else {
        data.remove("joinDate");
        await db.update("members", editingId!, data);
      }
      await loadMembers();
      _refreshDashboard();
      isSaving(false);
      Get.back();
      messSnackbar("Saved", isNew ? "Member added & login created" : "Member updated");
    } on FirebaseAuthException catch (e) {
      isSaving(false);
      final msg = e.code == "email-already-in-use"
          ? "That User ID is already taken. Choose another."
          : (e.message ?? e.code);
      warningMessageWidget("Could not create login", msg, "Close", () => Get.back());
    } catch (e) {
      isSaving(false);
      warningMessageWidget("Save Failed", "$e", "Close", () => Get.back());
    }
  }

  Future<void> deleteMember(MemberModel m) async {
    confirmMessageWidget(
      "Remove Member",
      "Delete ${m.name}? Their meals/deposits stay in records.",
      () async {
        Get.back();
        await db.delete("members", m.id!);
        await loadMembers();
        _refreshDashboard();
        messSnackbar("Removed", "${m.name} removed");
      },
      () => Get.back(),
    );
  }

  void _refreshDashboard() {
    if (Get.isRegistered<DeshboardController>()) {
      Get.find<DeshboardController>().loadAll();
    }
  }

  // ----------------------------- Member profile figures -----------------------------
  /// Returns {meals, paid, cost, due} for a single member using the live meal rate.
  Future<Map<String, double>> memberSummary(int memberId) async {
    final meals = await db.totalMeals(memberId: memberId);
    final deposits = await db.sumColumn("deposits", "amount", where: "memberId = ?", whereArgs: [memberId]);
    final bazarByMember = await db.sumColumn("bazar", "amount", where: "memberId = ?", whereArgs: [memberId]);

    double rate = 0;
    if (Get.isRegistered<DeshboardController>()) {
      rate = Get.find<DeshboardController>().mealRate.value;
    } else {
      final totalBazar = await db.sumColumn("bazar", "amount");
      final totalMeals = await db.totalMeals();
      rate = totalMeals > 0 ? totalBazar / totalMeals : 0;
    }

    final cost = meals * rate;
    final paid = deposits + bazarByMember; // money the member put in
    final due = cost - paid; // positive = owes, negative = gets back
    return {"meals": meals, "paid": paid, "cost": cost, "due": due};
  }
}
