import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mess_management/commonController/messDBHelper.dart';
import 'package:mess_management/commonWidget/alertBox/message_box.dart';
import 'package:mess_management/pages/bazar/model/bazarModel.dart';
import 'package:mess_management/pages/deshboard/controller/deshboardController.dart';
import 'package:mess_management/pages/members/model/memberModel.dart';

class BazarController extends GetxController {
  final db = MessDBHelper();

  var isLoading = false.obs;
  var bazarList = <BazarModel>[].obs;
  var members = <MemberModel>[].obs;
  final memberNames = <int, String>{}.obs;
  var monthlyTotal = 0.0.obs;

  // form state
  var selectedMemberId = Rxn<int>();
  var selectedDate = DateTime.now().obs;
  final amountController = TextEditingController();
  final noteController = TextEditingController();
  int? editingId;

  @override
  void onInit() {
    super.onInit();
    loadMembers();
    loadBazar();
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

  Future<void> loadBazar() async {
    isLoading(true);
    final rows = await db.getAll("bazar", orderBy: "date DESC, id DESC");
    bazarList.value = rows.map((e) => BazarModel.fromMap(e)).toList();
    final monthPrefix = DateFormat('yyyy-MM').format(DateTime.now());
    monthlyTotal.value = await db.sumColumn("bazar", "amount", where: "date LIKE ?", whereArgs: ["$monthPrefix%"]);
    isLoading(false);
  }

  void prepareAdd() {
    editingId = null;
    selectedMemberId.value = members.isNotEmpty ? members.first.id : null;
    selectedDate.value = DateTime.now();
    amountController.clear();
    noteController.clear();
  }

  void prepareEdit(BazarModel b) {
    editingId = b.id;
    selectedMemberId.value = b.memberId;
    selectedDate.value = DateTime.tryParse(b.date) ?? DateTime.now();
    amountController.text = b.amount.toString();
    noteController.text = b.note;
  }

  Future<void> saveBazar() async {
    final amount = double.tryParse(amountController.text) ?? 0;
    if (amount <= 0) {
      warningMessageWidget("Required", "Enter a valid amount", "Close", () => Get.back());
      return;
    }
    final name = memberNames[selectedMemberId.value] ?? "";
    final data = {
      "memberId": selectedMemberId.value,
      "buyerName": name,
      "amount": amount,
      "date": fmt(selectedDate.value),
      "note": noteController.text.trim(),
    };
    if (editingId == null) {
      await db.insert("bazar", data);
    } else {
      await db.update("bazar", editingId!, data);
    }
    await loadBazar();
    _refreshDashboard();
    Get.back();
    messSnackbar("Saved", "Bazar entry ${editingId == null ? 'added' : 'updated'}");
  }

  Future<void> deleteBazar(BazarModel b) async {
    confirmMessageWidget("Delete Bazar", "Delete this expense entry?", () async {
      Get.back();
      await db.delete("bazar", b.id!);
      await loadBazar();
      _refreshDashboard();
      messSnackbar("Deleted", "Bazar entry removed");
    }, () => Get.back());
  }

  void _refreshDashboard() {
    if (Get.isRegistered<DeshboardController>()) {
      Get.find<DeshboardController>().loadAll();
    }
  }

  String nameFor(int? id) => id == null ? "External" : (memberNames[id] ?? "Member #$id");
}
