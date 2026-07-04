import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mess_management/commonWidget/appbarWidget.dart';
import 'package:mess_management/commonWidget/buttonWidget.dart';
import 'package:mess_management/commonWidget/color.dart';
import 'package:mess_management/commonWidget/textWidget.dart';
import 'package:mess_management/pages/meals/controller/mealController.dart';

class AddEditMealPage extends StatelessWidget {
  AddEditMealPage({super.key});

  final controller = Get.find<MealController>();
  final colorClass = ColorCommonWidget();
  final textWidget = TextCommonWidget();

  @override
  Widget build(BuildContext context) {
    final isEditing = controller.editingId != null;
    return Scaffold(
      appBar: messAppBar(isEditing ? "Edit Meal" : "add_meal".tr, showBack: true),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            textWidget.myworkSans14("Member", colorClass.primaryTextColor, FontWeight.w600),
            SizedBox(height: 6.h),
            Obx(
              () {
                final ids = controller.members.map((m) => m.id).toList();
                final safeValue =
                    ids.contains(controller.selectedMemberId.value) ? controller.selectedMemberId.value : null;
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: colorClass.dividerColorTheme),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<int>(
                      isExpanded: true,
                      value: safeValue,
                      hint: const Text("Select member"),
                      items: controller.members
                          .map((m) => DropdownMenuItem(value: m.id, child: Text(m.name)))
                          .toList(),
                      onChanged: (v) => controller.selectedMemberId.value = v,
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 16.h),
            textWidget.myworkSans14("Date", colorClass.primaryTextColor, FontWeight.w600),
            SizedBox(height: 6.h),
            Obx(
              () => GestureDetector(
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: controller.selectedDate.value,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2100),
                  );
                  if (picked != null) controller.selectedDate.value = picked;
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: colorClass.dividerColorTheme),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.calendar_today_outlined, size: 18.sp, color: colorClass.colorPrimary),
                      SizedBox(width: 10.w),
                      textWidget.myworkSans14(
                        controller.fmt(controller.selectedDate.value),
                        colorClass.primaryTextColor,
                        FontWeight.w500,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 18.h),
            _counter("Breakfast", controller.breakfastController, Icons.free_breakfast_outlined),
            _counter("Lunch", controller.lunchController, Icons.lunch_dining_outlined),
            _counter("Dinner", controller.dinnerController, Icons.dinner_dining_outlined),
            SizedBox(height: 26.h),
            GestureDetector(
              onTap: controller.saveMeal,
              child: CommonButtonWidget(nameButton: isEditing ? "Update Meal" : "Save Meal"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _counter(String label, TextEditingController c, IconData icon) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: colorClass.surfaceColor,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [BoxShadow(color: colorClass.cardShadowColor, blurRadius: 5, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Icon(icon, color: colorClass.colorPrimary, size: 22.sp),
          SizedBox(width: 12.w),
          Expanded(child: textWidget.myworkSans14(label, colorClass.primaryTextColor, FontWeight.w600)),
          _stepBtn(Icons.remove, () {
            final v = (double.tryParse(c.text) ?? 0) - 0.5;
            c.text = (v < 0 ? 0 : v).toString();
          }),
          SizedBox(
            width: 56.w,
            child: TextField(
              controller: c,
              textAlign: TextAlign.center,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(border: InputBorder.none),
            ),
          ),
          _stepBtn(Icons.add, () {
            final v = (double.tryParse(c.text) ?? 0) + 0.5;
            c.text = v.toString();
          }),
        ],
      ),
    );
  }

  Widget _stepBtn(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: colorClass.colorPrimary.withOpacity(0.12),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 18.sp, color: colorClass.colorPrimary),
      ),
    );
  }
}
