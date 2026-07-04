import 'package:flutter/material.dart';
import 'package:mess_management/commonWidget/color.dart';
import 'package:mess_management/commonWidget/textWidget.dart';

myAppBarWidget(String tittle, dynamic onTap, Color backgroundColor) {
  final textWidget = TextCommonWidget();
  return AppBar(
    backgroundColor: backgroundColor,
    title: textWidget.myPoppins16(
      tittle.toString(),
      Colors.white,
      FontWeight.w500,
    ),
    leading: GestureDetector(
      onTap: onTap,
      child: const Padding(
        padding: EdgeInsets.all(8.0),
        child: Icon(Icons.arrow_back, color: Colors.white),
      ),
    ),
  );
}

AppBar messAppBar(
  String title, {
  List<Widget>? actions,
  bool showBack = false,
  bool showDrawer = false,
}) {
  final textWidget = TextCommonWidget();
  final colorClass = ColorCommonWidget();
  return AppBar(
    backgroundColor: colorClass.colorPrimary,
    automaticallyImplyLeading: showBack,
    leading: showDrawer
        ? Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu, color: Colors.white),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
          )
        : null,
    title: textWidget.myPoppins18(title, Colors.white, FontWeight.w600),
    actions: actions,
  );
}
