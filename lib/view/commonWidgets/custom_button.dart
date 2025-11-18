import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';

import 'package:handy_bee_app/controllers/utills/app_constant.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/controllers/utills/my_shared_preference.dart';
import 'package:handy_bee_app/controllers/utills/snackbar.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/screens/bottom_nav_screen.dart';
import 'package:handy_bee_app/view/screens/forgot_password_screen.dart';

// ignore: must_be_immutable
class CustomButton extends StatelessWidget {
  final String name;
  Color? color;
  TextStyle? textStyle;
  Function()? onTap;
  final double? width;
  final bool isEnabled;
  bool isLoading;
  Color? borderColor;
  bool isTitleCenter;
  Color? textColor;
  double? borderRadius;
  Color? indicatorColor;

  CustomButton({super.key, required this.name, this.indicatorColor = AppColors.whiteColor, this.textColor, this.borderRadius, this.isLoading = false, this.isTitleCenter = true, this.color = AppColors.primaryColor, this.textStyle, this.borderColor, this.onTap, this.width, this.isEnabled = false});

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: Container(
        height: mediaQuerySize.height * 0.07,
        width: width ?? mediaQuerySize.width,
        decoration: BoxDecoration(
          border: Border.all(color: borderColor ?? Colors.transparent),
          // color: color,
          borderRadius: BorderRadius.circular(borderRadius ?? 10),
          color: color ?? Colors.green,
        ),
        child: isLoading
            ? SpinKitThreeInOut(color: indicatorColor, size: 35)
            : Align(
                alignment: isTitleCenter ? Alignment.center : Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.05),
                  child: Text(
                    textAlign: TextAlign.center,
                    name,
                    style: textStyle ?? AppTextStyles.boldTextStyle().copyWith(fontSize: 14, color: textColor),
                  ),
                ),
              ),
      ),
    );
  }
}
