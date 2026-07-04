import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mess_management/commonWidget/color.dart';
import 'package:mess_management/firebase_options.dart';
import 'package:mess_management/routingPage/routingPage.dart';
import 'package:mess_management/service/appTranslations.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();

  // Seed the semantic colour brightness before the first frame is built.
  ColorCommonWidget.isDark = GetStorage().read('darkMode') ?? false;

  // Guarded so the app still launches if Firebase is not yet configured
  // (placeholder keys). Replace firebase_options.dart for real auth.
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    // ignore: avoid_print
    print("Firebase not configured yet: $e");
  }

  runApp(const MyMessApp());
}

ThemeMode _initialThemeMode() {
  final bool isDark = GetStorage().read('darkMode') ?? false;
  return isDark ? ThemeMode.dark : ThemeMode.light;
}

Locale _initialLocale() {
  final String code = GetStorage().read('languageCode') ?? 'en';
  return Locale(code);
}

class MyMessApp extends StatelessWidget {
  const MyMessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      minTextAdapt: true,
      splitScreenMode: true,
      designSize: const Size(360, 800),
      builder: (context, child) {
        return GetMaterialApp(
          title: "Mess Management",
          theme: ColorCommonWidget.lightTheme,
          darkTheme: ColorCommonWidget.darkTheme,
          themeMode: _initialThemeMode(),
          locale: _initialLocale(),
          fallbackLocale: const Locale('en'),
          translations: AppTranslations(),
          debugShowCheckedModeBanner: false,
          initialRoute: RoutingClass.getSplashScreenRouting(),
          getPages: RoutingClass.routes,
        );
      },
    );
  }
}
