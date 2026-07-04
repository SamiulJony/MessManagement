import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mess_management/commonController/manuController.dart';
import 'package:mess_management/commonWidget/appbarWidget.dart';
import 'package:mess_management/commonWidget/color.dart';
import 'package:mess_management/commonWidget/dawer.dart';
import 'package:mess_management/commonWidget/noDataContainer.dart';
import 'package:mess_management/commonWidget/textWidget.dart';
import 'package:mess_management/pages/deshboard/controller/deshboardController.dart';
import 'package:mess_management/routingPage/routingPage.dart';

class DeshboardPage extends StatelessWidget {
  DeshboardPage({super.key});

  final controller = Get.put(DeshboardController());
  final themeController = Get.put(DashboardManuController());
  final colorClass = ColorCommonWidget();
  final textWidget = TextCommonWidget();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: messAppBar("dashboard".tr, showDrawer: true, actions: [
        Obx(() => IconButton(
              tooltip: "Toggle theme",
              onPressed: () => themeController.toggleTheme(!themeController.isDarkMode.value),
              icon: Icon(themeController.isDarkMode.value ? Icons.light_mode : Icons.dark_mode),
            )),
        IconButton(onPressed: controller.loadAll, icon: const Icon(Icons.refresh)),
      ]),
      drawer: NavDawerWidget(),
      body: RefreshIndicator(
        onRefresh: controller.loadAll,
        child: Obx(
        () => ListView(
          padding: EdgeInsets.all(16.w),
          children: [
            textWidget.myPoppins18(
              "Hi, ${controller.userName.value} 👋",
              colorClass.primaryTextColor,
              FontWeight.w700,
            ),
            textWidget.myworkSans12(
              "Here is your mess overview",
              colorClass.secondaryTextColor,
              FontWeight.w400,
            ),
            SizedBox(height: 16.h),

            // ---- Overview stat cards ----
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 12.h,
              childAspectRatio: 1.45,
              children: [
                StatCard(
                  title: "total_members".tr,
                  value: "${controller.totalMembers.value}",
                  icon: Icons.groups_2_outlined,
                  color: colorClass.colorBlue,
                ),
                StatCard(
                  title: "total_meals_today".tr,
                  value: controller.totalMealsToday.value.toStringAsFixed(1),
                  icon: Icons.restaurant_outlined,
                  color: colorClass.colorOrange,
                ),
                StatCard(
                  title: "current_balance".tr,
                  value: controller.money(controller.currentBalance.value),
                  icon: Icons.account_balance_wallet_outlined,
                  color: controller.currentBalance.value >= 0
                      ? colorClass.colorGreen
                      : colorClass.colorRedN,
                ),
                StatCard(
                  title: "meal_rate".tr,
                  value: controller.money(controller.mealRate.value),
                  icon: Icons.calculate_outlined,
                  color: colorClass.colorPrimary,
                ),
              ],
            ),
            SizedBox(height: 18.h),

            _summaryRow("Total Bazar (Cost)", controller.money(controller.totalBazar.value), colorClass.colorRedN),
            _summaryRow("Total Deposit (Paid)", controller.money(controller.totalDeposit.value), colorClass.colorGreen),
            _summaryRow("Total Meals (Month)", controller.totalMealsMonth.value.toStringAsFixed(1), colorClass.colorBlue),
            SizedBox(height: 18.h),

            textWidget.myPoppins16("Quick Actions", colorClass.primaryTextColor, FontWeight.w600),
            SizedBox(height: 10.h),
            Wrap(
              spacing: 10.w,
              runSpacing: 10.h,
              children: [
                _action("add_meal".tr, Icons.add_circle_outline, RoutingClass.getAddEditMealPageRouting()),
                _action("add_bazar".tr, Icons.shopping_cart_outlined, RoutingClass.getAddEditBazarPageRouting()),
                _action("add_deposit".tr, Icons.payments_outlined, RoutingClass.getAddEditDepositPageRouting()),
                _action("add_member".tr, Icons.person_add_alt, RoutingClass.getAddEditMemberPageRouting()),
                _action("reports".tr, Icons.bar_chart_outlined, RoutingClass.getReportPageRouting()),
              ],
            ),
            SizedBox(height: 30.h),
          ],
        ),
        ),
      ),
    );
  }

  Widget _summaryRow(String label, String value, Color valueColor) {
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: colorClass.surfaceColor,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [BoxShadow(color: colorClass.cardShadowColor, blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          textWidget.myworkSans14(label, colorClass.secondaryTextColor, FontWeight.w500),
          textWidget.myworkSans16(value, valueColor, FontWeight.w700),
        ],
      ),
    );
  }

  Widget _action(String label, IconData icon, String route) {
    return GestureDetector(
      onTap: () async {
        await Get.toNamed(route);
        controller.loadAll();
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: colorClass.colorPrimary.withOpacity(0.12),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: colorClass.colorPrimary.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18.sp, color: colorClass.colorPrimary),
            SizedBox(width: 6.w),
            textWidget.myworkSans12(label, colorClass.colorPrimary, FontWeight.w600),
          ],
        ),
      ),
    );
  }
}
