import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/commonWidgets/common_widgets.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/screens/all_categories_screen.dart';
import 'package:handy_bee_app/view/screens/booking_screen.dart';

class JobsByCategoryScreen extends StatefulWidget {
  String id;
  String? categoryTitle;

  JobsByCategoryScreen({super.key, this.categoryTitle = "title", required this.id});

  @override
  State<JobsByCategoryScreen> createState() => _JobsByCategoryScreenState();
}

class _JobsByCategoryScreenState extends State<JobsByCategoryScreen> {
  AuthContollers authContollers = Get.find();

  @override
  void initState() {
    callMethods();
    super.initState();
  }

  callMethods() async {
    await authContollers.jobsByCategoryController(id: widget.id);
  }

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
                padding: EdgeInsets.all(0.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Welcome + Avatar
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 30),
                      child: Row(
                        children: [
                          Expanded(flex: 3, child: ArrowBackButton(backgroundColor: Colors.white)),
                          Expanded(
                            flex: 5,
                            child: Text(
                              "${widget.categoryTitle} jobs",
                              style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w500),
                            ),
                          ),
                        ],
                      ),
                    ),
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
                  child: Obx(() {
                    return SizedBox(
                      child: authContollers.jobsByCategoryIsLoading.value
                          ? Center(child: CircularProgressIndicator(color: AppColors.primaryColor))
                          : (authContollers.jobsByCategoryData.value?.data?.length)! < 1
                          ? Center(child: Text("No jobs found"))
                          : SingleChildScrollView(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 20),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: List.generate(
                                    (authContollers.jobsByCategoryData.value?.data?.length ?? 0),
                                    (index) => CommonWidgets.CommonJobTemplete(
                                      onTapViewDetails: () {
                                        Get.to(() => BookCleaningScreen(index: index, categoryId: ''));
                                        //  (authContollers.jobsByCategoryData.value?.data?[index].id ?? 0).toString()));
                                      },

                                      title: authContollers.jobsByCategoryData.value?.data?[index].name,
                                      firstButtonText: "Book Service",

                                      firstButtonColor: AppColors.blueColor,
                                      firstButtonTextColor: AppColors.whiteColor,
                                      secondButtonBorderColor: AppColors.primaryColor,
                                      secondButtonColor: Colors.white,
                                      secondButtonTextColor: AppColors.primaryColor,
                                      time: authContollers.jobsByCategoryData.value?.data?[index].skillName,
                                      status: authContollers.jobsByCategoryData.value?.data?[index].status,
                                      price: "\$ ${authContollers.jobsByCategoryData.value?.data?[index].amount ?? 0}",
                                      cash: "${authContollers.jobsByCategoryData.value?.data?[index].totalAddOns} Add-ons",
                                      mediaQuerySize: size,

                                      image: authContollers.jobsByCategoryData.value?.data?[index].media ?? "",
                                    ),
                                  ),
                                ),
                              ),
                            ),
                    );
                  }),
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
