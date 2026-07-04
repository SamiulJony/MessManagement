import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mess_management/commonWidget/appbarWidget.dart';
import 'package:mess_management/commonWidget/buttonWidget.dart';
import 'package:mess_management/commonWidget/color.dart';
import 'package:mess_management/commonWidget/textFromField_Widget.dart';
import 'package:mess_management/commonWidget/textWidget.dart';
import 'package:mess_management/pages/bazar/controller/bazarController.dart';

class AddEditBazarPage extends StatelessWidget {
  AddEditBazarPage({super.key});

  final controller = Get.find<BazarController>();
  final colorClass = ColorCommonWidget();
  final textWidget = TextCommonWidget();

  @override
  Widget build(BuildContext context) {
    final isEditing = controller.editingId != null;
    return Scaffold(
      appBar: messAppBar(isEditing ? "Edit Bazar" : "add_bazar".tr, showBack: true),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            textWidget.myworkSans14("Who Bought", colorClass.primaryTextColor, FontWeight.w600),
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
            SizedBox(height: 6.h),
            TextFromFieldReusable(
              controller: controller.amountController,
              lebelText: "Amount",
              keybordType: const TextInputType.numberWithOptions(decimal: true),
              prefixIcon: const Icon(Icons.attach_money),
            ),
            SizedBox(height: 6.h),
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
            SizedBox(height: 6.h),
            TextFromFieldReusable(
              controller: controller.noteController,
              lebelText: "Note (optional)",
              maxLine: 2,
              prefixIcon: const Icon(Icons.note_outlined),
            ),
            SizedBox(height: 26.h),
            GestureDetector(
              onTap: controller.saveBazar,
              child: CommonButtonWidget(nameButton: isEditing ? "Update Bazar" : "Save Bazar"),
            ),
          ],
        ),
      ),
    );
  }
}
