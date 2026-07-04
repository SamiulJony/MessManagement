import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mess_management/commonWidget/buttonWidget.dart';
import 'package:mess_management/commonWidget/color.dart';

/// Generic themed dialog used by the success/error/warning/info helpers below.
void _baseMessageWidget(
  String title,
  String message,
  String buttonText,
  VoidCallback onTap,
  Color accent,
  IconData icon,
) {
  final colorClass = ColorCommonWidget();
  Get.defaultDialog(
    radius: 8,
    barrierDismissible: true,
    title: title,
    titleStyle: TextStyle(fontSize: 20, color: accent, fontWeight: FontWeight.w600),
    content: Column(
      children: [
        Icon(icon, color: accent, size: 42),
        SizedBox(height: 12.h),
        Text(message, textAlign: TextAlign.center, style: const TextStyle(fontSize: 15)),
        SizedBox(height: 18.h),
        GestureDetector(
          onTap: onTap,
          child: CommonButtonWidget(
            nameButton: buttonText,
            colorButton: accent,
            fontButtonColor: colorClass.colorWhite,
            hightButton: 44,
          ),
        ),
      ],
    ),
  );
}

void successMessageWidget(String title, String message, String buttonText, VoidCallback onTap) =>
    _baseMessageWidget(title, message, buttonText, onTap, ColorCommonWidget().colorGreen, Icons.check_circle_outline);

void errorMessageWidget(String title, String message, String buttonText, VoidCallback onTap) =>
    _baseMessageWidget(title, message, buttonText, onTap, ColorCommonWidget().colorRedN, Icons.error_outline);

void warningMessageWidget(String title, String message, String buttonText, VoidCallback onTap) =>
    _baseMessageWidget(title, message, buttonText, onTap, ColorCommonWidget().colorOrange, Icons.warning_amber_rounded);

void infoMessageWidget(String title, String message, String buttonText, VoidCallback onTap) =>
    _baseMessageWidget(title, message, buttonText, onTap, ColorCommonWidget().colorBlue, Icons.info_outline);

/// Yes / No confirmation dialog (used for delete / reset actions).
void confirmMessageWidget(
  String title,
  String message,
  VoidCallback onYes,
  VoidCallback onNo,
) {
  final colorClass = ColorCommonWidget();
  Get.defaultDialog(
    radius: 8,
    title: title,
    titleStyle: TextStyle(fontSize: 19, color: colorClass.colorOrange, fontWeight: FontWeight.w600),
    content: Column(
      children: [
        Text(message, textAlign: TextAlign.center, style: const TextStyle(fontSize: 15)),
        SizedBox(height: 18.h),
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: onNo,
                child: CommonButtonWidget(
                  nameButton: "No",
                  colorButton: Colors.grey.shade400,
                  hightButton: 44,
                ),
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: GestureDetector(
                onTap: onYes,
                child: CommonButtonWidget(
                  nameButton: "Yes",
                  colorButton: colorClass.colorRedN,
                  hightButton: 44,
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

void messSnackbar(String title, String message, {bool isError = false}) {
  Get.snackbar(
    title,
    message,
    snackPosition: SnackPosition.BOTTOM,
    backgroundColor: isError ? Colors.red.shade400 : ColorCommonWidget().colorGreen,
    colorText: Colors.white,
    margin: const EdgeInsets.all(12),
    duration: const Duration(seconds: 2),
  );
}
