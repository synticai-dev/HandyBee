import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/common_widgets.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/screens/all_categories_screen.dart';

class JobScreen extends StatelessWidget {
  JobScreen({super.key});
  AuthContollers authContollers = Get.find();
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: Container(
          color: AppColors.blueColor,
          height: size.height,
          width: size.width,
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Welcome + Avatar
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Welcome", style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontSize: 13)),
                            SizedBox(height: 4.h),
                            Text(
                              "Kairala!",
                              style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontSize: 20.sp),
                            ),
                          ],
                        ),

                        SvgPicture.asset("assets/svgs/notification.svg"),
                      ],
                    ),
                    SizedBox(height: 16.h),

                    // Search
                    CustomField(
                      textColor: Color(0xffA0A0A0),
                      color: Colors.white,
                      text: "Search cleaning, plumbing, AC repair...",
                      isPrefixIcon: true,
                      prefixIcon: const Icon(Icons.search, color: Colors.grey),
                    ),
                    SizedBox(height: 16.h),
                  ],
                ),
              ),

              Expanded(
                child: Container(
                  width: size.width,
                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                  ),
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Availability Status", style: AppTextStyles.boldTextStyle().copyWith(fontWeight: FontWeight.w500, fontSize: 16)),

                        Row(
                          children: [
                            Expanded(
                              child: Text("You are “Unavailable” for new jobs", style: AppTextStyles.simpleTextStyle().copyWith(fontWeight: FontWeight.w400)),
                            ),
                            Switch(inactiveThumbColor: AppColors.primaryColor, value: true, onChanged: (value) {}, activeColor: AppColors.primaryColor, thumbColor: WidgetStatePropertyAll(Colors.white)),
                          ],
                        ),

                        CommonWidgets.commonRow("Active Jobs", "View all"),
                        SizedBox(height: size.height * 0.02),

                        CommonWidgets.CommonJobTemplete(
                          firstButtonColor: AppColors.primaryColor,
                          firstButtonTextColor: AppColors.whiteColor,
                          secondButtonBorderColor: AppColors.primaryColor,
                          secondButtonColor: Colors.white,
                          secondButtonTextColor: AppColors.primaryColor,
                          time: "2.3 km • 2 hours",
                          price: "\$20",
                          firstButtonText: "Update Status",
                          cash: "Today • 10:30 AM - 12:30 PM",
                          mediaQuerySize: size,
                          image: "https://media.istockphoto.com/id/609705258/photo/young-woman-with-photo-camera-on-white-background.jpg?s=612x612&w=is&k=20&c=ZHH9DTrg9iAtqMvj02i0JPm5SEzcsmDsfVraLt-85eY=",
                        ),
                        SizedBox(height: size.height * 0.02),

                        CommonWidgets.commonRow("New Jobs", "View all"),
                        SizedBox(height: size.height * 0.02),
                        CommonWidgets.CommonJobTemplete(
                          firstButtonText: "Accept",

                          firstButtonColor: AppColors.blueColor,
                          firstButtonTextColor: AppColors.whiteColor,
                          secondButtonBorderColor: AppColors.primaryColor,
                          secondButtonColor: Colors.white,
                          secondButtonTextColor: AppColors.primaryColor,
                          time: "2.3 km • 2 hours",
                          price: "\$20",
                          cash: "Today • 10:30 AM - 12:30 PM",
                          mediaQuerySize: size,
                          image: "https://media.istockphoto.com/id/609705258/photo/young-woman-with-photo-camera-on-white-background.jpg?s=612x612&w=is&k=20&c=ZHH9DTrg9iAtqMvj02i0JPm5SEzcsmDsfVraLt-85eY=",
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<String> name = ["asasd", "ereeerefwefwef", "as", "terwfwe", "das", "dasd", "das", 'adsad', 'adas'];

  Widget _buildCategory(String icon, String title, Size size) {
    return Container(
      width: size.width * 0.27,
      height: size.height * 0.2,
      padding: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 4, spreadRadius: 1, offset: const Offset(2, 2))],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 70,
            width: 70,
            decoration: BoxDecoration(
              image: DecorationImage(fit: BoxFit.cover, image: NetworkImage(icon)),
            ),
          ),
          SizedBox(height: 8.h),
          Text(title, textAlign: TextAlign.center, style: AppTextStyles.simpleTextStyle()),
        ],
      ),
    );
  }
}
