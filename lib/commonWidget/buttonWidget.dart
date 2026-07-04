// ignore_for_file: must_be_immutable
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mess_management/commonWidget/color.dart';

class CommonButtonWidget extends StatelessWidget {
  CommonButtonWidget({
    super.key,
    this.hightButton,
    required this.nameButton,
    this.iconColor,
    this.fontButtonColor,
    this.padding,
    this.fontSize,
    this.colorButton,
  });
  String nameButton;
  Color? colorButton;
  double? hightButton;
  double? fontSize;
  Color? iconColor;
  Color? fontButtonColor;
  double? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: hightButton ?? 50.h,
      padding: EdgeInsets.symmetric(
        horizontal: padding ?? 0.w,
        vertical: padding ?? 0.w,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: colorButton ?? ColorCommonWidget.colorPrimaryStatic,
        boxShadow: [
          BoxShadow(
            color: ColorCommonWidget().colorShadow,
            offset: const Offset(2, 2),
            blurRadius: 3,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            nameButton,
            style: GoogleFonts.roboto(
              fontWeight: FontWeight.w700,
              fontSize: fontSize ?? 18,
              color: fontButtonColor ?? Colors.white,
            ),
            overflow: TextOverflow.fade,
          ),
        ],
      ),
    );
  }
}

class CommonButtonWidgetProgress extends StatelessWidget {
  CommonButtonWidgetProgress({super.key, this.hightButton, this.colorButton});
  Color? colorButton;
  double? hightButton;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.6,
      child: Container(
        height: hightButton ?? 50.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: colorButton ?? ColorCommonWidget.colorPrimaryStatic,
        ),
        child: const Center(
          child: SizedBox(
            height: 24,
            width: 24,
            child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5),
          ),
        ),
      ),
    );
  }
}

class CommonButtonWidgetIcon extends StatelessWidget {
  CommonButtonWidgetIcon({
    super.key,
    this.hightButton,
    required this.nameButton,
    this.buttonIcon,
    this.iconColor,
    this.fontButtonColor,
    this.colorButton,
    this.borderColor,
  });
  String nameButton;
  Color? colorButton;
  Color? borderColor;
  double? hightButton;
  dynamic buttonIcon;
  Color? iconColor;
  Color? fontButtonColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: hightButton ?? 50.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: colorButton ?? Colors.white,
        border: Border.all(color: borderColor ?? Colors.black12),
        boxShadow: [
          BoxShadow(
            color: ColorCommonWidget().colorShadow,
            offset: const Offset(1, 1),
            blurRadius: 3,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(buttonIcon, color: iconColor),
          SizedBox(width: 8.w),
          Text(
            nameButton,
            style: GoogleFonts.roboto(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: fontButtonColor ?? Colors.black,
            ),
            overflow: TextOverflow.fade,
          ),
        ],
      ),
    );
  }
}
