import 'dart:ui';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageController extends GetxController {
  var locale = const Locale('en', 'US');

  @override
  void onInit() {
    super.onInit();
    loadSavedLanguage();
  }

  Future<void> changeLanguage(String langCode, String countryCode) async {
    final prefs = await SharedPreferences.getInstance();
    locale = Locale(langCode, countryCode);
    await prefs.setString('langCode', langCode);
    await prefs.setString('countryCode', countryCode);
    Get.updateLocale(locale);
    update();
  }

  RxBool isEnglish = false.obs;

  Future<void> loadSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    String? langCode = prefs.getString('langCode');
    String? countryCode = prefs.getString('countryCode');
    if (langCode != null && countryCode != null) {
      isEnglish.value = countryCode == "NP" ? false : true;

      locale = Locale(langCode, countryCode);
      Get.updateLocale(locale);
      update();
    }
  }
}
