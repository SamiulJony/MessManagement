import 'package:get/get.dart';
import 'package:mess_management/pages/splashScreen/view/splashScreen.dart';
import 'package:mess_management/pages/authenticator/loginPage/views/loginPage.dart';
import 'package:mess_management/pages/authenticator/signUp/views/signUpPage.dart';
import 'package:mess_management/pages/profile/views/profilePage.dart';
import 'package:mess_management/pages/homePage/views/homePage.dart';
import 'package:mess_management/pages/deshboard/views/deshboardPage.dart';
import 'package:mess_management/pages/members/views/memberListPage.dart';
import 'package:mess_management/pages/members/views/addEditMemberPage.dart';
import 'package:mess_management/pages/members/views/memberProfilePage.dart';
import 'package:mess_management/pages/meals/views/mealListPage.dart';
import 'package:mess_management/pages/meals/views/addEditMealPage.dart';
import 'package:mess_management/pages/bazar/views/bazarListPage.dart';
import 'package:mess_management/pages/bazar/views/addEditBazarPage.dart';
import 'package:mess_management/pages/deposit/views/depositListPage.dart';
import 'package:mess_management/pages/deposit/views/addEditDepositPage.dart';
import 'package:mess_management/pages/reports/views/reportPage.dart';
import 'package:mess_management/pages/settings/views/settingsPage.dart';

class RoutingClass {
  static String splashScreen = "/SplashScreen";
  static String loginPage = "/LoginPage";
  static String signUpPage = "/SignUpPage";
  static String profilePage = "/profilePage";
  static String homePage = "/homePage";
  static String deshboardPage = "/DeshboardPage";
  static String memberListPage = "/memberListPage";
  static String addEditMemberPage = "/addEditMemberPage";
  static String memberProfilePage = "/memberProfilePage";
  static String mealListPage = "/mealListPage";
  static String addEditMealPage = "/addEditMealPage";
  static String bazarListPage = "/bazarListPage";
  static String addEditBazarPage = "/addEditBazarPage";
  static String depositListPage = "/depositListPage";
  static String addEditDepositPage = "/addEditDepositPage";
  static String reportPage = "/reportPage";
  static String settingsPage = "/settingsPage";

  static String getSplashScreenRouting() => splashScreen;
  static String getLoginPageRouting() => loginPage;
  static String getSignUpPageRouting() => signUpPage;
  static String getProfilePageRouting() => profilePage;
  static String getHomePageRouting() => homePage;
  static String getDeshboardPageRouting() => deshboardPage;
  static String getMemberListPageRouting() => memberListPage;
  static String getAddEditMemberPageRouting() => addEditMemberPage;
  static String getMemberProfilePageRouting() => memberProfilePage;
  static String getMealListPageRouting() => mealListPage;
  static String getAddEditMealPageRouting() => addEditMealPage;
  static String getBazarListPageRouting() => bazarListPage;
  static String getAddEditBazarPageRouting() => addEditBazarPage;
  static String getDepositListPageRouting() => depositListPage;
  static String getAddEditDepositPageRouting() => addEditDepositPage;
  static String getReportPageRouting() => reportPage;
  static String getSettingsPageRouting() => settingsPage;

  static const _t = Transition.fade;
  static const _d = Duration(milliseconds: 400);

  static List<GetPage> routes = [
    GetPage(name: splashScreen, page: () => SplashScreen(), transition: _t, transitionDuration: _d),
    GetPage(name: loginPage, page: () => LoginPage(), transition: _t, transitionDuration: _d),
    GetPage(name: signUpPage, page: () => SignUpPage(), transition: _t, transitionDuration: _d),
    GetPage(name: profilePage, page: () => ProfilePage(), transition: _t, transitionDuration: _d),
    GetPage(name: homePage, page: () => HomePage(), transition: _t, transitionDuration: _d),
    GetPage(name: deshboardPage, page: () => DeshboardPage(), transition: _t, transitionDuration: _d),
    GetPage(name: memberListPage, page: () => MemberListPage(), transition: _t, transitionDuration: _d),
    GetPage(name: addEditMemberPage, page: () => AddEditMemberPage(), transition: _t, transitionDuration: _d),
    GetPage(name: memberProfilePage, page: () => MemberProfilePage(), transition: _t, transitionDuration: _d),
    GetPage(name: mealListPage, page: () => MealListPage(), transition: _t, transitionDuration: _d),
    GetPage(name: addEditMealPage, page: () => AddEditMealPage(), transition: _t, transitionDuration: _d),
    GetPage(name: bazarListPage, page: () => BazarListPage(), transition: _t, transitionDuration: _d),
    GetPage(name: addEditBazarPage, page: () => AddEditBazarPage(), transition: _t, transitionDuration: _d),
    GetPage(name: depositListPage, page: () => DepositListPage(), transition: _t, transitionDuration: _d),
    GetPage(name: addEditDepositPage, page: () => AddEditDepositPage(), transition: _t, transitionDuration: _d),
    GetPage(name: reportPage, page: () => ReportPage(), transition: _t, transitionDuration: _d),
    GetPage(name: settingsPage, page: () => SettingsPage(), transition: _t, transitionDuration: _d),
  ];
}
