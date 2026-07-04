import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mess_management/commonWidget/color.dart';

/// App-wide settings: dark mode, language (English/Bangla) and currency.
class DashboardManuController extends GetxController {
  final boxStorage = GetStorage();

  RxBool isDarkMode = false.obs;
  RxString languageCode = 'en'.obs; // 'en' | 'bn'
  RxString currency = '৳'.obs; // BDT

  @override
  void onInit() {
    super.onInit();
    isDarkMode.value = boxStorage.read('darkMode') ?? false;
    languageCode.value = boxStorage.read('languageCode') ?? 'en';
    currency.value = boxStorage.read('currency') ?? '৳';
    ColorCommonWidget.isDark = isDarkMode.value;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
    });
  }

  void toggleTheme(bool value) {
    isDarkMode.value = value;
    boxStorage.write('darkMode', value);
    ColorCommonWidget.isDark = value; // update semantic colours immediately
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
    _rebuildEverything();
  }

  void changeLanguage(String code) {
    languageCode.value = code;
    boxStorage.write('languageCode', code);
    Get.updateLocale(Locale(code));
    _rebuildEverything();
  }

  void changeCurrency(String symbol) {
    currency.value = symbol;
    boxStorage.write('currency', symbol);
    _rebuildEverything();
  }

  /// Marks EVERY element in the tree dirty so the whole app rebuilds and
  /// re-reads the current theme. Unlike `Get.forceAppUpdate()` (which relies
  /// on `performReassemble` and is a no-op in release builds), walking the
  /// element tree with `markNeedsBuild()` works in release too — this is what
  /// makes cached widgets (e.g. the IndexedStack home tabs) update their
  /// card/text/icon colours when the theme changes.
  void _rebuildEverything() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      void rebuild(Element el) {
        el.markNeedsBuild();
        el.visitChildren(rebuild);
      }

      WidgetsBinding.instance.rootElement?.visitChildren(rebuild);
    });
  }
}
