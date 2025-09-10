import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/screens/all_categories_screen.dart';
import 'package:handy_bee_app/view/screens/all_jobs_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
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

                        Row(
                          children: [
                            Container(
                              height: 35,
                              width: 35,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white),
                                image: DecorationImage(fit: BoxFit.cover, image: NetworkImage("https://www.shutterstock.com/image-photo/close-head-shot-portrait-preppy-260nw-1433809418.jpg")),
                              ),
                            ),
                            SizedBox(width: size.width * 0.02),

                            SvgPicture.asset("assets/svgs/notification.svg"),
                          ],
                        ),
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
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(16.w),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            gradient: LinearGradient(colors: [AppColors.blueColor, AppColors.primaryColor], begin: Alignment.centerLeft, end: Alignment.centerRight),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Welcome to Handy Bee",
                                style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontSize: 16.sp),
                              ),
                              SizedBox(height: 6.h),
                              Text("Get 50% off your first booking. Use code: HELLOBEE", style: AppTextStyles.simpleTextStyle().copyWith(color: Colors.white)),
                            ],
                          ),
                        ),
                        SizedBox(height: 20.h),

                        // Categories Header
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Browse Categories", style: AppTextStyles.simpleTextStyle().copyWith(fontWeight: FontWeight.w500)),
                            GestureDetector(
                              onTap: () {
                                Get.to(() => AllCategoriesScreen());
                              },
                              child: Text("View all", style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.blackColor)),
                            ),
                          ],
                        ),
                        SizedBox(height: 14.h),

                        // Categories Grid
                        // GridView.count(
                        //   shrinkWrap: true,
                        //   physics: const NeverScrollableScrollPhysics(),
                        //   crossAxisCount: 3,
                        //   // childAspectRatio: 0.8,
                        //   crossAxisSpacing: 12.w,
                        //   mainAxisSpacing: 12.h,

                        //   // _buildCategory(Icons.cleaning_services, "Cleaning"),
                        //   // _buildCategory(Icons.local_laundry_service, "Laundry & Dry Cleaning"),
                        //   // _buildCategory(Icons.handyman, "Handyman"),
                        //   // _buildCategory(Icons.restaurant, "Cooking Assistance"),
                        //   // _buildCategory(Icons.favorite, "Elderly Care"),
                        //   // _buildCategory(Icons.face, "Beauty & Grooming"),
                        //   // _buildCategory(Icons.build, "Home Appliance Repair"),
                        //   // _buildCategory(Icons.computer, "Electronics & IT"),
                        // ),
                        Obx(() {
                          return SizedBox(
                            child: Center(
                              child: authContollers.categoryIsLoading.value
                                  ? CircularProgressIndicator(color: AppColors.primaryColor)
                                  : Wrap(
                                      children: List.generate(
                                        (authContollers.categoriesData.value?.data?.length ?? 0) < 7 ? authContollers.categoriesData.value?.data?.length ?? 0 : 7,
                                        (index) => GestureDetector(
                                          onTap: () => Get.to(() => JobsByCategoryScreen(id: (authContollers.categoriesData.value?.data?[index].id ?? 0).toString(), categoryTitle: authContollers.categoriesData.value?.data?[index].name)),
                                          child: Padding(padding: const EdgeInsets.only(left: 4, bottom: 8), child: _buildCategory(authContollers.categoriesData.value?.data?[index].icon ?? '', " ${authContollers.categoriesData.value?.data?[index].name ?? ''} ", size)),
                                        ),
                                      ),
                                    ),
                            ),
                          );
                        }),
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
