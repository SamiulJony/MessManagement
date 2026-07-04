import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mess_management/commonWidget/appbarWidget.dart';
import 'package:mess_management/commonWidget/color.dart';
import 'package:mess_management/commonWidget/dawer.dart';
import 'package:mess_management/commonWidget/noDataContainer.dart';
import 'package:mess_management/commonWidget/textWidget.dart';
import 'package:mess_management/pages/bazar/controller/bazarController.dart';
import 'package:mess_management/routingPage/routingPage.dart';
import 'package:mess_management/service/messApp.dart';

class BazarListPage extends StatelessWidget {
  BazarListPage({super.key});

  final controller = Get.put(BazarController());
  final colorClass = ColorCommonWidget();
  final textWidget = TextCommonWidget();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: messAppBar("bazar".tr, showDrawer: true),
      drawer: NavDawerWidget(),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: "fab_bazar",
        backgroundColor: colorClass.colorPrimary,
        onPressed: () async {
          await controller.loadMembers();
          controller.prepareAdd();
          await Get.toNamed(RoutingClass.getAddEditBazarPageRouting());
        },
        icon: const Icon(Icons.add, color: Colors.white),
        label: textWidget.myworkSans14("add_bazar".tr, Colors.white, FontWeight.w600),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return Column(
          children: [
            // Monthly expense summary banner
            Container(
              width: double.infinity,
              margin: EdgeInsets.all(12.w),
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [colorClass.colorPrimary, colorClass.colorPrimaryDeep]),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      textWidget.myworkSans12("This Month's Expense", Colors.white70, FontWeight.w400),
                      SizedBox(height: 4.h),
                      textWidget.myPoppins18(MessAppConfig.money(controller.monthlyTotal.value), Colors.white, FontWeight.w700),
                    ],
                  ),
                  Icon(Icons.shopping_cart, color: Colors.white.withOpacity(0.85), size: 38.sp),
                ],
              ),
            ),
            Expanded(
              child: controller.bazarList.isEmpty
                  ? noDataContainer("No bazar entries yet", icon: Icons.shopping_cart_outlined)
                  : ListView.separated(
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      itemCount: controller.bazarList.length,
                      separatorBuilder: (_, __) => SizedBox(height: 8.h),
                      itemBuilder: (context, i) {
                        final b = controller.bazarList[i];
                        return Container(
                          decoration: BoxDecoration(
                            color: colorClass.surfaceColor,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [BoxShadow(color: colorClass.cardShadowColor, blurRadius: 6, offset: const Offset(0, 2))],
                          ),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: colorClass.colorBlue.withOpacity(0.15),
                              child: Icon(Icons.shopping_bag_outlined, color: colorClass.colorBlue, size: 20.sp),
                            ),
                            title: textWidget.myworkSans16(controller.nameFor(b.memberId), colorClass.primaryTextColor, FontWeight.w600),
                            subtitle: textWidget.myworkSans12(
                              "${b.date}${b.note.isEmpty ? '' : '  •  ${b.note}'}",
                              colorClass.secondaryTextColor,
                              FontWeight.w400,
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                textWidget.myworkSans16(MessAppConfig.money(b.amount), colorClass.colorRedN, FontWeight.w700),
                                PopupMenuButton<String>(
                                  onSelected: (v) {
                                    if (v == "edit") {
                                      controller.prepareEdit(b);
                                      Get.toNamed(RoutingClass.getAddEditBazarPageRouting());
                                    } else {
                                      controller.deleteBazar(b);
                                    }
                                  },
                                  itemBuilder: (_) => const [
                                    PopupMenuItem(value: "edit", child: Text("Edit")),
                                    PopupMenuItem(value: "delete", child: Text("Delete")),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
            SizedBox(height: 8.h),
          ],
        );
      }),
    );
  }
}
