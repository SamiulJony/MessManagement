import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mess_management/commonWidget/appbarWidget.dart';
import 'package:mess_management/commonWidget/buttonWidget.dart';
import 'package:mess_management/commonWidget/color.dart';
import 'package:mess_management/commonWidget/textFromField_Widget.dart';
import 'package:mess_management/commonWidget/textWidget.dart';
import 'package:mess_management/pages/authenticator/signUp/controller/signUpController.dart';

class SignUpPage extends StatelessWidget {
  SignUpPage({super.key});

  final controller = Get.put(SignUpController());
  final colorClass = ColorCommonWidget();
  final textWidget = TextCommonWidget();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: messAppBar("Sign Up", showBack: true),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Profile image picker
            Center(
              child: GestureDetector(
                onTap: controller.pickPhoto,
                child: Obx(
                  () => Stack(
                    children: [
                      CircleAvatar(
                        radius: 50.r,
                        backgroundColor: colorClass.colorPrimary.withOpacity(0.15),
                        backgroundImage: controller.photoPath.value.isNotEmpty
                            ? FileImage(File(controller.photoPath.value))
                            : null,
                        child: controller.photoPath.value.isEmpty
                            ? Icon(Icons.person, size: 50.sp, color: colorClass.colorPrimary)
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
            ),
            SizedBox(height: 6.h),
            Center(child: textWidget.myworkSans12("Tap to add profile photo", colorClass.secondaryTextColor, FontWeight.w400)),
            SizedBox(height: 14.h),

            TextFromFieldReusable(
              controller: controller.nameController,
              lebelText: "Full Name *",
              prefixIcon: const Icon(Icons.person_outline),
            ),
            TextFromFieldReusable(
              controller: controller.userIdController,
              lebelText: "User ID * (used to log in)",
              hintText: "e.g. babul01",
              prefixIcon: const Icon(Icons.badge_outlined),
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
            TextFromFieldReusablePassword(
              controller: controller.passwordController,
              lebelText: "Password * (min 6 chars)",
              prefixIcon: const Icon(Icons.lock_outline),
            ),
            SizedBox(height: 24.h),
            Obx(() => controller.isLoading.value
                ? CommonButtonWidgetProgress()
                : GestureDetector(
                    onTap: controller.signUp,
                    child: CommonButtonWidget(nameButton: "Create Account"),
                  )),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}
