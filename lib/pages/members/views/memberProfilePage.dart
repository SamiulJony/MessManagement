import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mess_management/commonWidget/appbarWidget.dart';
import 'package:mess_management/commonWidget/color.dart';
import 'package:mess_management/commonWidget/textWidget.dart';
import 'package:mess_management/pages/members/controller/memberController.dart';
import 'package:mess_management/pages/members/model/memberModel.dart';
import 'package:mess_management/pages/members/views/addEditMemberPage.dart';
import 'package:mess_management/service/messApp.dart';

class MemberProfilePage extends StatelessWidget {
  MemberProfilePage({super.key});

  final controller = Get.find<MemberController>();
  final colorClass = ColorCommonWidget();
  final textWidget = TextCommonWidget();

  @override
  Widget build(BuildContext context) {
    final MemberModel m = Get.arguments as MemberModel;
    return Scaffold(
      appBar: messAppBar(
        m.name,
        showBack: true,
        actions: MessAppConfig.isAdmin
            ? [
                IconButton(
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: () {
                    controller.prepareEdit(m);
                    Get.to(() => AddEditMemberPage())?.then((_) => Get.back());
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () {
                    controller.deleteMember(m);
                  },
                ),
              ]
            : null,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            CircleAvatar(
              radius: 42.r,
              backgroundColor: colorClass.colorPrimary.withOpacity(0.15),
              child: Text(
                m.name.isNotEmpty ? m.name[0].toUpperCase() : "?",
                style: TextStyle(fontSize: 34.sp, color: colorClass.colorPrimary, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 10.h),
            textWidget.myPoppins18(m.name, colorClass.primaryTextColor, FontWeight.w700),
            textWidget.myworkSans12(m.role.toUpperCase(), colorClass.colorPrimary, FontWeight.w600),
            SizedBox(height: 16.h),
            _infoTile(Icons.email_outlined, "Email", m.email.isEmpty ? "—" : m.email),
            _infoTile(Icons.phone_outlined, "Phone", m.phone.isEmpty ? "—" : m.phone),
            SizedBox(height: 16.h),
            FutureBuilder<Map<String, double>>(
              future: controller.memberSummary(m.id!),
              builder: (context, snap) {
                if (!snap.hasData) {
                  return const Padding(
                    padding: EdgeInsets.all(20),
                    child: CircularProgressIndicator(),
                  );
                }
                final s = snap.data!;
                final due = s["due"] ?? 0;
                return Column(
                  children: [
                    Row(
                      children: [
                        Expanded(child: _statBox("Total Meals", (s["meals"] ?? 0).toStringAsFixed(1), colorClass.colorBlue)),
                        SizedBox(width: 10.w),
                        Expanded(child: _statBox("Total Paid", MessAppConfig.money(s["paid"] ?? 0), colorClass.colorGreen)),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      children: [
                        Expanded(child: _statBox("Meal Cost", MessAppConfig.money(s["cost"] ?? 0), colorClass.colorOrange)),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: _statBox(
                            due > 0 ? "Due Amount" : "Returnable",
                            MessAppConfig.money(due.abs()),
                            due > 0 ? colorClass.colorRedN : colorClass.colorGreen,
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoTile(IconData icon, String label, String value) {
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: colorClass.surfaceColor,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [BoxShadow(color: colorClass.cardShadowColor, blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Icon(icon, color: colorClass.colorPrimary, size: 20.sp),
          SizedBox(width: 12.w),
          textWidget.myworkSans12(label, colorClass.secondaryTextColor, FontWeight.w500),
          const Spacer(),
          textWidget.myworkSans14(value, colorClass.primaryTextColor, FontWeight.w600),
        ],
      ),
    );
  }

  Widget _statBox(String label, String value, Color color) {
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          textWidget.myworkSans12(label, colorClass.secondaryTextColor, FontWeight.w500),
          SizedBox(height: 6.h),
          textWidget.myPoppins16(value, color, FontWeight.w700),
        ],
      ),
    );
  }
}
