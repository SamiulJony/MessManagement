import 'package:get/get.dart';

/// Minimal English / Bangla translation map used with GetX `.tr`.
class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en': {
          'dashboard': 'Dashboard',
          'members': 'Members',
          'meals': 'Meals',
          'bazar': 'Bazar',
          'deposits': 'Deposits',
          'reports': 'Reports',
          'settings': 'Settings',
          'total_members': 'Total Members',
          'total_meals_today': 'Meals Today',
          'current_balance': 'Current Balance',
          'meal_rate': 'Meal Rate',
          'add_member': 'Add Member',
          'edit_member': 'Edit Member',
          'add_meal': 'Add Meal',
          'add_bazar': 'Add Bazar',
          'add_deposit': 'Add Deposit',
          'logout': 'Logout',
          'language': 'Language',
          'currency': 'Currency',
          'dark_mode': 'Dark Mode',
          'reset_month': 'Reset Month Data',
        },
        'bn': {
          'dashboard': 'ড্যাশবোর্ড',
          'members': 'সদস্য',
          'meals': 'মিল',
          'bazar': 'বাজার',
          'deposits': 'জমা',
          'reports': 'রিপোর্ট',
          'settings': 'সেটিংস',
          'total_members': 'মোট সদস্য',
          'total_meals_today': 'আজকের মিল',
          'current_balance': 'বর্তমান ব্যালেন্স',
          'meal_rate': 'মিল রেট',
          'add_member': 'সদস্য যোগ করুন',
          'edit_member': 'সদস্য সম্পাদনা',
          'add_meal': 'মিল যোগ করুন',
          'add_bazar': 'বাজার যোগ করুন',
          'add_deposit': 'জমা যোগ করুন',
          'logout': 'লগআউট',
          'language': 'ভাষা',
          'currency': 'মুদ্রা',
          'dark_mode': 'ডার্ক মোড',
          'reset_month': 'মাসের ডেটা রিসেট',
        },
      };
}
