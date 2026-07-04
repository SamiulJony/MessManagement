// ignore_for_file: avoid_print
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mess_management/commonController/manuController.dart';
import 'package:mess_management/commonWidget/alertBox/message_box.dart';
import 'package:mess_management/commonWidget/color.dart';
import 'package:mess_management/commonWidget/textWidget.dart';
import 'package:mess_management/routingPage/routingPage.dart';
import 'package:mess_management/service/authService.dart';
import 'package:mess_management/service/messApp.dart';

class NavDawerWidget extends StatelessWidget {
  NavDawerWidget({super.key});

  final textWidget = TextCommonWidget();
  final colorClass = ColorCommonWidget();
  final boxStorage = GetStorage();
  final menuController = Get.put(DashboardManuController());

  @override
  Widget build(BuildContext context) {
    final width = Get.width;
    final textColor = Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black;
    final name = boxStorage.read(MessAppConfig.keyUserName) ?? "Manager";
    final email = boxStorage.read(MessAppConfig.keyUserEmail) ?? "";
    final role = boxStorage.read(MessAppConfig.keyUserRole) ?? MessAppConfig.roleAdmin;
    final photo = boxStorage.read(MessAppConfig.keyUserPhoto) ?? "";

    return Drawer(
      width: width / 1.25,
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(name, email, role, photo),
              _sectionHeader("MENU", textColor),
              _item(context, "Profile", Icons.person_outline, () {
                Get.back();
                Get.toNamed(RoutingClass.getProfilePageRouting());
              }),
              _item(context, "dashboard".tr, Icons.dashboard_outlined, () {
                Get.back();
                Get.toNamed(RoutingClass.getDeshboardPageRouting());
              }),
              _item(context, "members".tr, Icons.groups_2_outlined, () {
                Get.back();
                Get.toNamed(RoutingClass.getMemberListPageRouting());
              }),
              _item(context, "meals".tr, Icons.restaurant_outlined, () {
                Get.back();
                Get.toNamed(RoutingClass.getMealListPageRouting());
              }),
              _item(context, "bazar".tr, Icons.shopping_cart_outlined, () {
                Get.back();
                Get.toNamed(RoutingClass.getBazarListPageRouting());
              }),
              _item(context, "deposits".tr, Icons.payments_outlined, () {
                Get.back();
                Get.toNamed(RoutingClass.getDepositListPageRouting());
              }),
              _sectionHeader("REPORTS & SETTINGS", textColor),
              _item(context, "reports".tr, Icons.bar_chart_outlined, () {
                Get.back();
                Get.toNamed(RoutingClass.getReportPageRouting());
              }),
              _item(context, "settings".tr, Icons.settings_outlined, () {
                Get.back();
                Get.toNamed(RoutingClass.getSettingsPageRouting());
              }),
              _sectionHeader("APPEARANCE", textColor),
              _darkThemeSwitch(textColor),
              const Divider(),
              _item(context, "logout".tr, Icons.logout, () => _logout()),
              SizedBox(height: 16.h),
              Center(
                child: textWidget.myworkSans12(
                  "App Version ${MessAppConfig.appVersion}",
                  colorClass.secondaryTextColor,
                  FontWeight.w400,
                ),
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header(String name, String email, String role, String photo) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      color: colorClass.colorPrimary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 28.r,
            backgroundColor: Colors.white,
            backgroundImage: (photo.isNotEmpty && File(photo).existsSync())
                ? FileImage(File(photo))
                : null,
            child: (photo.isNotEmpty && File(photo).existsSync())
                ? null
                : Icon(Icons.person, color: colorClass.colorPrimary, size: 30.sp),
          ),
          SizedBox(height: 10.h),
          textWidget.myPoppins16(name, Colors.white, FontWeight.w700),
          textWidget.myworkSans12(email, Colors.white70, FontWeight.w400),
          SizedBox(height: 4.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(20),
            ),
            child: textWidget.myworkSans12(role.toUpperCase(), Colors.white, FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title, Color textColor) {
    return Padding(
      padding: EdgeInsets.only(left: 16.w, top: 14.h, bottom: 4.h),
      child: textWidget.myworkSans12(title, textColor.withOpacity(0.6), FontWeight.w600),
    );
  }

  Widget _item(BuildContext context, String title, IconData icon, VoidCallback onTap) {
    final textColor = Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Row(
          children: [
            Icon(icon, size: 22.sp, color: Theme.of(context).iconTheme.color),
            SizedBox(width: 16.w),
            textWidget.myworkSans14(title, textColor, FontWeight.w500),
          ],
        ),
      ),
    );
  }

  Widget _darkThemeSwitch(Color textColor) {
    return Obx(
      () => SwitchListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
        activeColor: colorClass.colorPrimary,
        secondary: Icon(Icons.dark_mode_outlined, color: textColor),
        title: textWidget.myworkSans14("dark_mode".tr, textColor, FontWeight.w500),
        value: menuController.isDarkMode.value,
        onChanged: (v) => menuController.toggleTheme(v),
      ),
    );
  }

  void _logout() {
    confirmMessageWidget("Logout", "Are you sure you want to logout?", () async {
      Get.back();
      await AuthService.signOut();
      boxStorage.write(MessAppConfig.keyLoggedIn, false);
      Get.offAllNamed(RoutingClass.getLoginPageRouting());
    }, () => Get.back());
  }
}
