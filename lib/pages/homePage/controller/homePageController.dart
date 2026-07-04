import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePageController extends GetxController {
  var selectedIndex = 0.obs;

  final List<MenuItem> menuItems = [
    MenuItem(title: 'Home', icon: Icons.home_rounded, appbarName: "Home"),
    MenuItem(title: 'Members', icon: Icons.groups_2_outlined, appbarName: "Members"),
    MenuItem(title: 'Meals', icon: Icons.restaurant_outlined, appbarName: "Meals"),
    MenuItem(title: 'Bazar', icon: Icons.shopping_cart_outlined, appbarName: "Bazar"),
    MenuItem(title: 'Deposit', icon: Icons.payments_outlined, appbarName: "Deposits"),
  ];

  void changePage(int index) => selectedIndex.value = index;
}

class MenuItem {
  final String title;
  final IconData icon;
  final String appbarName;
  MenuItem({required this.title, required this.icon, required this.appbarName});
}
