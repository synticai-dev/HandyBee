import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/screens/booking_screen.dart';
import 'package:cached_network_image/cached_network_image.dart';

class AllCategoriesScreen extends StatelessWidget {
  AllCategoriesScreen({super.key});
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
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 30),
                child: Row(
                  children: [
                    Expanded(flex: 3, child: ArrowBackButton(backgroundColor: Colors.white)),
                    Expanded(
                      flex: 5,
                      child: Text(
                        "all_services".tr,
                        style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                  ),
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Banner
                        SizedBox(height: 30.h),

                        // Categories Header
                        Text("browse_categories".tr, style: AppTextStyles.simpleTextStyle().copyWith(fontWeight: FontWeight.w500)),

                        SizedBox(height: 20.h),

                        Center(
                          child: Wrap(
                            children: List.generate(
                              (authContollers.categoriesData.value?.data?.length ?? 0),
                              (index) => GestureDetector(
                                onTap: () {
                                  Get.to(() => BookCleaningScreen(index: index, categoryId: (authContollers.categoriesData.value?.data[index].id ?? 0).toString()));
                                },
                                child: Padding(padding: const EdgeInsets.only(left: 4, bottom: 8), child: _buildCategory(authContollers.categoriesData.value?.data[index].icon ?? '', " ${authContollers.categoriesData.value?.data[index].name ?? ''} ", size)),
                              ),
                            ),
                          ),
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
      height: size.height * 0.18,
      padding: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 4, spreadRadius: 1, offset: const Offset(2, 2))],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CachedNetworkImage(
            height: 70,
            width: 70,
            imageUrl: icon,
            fit: BoxFit.cover,
            placeholder: (context, url) => const Center(child: CircularProgressIndicator(strokeWidth: 2)),
            errorWidget: (context, url, error) => const Center(child: Icon(Icons.error)),
          ),

          // Container(

          //   decoration: BoxDecoration(
          //     image: DecorationImage(fit: BoxFit.cover, image: NetworkImage(icon)),
          //   ),
          // ),
          SizedBox(height: 8.h),
          Text(title, textAlign: TextAlign.center, style: AppTextStyles.simpleTextStyle()),
        ],
      ),
    );
  }
}
