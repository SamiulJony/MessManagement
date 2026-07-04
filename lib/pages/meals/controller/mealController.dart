import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mess_management/commonController/messDBHelper.dart';
import 'package:mess_management/commonWidget/alertBox/message_box.dart';
import 'package:mess_management/pages/deshboard/controller/deshboardController.dart';
import 'package:mess_management/pages/meals/model/mealModel.dart';
import 'package:mess_management/pages/members/model/memberModel.dart';

class MealController extends GetxController {
  final db = MessDBHelper();

  var isLoading = false.obs;
  var meals = <MealModel>[].obs;
  var members = <MemberModel>[].obs;
  final memberNames = <int, String>{}.obs;

  // form state
  var selectedMemberId = Rxn<int>();
  var selectedDate = DateTime.now().obs;
  final breakfastController = TextEditingController(text: "1");
  final lunchController = TextEditingController(text: "1");
  final dinnerController = TextEditingController(text: "1");
  int? editingId;

  @override
  void onInit() {
    super.onInit();
    loadMembers();
    loadMeals();
  }

  String fmt(DateTime d) => DateFormat('yyyy-MM-dd').format(d);

  Future<void> loadMembers() async {
    final rows = await db.getAll("members", orderBy: "name ASC");
    members.value = rows.map((e) => MemberModel.fromMap(e)).toList();
    memberNames.clear();
    for (final m in members) {
      if (m.id != null) memberNames[m.id!] = m.name;
    }
  }

  Future<void> loadMeals() async {
    isLoading(true);
    final rows = await db.getAll("meals", orderBy: "date DESC, id DESC");
    meals.value = rows.map((e) => MealModel.fromMap(e)).toList();
    isLoading(false);
  }

  void prepareAdd() {
    editingId = null;
    selectedMemberId.value = members.isNotEmpty ? members.first.id : null;
    selectedDate.value = DateTime.now();
    breakfastController.text = "1";
    lunchController.text = "1";
    dinnerController.text = "1";
  }

  void prepareEdit(MealModel m) {
    editingId = m.id;
    selectedMemberId.value = m.memberId;
    selectedDate.value = DateTime.tryParse(m.date) ?? DateTime.now();
    breakfastController.text = m.breakfast.toString();
    lunchController.text = m.lunch.toString();
    dinnerController.text = m.dinner.toString();
  }

  Future<void> saveMeal() async {
    if (selectedMemberId.value == null) {
      warningMessageWidget("Required", "Select a member", "Close", () => Get.back());
      return;
    }
    final data = {
      "memberId": selectedMemberId.value,
      "date": fmt(selectedDate.value),
      "breakfast": double.tryParse(breakfastController.text) ?? 0,
      "lunch": double.tryParse(lunchController.text) ?? 0,
      "dinner": double.tryParse(dinnerController.text) ?? 0,
    };
    if (editingId == null) {
      await db.insert("meals", data);
    } else {
      await db.update("meals", editingId!, data);
    }
    await loadMeals();
    _refreshDashboard();
    Get.back();
    messSnackbar("Saved", "Meal entry ${editingId == null ? 'added' : 'updated'}");
  }

  Future<void> deleteMeal(MealModel m) async {
    confirmMessageWidget("Delete Meal", "Delete this meal entry?", () async {
      Get.back();
      await db.delete("meals", m.id!);
      await loadMeals();
      _refreshDashboard();
      messSnackbar("Deleted", "Meal entry removed");
    }, () => Get.back());
  }

  void _refreshDashboard() {
    if (Get.isRegistered<DeshboardController>()) {
      Get.find<DeshboardController>().loadAll();
    }
  }

  String nameFor(int id) => memberNames[id] ?? "Member #$id";
}
