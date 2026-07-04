import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mess_management/commonWidget/appbarWidget.dart';
import 'package:mess_management/commonWidget/color.dart';
import 'package:mess_management/commonWidget/dawer.dart';
import 'package:mess_management/commonWidget/noDataContainer.dart';
import 'package:mess_management/commonWidget/textWidget.dart';
import 'package:mess_management/pages/members/controller/memberController.dart';
import 'package:mess_management/routingPage/routingPage.dart';
import 'package:mess_management/service/messApp.dart';

class MemberListPage extends StatelessWidget {
  MemberListPage({super.key});

  final controller = Get.put(MemberController());
  final colorClass = ColorCommonWidget();
  final textWidget = TextCommonWidget();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: messAppBar("members".tr, showDrawer: true),
      drawer: NavDawerWidget(),
      floatingActionButton: MessAppConfig.isAdmin
          ? FloatingActionButton.extended(
              heroTag: "fab_members",
              backgroundColor: colorClass.colorPrimary,
              onPressed: () async {
                controller.prepareAdd();
                await Get.toNamed(RoutingClass.getAddEditMemberPageRouting());
              },
              icon: const Icon(Icons.add, color: Colors.white),
              label: textWidget.myworkSans14("add_member".tr, Colors.white, FontWeight.w600),
            )
          : null,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.members.isEmpty) {
          return noDataContainer("No members yet", icon: Icons.groups_2_outlined);
        }
        return ListView.separated(
          padding: EdgeInsets.all(12.w),
          itemCount: controller.members.length,
          separatorBuilder: (_, __) => SizedBox(height: 8.h),
          itemBuilder: (context, i) {
            final m = controller.members[i];
            return Container(
              decoration: BoxDecoration(
                color: colorClass.surfaceColor,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [BoxShadow(color: colorClass.cardShadowColor, blurRadius: 6, offset: const Offset(0, 2))],
              ),
              child: ListTile(
                onTap: () => Get.toNamed(
                  RoutingClass.getMemberProfilePageRouting(),
                  arguments: m,
                ),
                leading: CircleAvatar(
                  backgroundColor: colorClass.colorPrimary.withOpacity(0.15),
                  child: Text(
                    m.name.isNotEmpty ? m.name[0].toUpperCase() : "?",
                    style: TextStyle(color: colorClass.colorPrimary, fontWeight: FontWeight.bold),
                  ),
                ),
                title: textWidget.myworkSans16(m.name, colorClass.primaryTextColor, FontWeight.w600),
                subtitle: textWidget.myworkSans12(
                  m.email.isEmpty ? (m.phone.isEmpty ? "No contact" : m.phone) : m.email,
                  colorClass.secondaryTextColor,
                  FontWeight.w400,
                ),
                trailing: m.isAdmin
                    ? Container(
                        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                        decoration: BoxDecoration(
                          color: colorClass.colorPrimary.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: textWidget.myworkSans12("ADMIN", colorClass.colorPrimary, FontWeight.w700),
                      )
                    : const Icon(Icons.chevron_right),
              ),
            );
          },
        );
      }),
    );
  }
}
