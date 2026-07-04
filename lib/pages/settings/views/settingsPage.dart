import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mess_management/commonController/manuController.dart';
import 'package:mess_management/commonController/messDBHelper.dart';
import 'package:mess_management/commonWidget/alertBox/message_box.dart';
import 'package:mess_management/commonWidget/appbarWidget.dart';
import 'package:mess_management/commonWidget/color.dart';
import 'package:mess_management/commonWidget/textWidget.dart';
import 'package:mess_management/pages/deshboard/controller/deshboardController.dart';
import 'package:mess_management/service/messApp.dart';

class SettingsPage extends StatelessWidget {
  SettingsPage({super.key});

  final menuController = Get.put(DashboardManuController());
  final colorClass = ColorCommonWidget();
  final textWidget = TextCommonWidget();
  final boxStorage = GetStorage();

  @override
  Widget build(BuildContext context) {
    final name = boxStorage.read(MessAppConfig.keyUserName) ?? "Manager";
    final email = boxStorage.read(MessAppConfig.keyUserEmail) ?? "";
    final role = boxStorage.read(MessAppConfig.keyUserRole) ?? MessAppConfig.roleAdmin;

    return Scaffold(
      appBar: messAppBar("settings".tr, showBack: true),
      body: ListView(
        padding: EdgeInsets.all(16.w),
        children: [
          // Profile card
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: colorClass.surfaceColor,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [BoxShadow(color: colorClass.cardShadowColor, blurRadius: 6, offset: const Offset(0, 2))],
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 26.r,
                  backgroundColor: colorClass.colorPrimary,
                  child: Icon(Icons.person, color: Colors.white, size: 28.sp),
                ),
                SizedBox(width: 14.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      textWidget.myPoppins16(name, colorClass.primaryTextColor, FontWeight.w700),
                      textWidget.myworkSans12(email, colorClass.secondaryTextColor, FontWeight.w400),
                      textWidget.myworkSans12("Role: ${role.toUpperCase()}", colorClass.colorPrimary, FontWeight.w600),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 18.h),

          _sectionTitle("language".tr),
          Obx(
            () => Row(
              children: [
                _langChip("English", "en"),
                SizedBox(width: 10.w),
                _langChip("বাংলা", "bn"),
              ],
            ),
          ),
          SizedBox(height: 18.h),

          _sectionTitle("currency".tr),
          Obx(
            () => Wrap(
              spacing: 10.w,
              children: [
                _currencyChip("৳ BDT", "৳"),
                _currencyChip("\$ USD", "\$"),
                _currencyChip("₹ INR", "₹"),
              ],
            ),
          ),
          SizedBox(height: 10.h),

          _sectionTitle("Appearance"),
          Obx(
            () => _switchTile(
              "dark_mode".tr,
              Icons.dark_mode_outlined,
              menuController.isDarkMode.value,
              (v) => menuController.toggleTheme(v),
            ),
          ),
          SizedBox(height: 10.h),

          _sectionTitle("Data"),
          _actionTile("reset_month".tr, Icons.restart_alt, colorClass.colorRedN, () {
            confirmMessageWidget(
              "Reset Month Data",
              "This deletes ALL meals, bazar and deposits. Members are kept. Continue?",
              () async {
                Get.back();
                await MessDBHelper().resetMonthData();
                if (Get.isRegistered<DeshboardController>()) {
                  Get.find<DeshboardController>().loadAll();
                }
                messSnackbar("Done", "Month data has been reset");
              },
              () => Get.back(),
            );
          }),
          SizedBox(height: 24.h),
          Center(
            child: textWidget.myworkSans12(
              "${MessAppConfig.appName} v${MessAppConfig.appVersion}",
              colorClass.secondaryTextColor,
              FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) => Padding(
        padding: EdgeInsets.only(bottom: 8.h),
        child: textWidget.myPoppins14(title, colorClass.primaryTextColor, FontWeight.w700),
      );

  Widget _langChip(String label, String code) {
    final selected = menuController.languageCode.value == code;
    return Expanded(
      child: GestureDetector(
        onTap: () => menuController.changeLanguage(code),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          decoration: BoxDecoration(
            color: selected ? colorClass.colorPrimary : colorClass.surfaceColor,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: colorClass.colorPrimary),
          ),
          child: Center(
            child: textWidget.myworkSans14(
              label,
              selected ? Colors.white : colorClass.colorPrimary,
              FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _currencyChip(String label, String symbol) {
    final selected = menuController.currency.value == symbol;
    return GestureDetector(
      onTap: () => menuController.changeCurrency(symbol),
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

  Widget _switchTile(String title, IconData icon, bool value, ValueChanged<bool> onChanged) {
    return Container(
      decoration: BoxDecoration(
        color: colorClass.surfaceColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: SwitchListTile(
        activeColor: colorClass.colorPrimary,
        secondary: Icon(icon, color: colorClass.colorPrimary),
        title: textWidget.myworkSans14(title, colorClass.primaryTextColor, FontWeight.w500),
        value: value,
        onChanged: onChanged,
      ),
    );
  }

  Widget _actionTile(String title, IconData icon, Color color, VoidCallback onTap) {
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      decoration: BoxDecoration(
        color: colorClass.surfaceColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: textWidget.myworkSans14(title, color, FontWeight.w600),
        onTap: onTap,
      ),
    );
  }
}
