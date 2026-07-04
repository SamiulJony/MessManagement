import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mess_management/commonWidget/appbarWidget.dart';
import 'package:mess_management/commonWidget/buttonWidget.dart';
import 'package:mess_management/commonWidget/color.dart';
import 'package:mess_management/commonWidget/textFromField_Widget.dart';
import 'package:mess_management/commonWidget/textWidget.dart';
import 'package:mess_management/pages/members/controller/memberController.dart';
import 'package:mess_management/service/messApp.dart';

class AddEditMemberPage extends StatelessWidget {
  AddEditMemberPage({super.key});

  final controller = Get.find<MemberController>();
  final colorClass = ColorCommonWidget();
  final textWidget = TextCommonWidget();

  @override
  Widget build(BuildContext context) {
    final isEditing = controller.editingId != null;
    return Scaffold(
      appBar: messAppBar(isEditing ? "edit_member".tr : "add_member".tr, showBack: true),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            textWidget.myworkSans12(
              "Manager creates a member and provides a Gmail login id & password.",
              colorClass.secondaryTextColor,
              FontWeight.w400,
            ),
            SizedBox(height: 8.h),
            TextFromFieldReusable(
              controller: controller.nameController,
              lebelText: "Full Name *",
              prefixIcon: const Icon(Icons.person_outline),
            ),
            TextFromFieldReusable(
              controller: controller.userIdController,
              lebelText: "User ID * (member logs in with this)",
              hintText: "e.g. rahim01",
              prefixIcon: const Icon(Icons.badge_outlined),
            ),
            TextFromFieldReusable(
              controller: controller.emailController,
              lebelText: "Email (Gmail)",
              keybordType: TextInputType.emailAddress,
              prefixIcon: const Icon(Icons.email_outlined),
            ),
            TextFromFieldReusable(
              controller: controller.phoneController,
              lebelText: "Phone",
              keybordType: TextInputType.phone,
              prefixIcon: const Icon(Icons.phone_outlined),
            ),
            TextFromFieldReusable(
              controller: controller.passwordController,
              lebelText: isEditing ? "Login Password" : "Login Password * (min 6 chars)",
              prefixIcon: const Icon(Icons.lock_outline),
            ),
            SizedBox(height: 12.h),
            textWidget.myworkSans14("Role", colorClass.primaryTextColor, FontWeight.w600),
            SizedBox(height: 6.h),
            Obx(
              () => Row(
                children: [
                  _roleChip("Member", MessAppConfig.roleMember),
                  SizedBox(width: 10.w),
                  _roleChip("Admin (Manager)", MessAppConfig.roleAdmin),
                ],
              ),
            ),
            SizedBox(height: 26.h),
            Obx(() => controller.isSaving.value
                ? CommonButtonWidgetProgress()
                : GestureDetector(
                    onTap: controller.saveMember,
                    child: CommonButtonWidget(nameButton: isEditing ? "Update Member" : "Save Member"),
                  )),
          ],
        ),
      ),
    );
  }

  Widget _roleChip(String label, String value) {
    final selected = controller.selectedRole.value == value;
    return GestureDetector(
      onTap: () => controller.selectedRole.value = value,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: selected ? colorClass.colorPrimary : colorClass.surfaceColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: colorClass.colorPrimary),
        ),
        child: textWidget.myworkSans12(
          label,
          selected ? Colors.white : colorClass.colorPrimary,
          FontWeight.w600,
        ),
      ),
    );
  }
}
