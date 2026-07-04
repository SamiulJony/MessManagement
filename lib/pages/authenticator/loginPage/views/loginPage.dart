import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mess_management/commonWidget/buttonWidget.dart';
import 'package:mess_management/commonWidget/color.dart';
import 'package:mess_management/commonWidget/textFromField_Widget.dart';
import 'package:mess_management/commonWidget/textWidget.dart';
import 'package:mess_management/pages/authenticator/loginPage/controller/loginController.dart';
import 'package:mess_management/pages/authenticator/signUp/views/signUpPage.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final controller = Get.put(LoginController());
  final colorClass = ColorCommonWidget();
  final textWidget = TextCommonWidget();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorClass.pageBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 50.h),
              Center(
                child: CircleAvatar(
                  radius: 45.r,
                  backgroundColor: colorClass.colorPrimary,
                  child: Icon(Icons.restaurant_menu, size: 48.sp, color: Colors.white),
                ),
              ),
              SizedBox(height: 16.h),
              Center(child: textWidget.myPoppins18("Mess Management", colorClass.primaryTextColor, FontWeight.w700)),
              Center(child: textWidget.myworkSans14("Sign in to continue", colorClass.secondaryTextColor, FontWeight.w400)),
              SizedBox(height: 30.h),

              // User ID / Password
              TextFromFieldReusable(
                controller: controller.userIdController,
                lebelText: "User ID",
                hintText: "e.g. babul01",
                keybordType: TextInputType.text,
                prefixIcon: const Icon(Icons.badge_outlined),
              ),
              TextFromFieldReusablePassword(
                controller: controller.passwordController,
                lebelText: "Password",
                hintText: "******",
                prefixIcon: const Icon(Icons.lock_outline),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: controller.forgetPassword,
                  child: textWidget.myworkSans12("Forgot password?", colorClass.colorPrimary, FontWeight.w500),
                ),
              ),
              SizedBox(height: 6.h),

              Obx(() => controller.isLoading.value
                  ? CommonButtonWidgetProgress()
                  : GestureDetector(
                      onTap: controller.loginWithUserId,
                      child: CommonButtonWidget(nameButton: "Login"),
                    )),
              SizedBox(height: 10.h),
              GestureDetector(
                onTap: () => Get.to(() => SignUpPage()),
                child: CommonButtonWidgetIcon(
                  nameButton: "Create new account (Sign Up)",
                  buttonIcon: Icons.person_add_alt,
                  iconColor: colorClass.colorPrimary,
                  fontButtonColor: colorClass.colorPrimary,
                ),
              ),

              SizedBox(height: 22.h),
              Row(children: [
                const Expanded(child: Divider()),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: textWidget.myworkSans12("OR", colorClass.secondaryTextColor, FontWeight.w500),
                ),
                const Expanded(child: Divider()),
              ]),
              SizedBox(height: 22.h),

              GestureDetector(
                onTap: controller.loginWithGoogle,
                child: CommonButtonWidgetIcon(
                  nameButton: "Continue with Google",
                  buttonIcon: Icons.g_mobiledata,
                  iconColor: Colors.red,
                  colorButton: colorClass.surfaceColor,
                  fontButtonColor: colorClass.primaryTextColor,
                ),
              ),
              SizedBox(height: 12.h),
              GestureDetector(
                onTap: controller.loginWithFacebook,
                child: CommonButtonWidgetIcon(
                  nameButton: "Continue with Facebook",
                  buttonIcon: Icons.facebook,
                  iconColor: const Color(0xFF1877F2),
                  colorButton: colorClass.surfaceColor,
                  fontButtonColor: colorClass.primaryTextColor,
                ),
              ),
              SizedBox(height: 30.h),
              Center(
                child: textWidget.myworkSans12(
                  "The first account becomes the manager (admin).",
                  colorClass.secondaryTextColor,
                  FontWeight.w400,
                ),
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }
}
