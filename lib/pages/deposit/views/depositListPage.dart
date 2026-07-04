import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mess_management/commonWidget/appbarWidget.dart';
import 'package:mess_management/commonWidget/color.dart';
import 'package:mess_management/commonWidget/dawer.dart';
import 'package:mess_management/commonWidget/noDataContainer.dart';
import 'package:mess_management/commonWidget/textWidget.dart';
import 'package:mess_management/pages/deposit/controller/depositController.dart';
import 'package:mess_management/routingPage/routingPage.dart';
import 'package:mess_management/service/messApp.dart';

class DepositListPage extends StatelessWidget {
  DepositListPage({super.key});

  final controller = Get.put(DepositController());
  final colorClass = ColorCommonWidget();
  final textWidget = TextCommonWidget();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: messAppBar("deposits".tr, showDrawer: true),
      drawer: NavDawerWidget(),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: "fab_deposit",
        backgroundColor: colorClass.colorPrimary,
        onPressed: () async {
          await controller.loadMembers();
          controller.prepareAdd();
          await Get.toNamed(RoutingClass.getAddEditDepositPageRouting());
        },
        icon: const Icon(Icons.add, color: Colors.white),
        label: textWidget.myworkSans14("add_deposit".tr, Colors.white, FontWeight.w600),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return Column(
          children: [
            Container(
              width: double.infinity,
              margin: EdgeInsets.all(12.w),
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: colorClass.colorGreen.withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: colorClass.colorGreen.withOpacity(0.3)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        textWidget.myworkSans12("Total Deposit (Paid)", colorClass.secondaryTextColor, FontWeight.w400),
                        SizedBox(height: 4.h),
                        textWidget.myPoppins18(MessAppConfig.money(controller.totalDeposit.value), colorClass.colorGreen, FontWeight.w700),
                      ],
                    ),
                  ),
                  Icon(Icons.savings_outlined, color: colorClass.colorGreen, size: 38.sp),
                ],
              ),
            ),
            Expanded(
              child: controller.deposits.isEmpty
                  ? noDataContainer("No deposits yet", icon: Icons.payments_outlined)
                  : ListView.separated(
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      itemCount: controller.deposits.length,
                      separatorBuilder: (_, __) => SizedBox(height: 8.h),
                      itemBuilder: (context, i) {
                        final d = controller.deposits[i];
                        return Container(
                          decoration: BoxDecoration(
                            color: colorClass.surfaceColor,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [BoxShadow(color: colorClass.cardShadowColor, blurRadius: 6, offset: const Offset(0, 2))],
                          ),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: colorClass.colorGreen.withOpacity(0.15),
                              child: Icon(Icons.payments_outlined, color: colorClass.colorGreen, size: 20.sp),
                            ),
                            title: textWidget.myworkSans16(controller.nameFor(d.memberId), colorClass.primaryTextColor, FontWeight.w600),
                            subtitle: textWidget.myworkSans12(
                              "${d.date}${d.note.isEmpty ? '' : '  •  ${d.note}'}",
                              colorClass.secondaryTextColor,
                              FontWeight.w400,
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                textWidget.myworkSans16(MessAppConfig.money(d.amount), colorClass.colorGreen, FontWeight.w700),
                                PopupMenuButton<String>(
                                  onSelected: (v) {
                                    if (v == "edit") {
                                      controller.prepareEdit(d);
                                      Get.toNamed(RoutingClass.getAddEditDepositPageRouting());
                                    } else {
                                      controller.deleteDeposit(d);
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
