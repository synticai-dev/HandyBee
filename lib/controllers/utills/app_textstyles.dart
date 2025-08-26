import 'package:flutter/material.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';

class AppTextStyles {
  static TextStyle simpleTextStyle() {
    return const TextStyle(color: AppColors.blackColor, fontSize: 14, fontWeight: FontWeight.w400, fontFamily: "medium");
  }

  static TextStyle boldTextStyle() {
    return const TextStyle(fontFamily: "regular", color: AppColors.blackColor, fontSize: 18, fontWeight: FontWeight.bold);
  }
}
