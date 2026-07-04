import 'dart:async';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mess_management/routingPage/routingPage.dart';
import 'package:mess_management/service/messApp.dart';

class SplashScreenController extends GetxController {
  final boxStorage = GetStorage();

  @override
  void onInit() {
    super.onInit();
    _navigate();
  }

  void _navigate() {
    Timer(const Duration(seconds: 2), () {
      final bool loggedIn = boxStorage.read(MessAppConfig.keyLoggedIn) ?? false;
      if (loggedIn) {
        Get.offNamed(RoutingClass.getHomePageRouting());
      } else {
        Get.offNamed(RoutingClass.getLoginPageRouting());
      }
    });
  }
}
