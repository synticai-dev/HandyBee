import 'package:flutter/material.dart';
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

class CustomDropdown<T> extends StatelessWidget {
  final List<T> items;
  final T? value;
  final String hint;
  final String label;
  final void Function(T?) onChanged;
  final String Function(T) labelBuilder;

  const CustomDropdown({super.key, required this.items, required this.value, required this.hint, required this.onChanged, required this.labelBuilder, required this.label});

  @override
  Widget build(BuildContext context) {
    Size mediaQuery = MediaQuery.of(context).size;
    return Column(
      children: [
        Container(
          alignment: Alignment.topLeft,
          child: Text(
            label,
            style: const TextStyle(color: AppColors.whiteColor, fontWeight: FontWeight.bold, fontSize: 14),
          ),
        ),
        // SizedBox(height: mediaQuery.height * 0.01),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(color: Color(0xffEBEBEB), borderRadius: BorderRadius.circular(8)),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<T>(
              borderRadius: BorderRadius.circular(8),
              dropdownColor: Color(0xffEBEBEB),
              isExpanded: true,
              icon: Icon(Icons.keyboard_arrow_down, color: AppColors.blackColor),
              value: value,
              onChanged: onChanged,
              items: items.map((T item) {
                return DropdownMenuItem<T>(
                  value: item,
                  child: Text(labelBuilder(item), style: TextStyle(color: AppColors.blackColor)),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }
}
