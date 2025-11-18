import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/getxControllers/language_controller.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  final AuthContollers authContollers = Get.find();
  final LanguageController languageController = Get.find();
  String selectedLang = "";

  Widget buildLangTile(String lang, String flag, String langCode, String countryCode) {
    return GestureDetector(
      onTap: () async {
        await authContollers.changeLanguageController(language: langCode).then((value) {
          if (value == true) {
            languageController.changeLanguage(langCode, countryCode);
            languageController.isEnglish.value = langCode == "en";
            setState(() => selectedLang = lang);

            Navigator.pop(context);
          }
        });
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: selectedLang == lang ? AppColors.primaryColor : Colors.grey.shade300),
        ),
        child: Row(
          children: [
            Text(flag, style: const TextStyle(fontSize: 20)),
            const SizedBox(width: 12),
            Expanded(child: Text(lang, style: AppTextStyles.boldTextStyle().copyWith(fontSize: 16))),
            Icon(selectedLang == lang ? Icons.radio_button_checked : Icons.radio_button_off, color: selectedLang == lang ? AppColors.primaryColor : Colors.grey),
          ],
        ),
      ),
    );
  }

  @override
  void initState() {
    selectedLang = languageController.isEnglish.value ? "English" : "नेपाली";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          height: size.height,
          width: size.width,
          color: AppColors.blueColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 25),
                child: Row(
                  children: [
                    Expanded(child: ArrowBackButton(backgroundColor: Colors.white)),
                    Expanded(
                      child: Center(
                        child: Text(
                          "language".tr, // ✅ translated
                          style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ),
                    Expanded(child: SizedBox()),
                  ],
                ),
              ),

              /// Body
              Expanded(
                child: Container(
                  width: size.width,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "choose_language".tr, // ✅ translated
                        style: AppTextStyles.boldTextStyle().copyWith(fontSize: 18),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "select_language_description".tr, // ✅ translated
                        textAlign: TextAlign.center,
                        style: AppTextStyles.simpleTextStyle().copyWith(fontSize: 14, color: Colors.black54),
                      ),
                      const SizedBox(height: 24),
                      buildLangTile("English", "🇺🇸", "en", "US"),
                      buildLangTile("नेपाली", "🇳🇵", "ne", "NP"),
                      const Spacer(),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
