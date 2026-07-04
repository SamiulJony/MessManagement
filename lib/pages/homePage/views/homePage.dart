import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mess_management/commonWidget/color.dart';
import 'package:mess_management/commonWidget/textWidget.dart';
import 'package:mess_management/pages/bazar/views/bazarListPage.dart';
import 'package:mess_management/pages/deposit/views/depositListPage.dart';
import 'package:mess_management/pages/deshboard/views/deshboardPage.dart';
import 'package:mess_management/pages/homePage/controller/homePageController.dart';
import 'package:mess_management/pages/meals/views/mealListPage.dart';
import 'package:mess_management/pages/members/views/memberListPage.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final controller = Get.put(HomePageController());
  final colorClass = ColorCommonWidget();
  final textWidget = TextCommonWidget();

  late final List<Widget> _pages = [
    DeshboardPage(),
    MemberListPage(),
    MealListPage(),
    BazarListPage(),
    DepositListPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => IndexedStack(
            index: controller.selectedIndex.value,
            children: _pages,
          )),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(vertical: 6.h),
        decoration: BoxDecoration(
          color: Theme.of(context).bottomNavigationBarTheme.backgroundColor,
          boxShadow: [
            BoxShadow(color: Colors.grey.withOpacity(0.4), blurRadius: 7, offset: const Offset(0, -2)),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(
            controller.menuItems.length,
            (index) => Obx(
              () => _buildMenuItem(
                context,
                item: controller.menuItems[index],
                isSelected: controller.selectedIndex.value == index,
                onTap: () => controller.changePage(index),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required MenuItem item,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final color = isSelected ? colorClass.colorPrimary : Theme.of(context).iconTheme.color;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(item.icon, color: color, size: isSelected ? 28.sp : 24.sp),
          SizedBox(height: 3.h),
          textWidget.myworkSans12(
            item.title,
            color!,
            isSelected ? FontWeight.w700 : FontWeight.w400,
          ),
        ],
      ),
    );
  }
}
