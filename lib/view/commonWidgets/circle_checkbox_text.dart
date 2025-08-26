import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';

class CircleCheckBox extends StatelessWidget {
  final String text;
  final bool isChecked;
  // final ValueChanged<bool>? onChanged;

  CircleCheckBox({
    Key? key,
    required this.text,
    required this.isChecked,
    // this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size mediaquerySize = MediaQuery.of(context).size;
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          height: mediaquerySize.height * 0.027.h,
          width: mediaquerySize.width * 0.05.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isChecked ? AppColors.primaryColor : Colors.white,
            border: Border.all(color: Colors.black.withOpacity(0.07), width: 2),
          ),
          child: isChecked ? Center(child: Icon(Icons.check, color: AppColors.whiteColor, size: 12)) : SizedBox(),
        ),

        SizedBox(width: mediaquerySize.width * 0.03),
        Text(text, style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.blackColor, fontSize: 13)),
      ],
    );
  }
}
