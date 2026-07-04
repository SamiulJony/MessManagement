import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mess_management/commonWidget/appbarWidget.dart';
import 'package:mess_management/commonWidget/color.dart';
import 'package:mess_management/commonWidget/dawer.dart';
import 'package:mess_management/commonWidget/noDataContainer.dart';
import 'package:mess_management/commonWidget/textWidget.dart';
import 'package:mess_management/pages/meals/controller/mealController.dart';
import 'package:mess_management/routingPage/routingPage.dart';

class MealListPage extends StatelessWidget {
  MealListPage({super.key});

  final controller = Get.put(MealController());
  final colorClass = ColorCommonWidget();
  final textWidget = TextCommonWidget();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: messAppBar("meals".tr, showDrawer: true),
      drawer: NavDawerWidget(),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: "fab_meals",
        backgroundColor: colorClass.colorPrimary,
        onPressed: () async {
          await controller.loadMembers();
          controller.prepareAdd();
          await Get.toNamed(RoutingClass.getAddEditMealPageRouting());
        },
        icon: const Icon(Icons.add, color: Colors.white),
        label: textWidget.myworkSans14("add_meal".tr, Colors.white, FontWeight.w600),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.meals.isEmpty) {
          return noDataContainer("No meal entries yet", icon: Icons.restaurant_outlined);
        }
        return ListView.separated(
          padding: EdgeInsets.all(12.w),
          itemCount: controller.meals.length,
          separatorBuilder: (_, __) => SizedBox(height: 8.h),
          itemBuilder: (context, i) {
            final m = controller.meals[i];
            return Container(
              decoration: BoxDecoration(
                color: colorClass.surfaceColor,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [BoxShadow(color: colorClass.cardShadowColor, blurRadius: 6, offset: const Offset(0, 2))],
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: colorClass.colorOrange.withOpacity(0.15),
                  child: Icon(Icons.restaurant, color: colorClass.colorOrange, size: 20.sp),
                ),
                title: textWidget.myworkSans16(controller.nameFor(m.memberId), colorClass.primaryTextColor, FontWeight.w600),
                subtitle: textWidget.myworkSans12(
                  "${m.date}  •  B:${m.breakfast.toStringAsFixed(0)}  L:${m.lunch.toStringAsFixed(0)}  D:${m.dinner.toStringAsFixed(0)}",
                  colorClass.secondaryTextColor,
                  FontWeight.w400,
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                      decoration: BoxDecoration(
                        color: colorClass.colorOrange.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: textWidget.myworkSans12(m.total.toStringAsFixed(1), colorClass.colorOrange, FontWeight.w700),
                    ),
                    PopupMenuButton<String>(
                      onSelected: (v) {
                        if (v == "edit") {
                          controller.prepareEdit(m);
                          Get.toNamed(RoutingClass.getAddEditMealPageRouting());
                        } else {
                          controller.deleteMeal(m);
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
        );
      }),
    );
  }
}
