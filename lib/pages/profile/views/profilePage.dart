import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mess_management/commonWidget/appbarWidget.dart';
import 'package:mess_management/commonWidget/buttonWidget.dart';
import 'package:mess_management/commonWidget/color.dart';
import 'package:mess_management/commonWidget/textFromField_Widget.dart';
import 'package:mess_management/commonWidget/textWidget.dart';
import 'package:mess_management/pages/profile/controller/profileController.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});

  final controller = Get.put(ProfileController());
  final colorClass = ColorCommonWidget();
  final textWidget = TextCommonWidget();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: messAppBar("Profile", showBack: true),
      body: Obx(
        () => controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: GestureDetector(
                        onTap: controller.pickPhoto,
                        child: Stack(
                          children: [
                            CircleAvatar(
                              radius: 52.r,
                              backgroundColor: colorClass.colorPrimary.withOpacity(0.15),
                              backgroundImage: controller.photoPath.value.isNotEmpty
                                  ? FileImage(File(controller.photoPath.value))
                                  : null,
                              child: controller.photoPath.value.isEmpty
                                  ? Icon(Icons.person, size: 52.sp, color: colorClass.colorPrimary)
                                  : null,
                            ),
                            Positioned(
                              right: 0,
                              bottom: 0,
                              child: Container(
                                padding: EdgeInsets.all(6.w),
                                decoration: BoxDecoration(color: colorClass.colorPrimary, shape: BoxShape.circle),
                                child: Icon(Icons.camera_alt, size: 16.sp, color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Center(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          color: colorClass.colorPrimary.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: textWidget.myworkSans12(
                          "ID: ${controller.userId.value.isEmpty ? '—' : controller.userId.value}   •   ${controller.role.value.toUpperCase()}",
                          colorClass.colorPrimary,
                          FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(height: 18.h),
                    TextFromFieldReusable(
                      controller: controller.nameController,
                      lebelText: "Full Name",
                      prefixIcon: const Icon(Icons.person_outline),
                    ),
                    TextFromFieldReusable(
                      controller: controller.mobileController,
                      lebelText: "Mobile Number",
                      keybordType: TextInputType.phone,
                      prefixIcon: const Icon(Icons.phone_outlined),
                    ),
                    TextFromFieldReusable(
                      controller: controller.emailController,
                      lebelText: "Email",
                      keybordType: TextInputType.emailAddress,
                      prefixIcon: const Icon(Icons.email_outlined),
                    ),
                    SizedBox(height: 24.h),
                    Obx(() => controller.isSaving.value
                        ? CommonButtonWidgetProgress()
                        : GestureDetector(
                            onTap: controller.save,
                            child: CommonButtonWidget(nameButton: "Update Profile"),
                          )),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
      ),
    );
  }
}
