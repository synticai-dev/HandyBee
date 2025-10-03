import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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

class CustomField extends StatelessWidget {
  final bool isPrefixIcon;
  final bool isSuffixIcon;
  final bool isPasswordField;
  final bool isObscured;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Color? color;
  final Color? textColor;
  final TextInputType? keyboardType;

  final String? Function(String?)? validator;
  final String? text;
  final TextEditingController? controller;
  bool isReadyOnly;
  Color borderColor;
  int maxLine;

  void Function(String)? onChange;
  CustomField({
    super.key,
    this.onChange,
    this.keyboardType = TextInputType.name,
    this.textColor = AppColors.blackColor,
    this.borderColor = AppColors.whiteColor,
    this.maxLine = 1,
    this.text,
    this.suffixIcon,
    this.isPrefixIcon = false,
    this.isSuffixIcon = false,
    this.isPasswordField = false,
    this.isObscured = false,
    this.prefixIcon,
    this.color,
    this.validator,
    this.controller,

    this.isReadyOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    return TextFormField(
      keyboardType: keyboardType,
      onChanged: onChange,
      readOnly: isReadyOnly,
      maxLines: maxLine,
      controller: controller,
      obscureText: isPasswordField ? isObscured : false,
      validator: validator,
      decoration: InputDecoration(
        fillColor: color ?? Color(0xffEBEBEB),
        filled: true,
        prefixIcon: isPrefixIcon ? prefixIcon : null,
        suffixIcon: isSuffixIcon ? suffixIcon : const SizedBox(),
        contentPadding: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.04.w, vertical: mediaQuerySize.height * 0.025.h),
        hintText: text,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(mediaQuerySize.width * 0.03.w), // Rounded corners
          borderSide: BorderSide(color: borderColor, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(mediaQuerySize.width * 0.03.w), // Rounded corners
          borderSide: BorderSide(color: borderColor, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(mediaQuerySize.width * 0.03.w), // Rounded corners
          borderSide: BorderSide(color: borderColor, width: 2), // Customize focused border
        ),
        hintStyle: AppTextStyles.simpleTextStyle().copyWith(color: textColor),
      ),
      style: AppTextStyles.simpleTextStyle().copyWith(color: textColor),
    );
  }
}
