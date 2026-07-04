import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mess_management/commonWidget/appbarWidget.dart';
import 'package:mess_management/commonWidget/color.dart';
import 'package:mess_management/commonWidget/noDataContainer.dart';
import 'package:mess_management/commonWidget/textWidget.dart';
import 'package:mess_management/pages/reports/controller/reportController.dart';
import 'package:mess_management/service/messApp.dart';

class ReportPage extends StatelessWidget {
  ReportPage({super.key});

  final controller = Get.put(ReportController());
  final colorClass = ColorCommonWidget();
  final textWidget = TextCommonWidget();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: messAppBar("reports".tr, showBack: true),
      body: Column(
        children: [
          // Tabs
          Obx(
            () => Container(
              margin: EdgeInsets.all(12.w),
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: colorClass.surfaceAltColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  _tab("Daily", 0),
                  _tab("Monthly", 1),
                  _tab("Member-wise", 2),
                ],
              ),
            ),
          ),
          _periodPicker(context),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }
              return ListView(
                padding: EdgeInsets.all(12.w),
                children: [
                  _summaryGrid(),
                  if (controller.tabIndex.value == 2) ...[
                    SizedBox(height: 16.h),
                    textWidget.myPoppins16("Member-wise Breakdown", colorClass.primaryTextColor, FontWeight.w600),
                    SizedBox(height: 8.h),
                    _memberTable(),
                  ],
                ],
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _tab(String label, int index) {
    final selected = controller.tabIndex.value == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          controller.tabIndex.value = index;
          controller.generate();
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 9.h),
          decoration: BoxDecoration(
            color: selected ? colorClass.colorPrimary : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: textWidget.myworkSans12(
              label,
              selected ? Colors.white : colorClass.secondaryTextColor,
              FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _periodPicker(BuildContext context) {
    return Obx(() {
      final isDaily = controller.tabIndex.value == 0;
      final label = isDaily
          ? DateFormat('dd MMM yyyy').format(controller.selectedDate.value)
          : DateFormat('MMMM yyyy').format(controller.selectedMonth.value);
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        child: GestureDetector(
          onTap: () async {
            final base = isDaily ? controller.selectedDate.value : controller.selectedMonth.value;
            final picked = await showDatePicker(
              context: context,
              initialDate: base,
              firstDate: DateTime(2020),
              lastDate: DateTime(2100),
            );
            if (picked != null) {
              if (isDaily) {
                controller.selectedDate.value = picked;
              } else {
                controller.selectedMonth.value = picked;
              }
              controller.generate();
            }
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: colorClass.surfaceColor,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: colorClass.dividerColorTheme),
            ),
            child: Row(
              children: [
                Icon(Icons.event, size: 18.sp, color: colorClass.colorPrimary),
                SizedBox(width: 10.w),
                textWidget.myworkSans14(label, colorClass.primaryTextColor, FontWeight.w600),
                const Spacer(),
                Icon(Icons.edit_calendar_outlined, size: 18.sp, color: colorClass.secondaryTextColor),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _summaryGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12.w,
      mainAxisSpacing: 12.h,
      childAspectRatio: 1.5,
      children: [
        StatCard(title: "Total Meals", value: controller.totalMeals.value.toStringAsFixed(1), icon: Icons.restaurant_outlined, color: colorClass.colorOrange),
        StatCard(title: "Total Cost", value: MessAppConfig.money(controller.totalCost.value), icon: Icons.money_off, color: colorClass.colorRedN),
        StatCard(title: "Total Deposit", value: MessAppConfig.money(controller.totalDeposit.value), icon: Icons.savings_outlined, color: colorClass.colorGreen),
        StatCard(title: "Meal Rate", value: MessAppConfig.money(controller.mealRate.value), icon: Icons.calculate_outlined, color: colorClass.colorPrimary),
      ],
    );
  }

  Widget _memberTable() {
    if (controller.rows.isEmpty) {
      return noDataContainer("No data for this month", icon: Icons.table_chart_outlined);
    }
    return Container(
      decoration: BoxDecoration(
        color: colorClass.surfaceColor,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [BoxShadow(color: colorClass.cardShadowColor, blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: Column(
        children: [
          _rowCells(["Member", "Meals", "Paid", "Due"], header: true),
          const Divider(height: 1),
          ...controller.rows.map((r) => _rowCells([
                r.name,
                r.meals.toStringAsFixed(1),
                MessAppConfig.money(r.paid),
                MessAppConfig.money(r.due),
              ], dueColor: r.due > 0 ? colorClass.colorRedN : colorClass.colorGreen)),
        ],
      ),
    );
  }

  Widget _rowCells(List<String> cells, {bool header = false, Color? dueColor}) {
    final weights = [3, 2, 3, 3];
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      child: Row(
        children: List.generate(cells.length, (i) {
          final isDue = i == 3 && !header;
          return Expanded(
            flex: weights[i],
            child: textWidget.myworkSans12(
              cells[i],
              header
                  ? colorClass.secondaryTextColor
                  : (isDue ? (dueColor ?? colorClass.primaryTextColor) : colorClass.primaryTextColor),
              header ? FontWeight.w700 : (isDue ? FontWeight.w700 : FontWeight.w500),
            ),
          );
        }),
      ),
    );
  }
}
