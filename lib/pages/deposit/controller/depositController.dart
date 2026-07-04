import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mess_management/commonController/messDBHelper.dart';
import 'package:mess_management/commonWidget/alertBox/message_box.dart';
import 'package:mess_management/pages/deposit/model/depositModel.dart';
import 'package:mess_management/pages/deshboard/controller/deshboardController.dart';
import 'package:mess_management/pages/members/model/memberModel.dart';

class DepositController extends GetxController {
  final db = MessDBHelper();

  var isLoading = false.obs;
  var deposits = <DepositModel>[].obs;
  var members = <MemberModel>[].obs;
  final memberNames = <int, String>{}.obs;
  var totalDeposit = 0.0.obs;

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
    loadDeposits();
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

  Future<void> loadDeposits() async {
    isLoading(true);
    final rows = await db.getAll("deposits", orderBy: "date DESC, id DESC");
    deposits.value = rows.map((e) => DepositModel.fromMap(e)).toList();
    totalDeposit.value = await db.sumColumn("deposits", "amount");
    isLoading(false);
  }

  void prepareAdd() {
    editingId = null;
    selectedMemberId.value = members.isNotEmpty ? members.first.id : null;
    selectedDate.value = DateTime.now();
    amountController.clear();
    noteController.clear();
  }

  void prepareEdit(DepositModel d) {
    editingId = d.id;
    selectedMemberId.value = d.memberId;
    selectedDate.value = DateTime.tryParse(d.date) ?? DateTime.now();
    amountController.text = d.amount.toString();
    noteController.text = d.note;
  }

  Future<void> saveDeposit() async {
    final amount = double.tryParse(amountController.text) ?? 0;
    if (selectedMemberId.value == null || amount <= 0) {
      warningMessageWidget("Required", "Select member and enter a valid amount", "Close", () => Get.back());
      return;
    }
    final data = {
      "memberId": selectedMemberId.value,
      "amount": amount,
      "date": fmt(selectedDate.value),
      "note": noteController.text.trim(),
    };
    if (editingId == null) {
      await db.insert("deposits", data);
    } else {
      await db.update("deposits", editingId!, data);
    }
    await loadDeposits();
    _refreshDashboard();
    Get.back();
    messSnackbar("Saved", "Deposit ${editingId == null ? 'added' : 'updated'}");
  }

  Future<void> deleteDeposit(DepositModel d) async {
    confirmMessageWidget("Delete Deposit", "Delete this deposit entry?", () async {
      Get.back();
      await db.delete("deposits", d.id!);
      await loadDeposits();
      _refreshDashboard();
      messSnackbar("Deleted", "Deposit removed");
    }, () => Get.back());
  }

  void _refreshDashboard() {
    if (Get.isRegistered<DeshboardController>()) {
      Get.find<DeshboardController>().loadAll();
    }
  }

  String nameFor(int id) => memberNames[id] ?? "Member #$id";
}
