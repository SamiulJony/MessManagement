import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mess_management/commonWidget/color.dart';
import 'package:mess_management/commonWidget/textWidget.dart';
import 'package:mess_management/pages/splashScreen/controller/splashScreenController.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});

  final controller = Get.put(SplashScreenController());
  final colorClass = ColorCommonWidget();
  final textWidget = TextCommonWidget();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorClass.colorSplashScreen,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 55.r,
              backgroundColor: Colors.white,
              child: Icon(Icons.restaurant_menu, size: 60.sp, color: colorClass.colorPrimary),
            ),
            SizedBox(height: 20.h),
            textWidget.myPoppins18("Mess Management", Colors.white, FontWeight.w700),
            SizedBox(height: 6.h),
            textWidget.myworkSans14("Manage meals, bazar & members", Colors.white70, FontWeight.w400),
            SizedBox(height: 30.h),
            const SizedBox(
              height: 26,
              width: 26,
              child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5),
            ),
          ],
        ),
      ),
    );
  }
}
