import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mess_management/commonController/messDBHelper.dart';
import 'package:mess_management/pages/members/model/memberModel.dart';

/// A single row in the member-wise report.
class MemberReportRow {
  final String name;
  final double meals;
  final double paid;
  final double cost;
  double get due => cost - paid;
  MemberReportRow({required this.name, required this.meals, required this.paid, required this.cost});
}

class ReportController extends GetxController {
  final db = MessDBHelper();

  var isLoading = false.obs;
  // 0 = daily, 1 = monthly, 2 = member-wise
  var tabIndex = 0.obs;

  var selectedDate = DateTime.now().obs;
  var selectedMonth = DateTime.now().obs;

  // figures
  var totalMeals = 0.0.obs;
  var totalCost = 0.0.obs;
  var totalDeposit = 0.0.obs;
  var mealRate = 0.0.obs;
  var rows = <MemberReportRow>[].obs;

  @override
  void onInit() {
    super.onInit();
    generate();
  }

  String get _dayKey => DateFormat('yyyy-MM-dd').format(selectedDate.value);
  String get _monthKey => DateFormat('yyyy-MM').format(selectedMonth.value);

  Future<void> generate() async {
    isLoading(true);
    try {
      if (tabIndex.value == 0) {
        await _daily();
      } else {
        await _monthOrMember();
      }
    } finally {
      isLoading(false);
    }
  }

  Future<void> _daily() async {
    totalMeals.value = await db.totalMeals(date: _dayKey);
    totalCost.value = await db.sumColumn("bazar", "amount", where: "date = ?", whereArgs: [_dayKey]);
    totalDeposit.value = await db.sumColumn("deposits", "amount", where: "date = ?", whereArgs: [_dayKey]);
    final allMeals = await db.totalMeals();
    final allCost = await db.sumColumn("bazar", "amount");
    mealRate.value = allMeals > 0 ? allCost / allMeals : 0;
    rows.clear();
  }

  Future<void> _monthOrMember() async {
    final like = "$_monthKey%";

    // Monthly totals (use month-scoped meals & cost)
    final db0 = await db.database;
    final mealRow = await db0.rawQuery(
      "SELECT IFNULL(SUM(breakfast+lunch+dinner),0) AS t FROM meals WHERE date LIKE ?",
      [like],
    );
    totalMeals.value = (mealRow.first["t"] as num?)?.toDouble() ?? 0;
    totalCost.value = await db.sumColumn("bazar", "amount", where: "date LIKE ?", whereArgs: [like]);
    totalDeposit.value = await db.sumColumn("deposits", "amount", where: "date LIKE ?", whereArgs: [like]);
    mealRate.value = totalMeals.value > 0 ? totalCost.value / totalMeals.value : 0;

    // Member-wise breakdown for the selected month
    final memberRows = await db.getAll("members", orderBy: "name ASC");
    final members = memberRows.map((e) => MemberModel.fromMap(e)).toList();
    final list = <MemberReportRow>[];
    for (final m in members) {
      if (m.id == null) continue;
      final mr = await db0.rawQuery(
        "SELECT IFNULL(SUM(breakfast+lunch+dinner),0) AS t FROM meals WHERE memberId = ? AND date LIKE ?",
        [m.id, like],
      );
      final meals = (mr.first["t"] as num?)?.toDouble() ?? 0;
      final deposits = await db.sumColumn("deposits", "amount", where: "memberId = ? AND date LIKE ?", whereArgs: [m.id, like]);
      final bazar = await db.sumColumn("bazar", "amount", where: "memberId = ? AND date LIKE ?", whereArgs: [m.id, like]);
      list.add(MemberReportRow(
        name: m.name,
        meals: meals,
        paid: deposits + bazar,
        cost: meals * mealRate.value,
      ));
    }
    rows.value = list;
  }
}
