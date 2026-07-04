import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:mess_management/commonController/messDBHelper.dart';
import 'package:mess_management/service/messApp.dart';

/// Computes every headline figure on the dashboard and exposes the core
/// meal-rate calculation (Total Cost ÷ Total Meals) used across the app.
class DeshboardController extends GetxController {
  final db = MessDBHelper();
  final boxStorage = GetStorage();

  var isLoading = false.obs;

  var userName = "".obs;
  var totalMembers = 0.obs;
  var totalMealsToday = 0.0.obs;
  var totalMealsMonth = 0.0.obs;
  var totalBazar = 0.0.obs; // total cost
  var totalDeposit = 0.0.obs;
  var currentBalance = 0.0.obs; // deposit - bazar
  var mealRate = 0.0.obs; // cost per meal

  @override
  void onInit() {
    super.onInit();
    userName.value = boxStorage.read(MessAppConfig.keyUserName) ?? "Manager";
    loadAll();
  }

  String get today => DateFormat('yyyy-MM-dd').format(DateTime.now());

  Future<void> loadAll() async {
    try {
      isLoading(true);
      totalMembers.value = await db.count("members");
      totalMealsToday.value = await db.totalMeals(date: today);
      totalMealsMonth.value = await db.totalMeals();
      totalBazar.value = await db.sumColumn("bazar", "amount");
      totalDeposit.value = await db.sumColumn("deposits", "amount");
      currentBalance.value = totalDeposit.value - totalBazar.value;
      mealRate.value =
          totalMealsMonth.value > 0 ? totalBazar.value / totalMealsMonth.value : 0.0;
    } finally {
      isLoading(false);
    }
  }

  /// Helper used by the dashboard & report views to format money.
  String money(num value) => MessAppConfig.money(value);
}
