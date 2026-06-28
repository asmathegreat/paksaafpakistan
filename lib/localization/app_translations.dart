import 'package:get/get.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': {
      'select_lang': 'Select Language',
      'choose_role': 'Choose Your Role',
      'household': 'Household',
      'recycler': 'Recycler',
      'admin': 'Admin',
    },
    'ur_PK': {
      'select_lang': 'زبان منتخب کریں',
      'choose_role': 'اپنا کردار منتخب کریں',
      'household': 'گھریلو',
      'recycler': 'ری سائیکلر',
      'admin': 'ایڈمن',
    },
  };
}