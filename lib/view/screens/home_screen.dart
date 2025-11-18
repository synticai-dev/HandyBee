import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/apis/auth_apis.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/screens/all_categories_screen.dart';
import 'package:handy_bee_app/view/screens/booking_screen.dart';
import 'package:handy_bee_app/view/screens/notifiation_screen.dart';
import 'package:handy_bee_app/view/screens/post_job_screen.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  AuthContollers authContollers = Get.find();

  final TextEditingController _searchController = TextEditingController();
  final RxString searchQuery = "".obs;

  @override
  void initState() {
    callMethods();
    super.initState();
  }

  callMethods() async {
    await authContollers.getUserProfileDataController();
    await AuthApis().sendFcmMethod();

    await authContollers.supportScreenController();

    await authContollers.setUserOnlineStatus(true);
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
                            Text("welcome".tr, style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontSize: 13)),
                            SizedBox(height: 4.h),
                            Obx(() {
                              return SizedBox(
                                width: size.width * 0.65,
                                child: Text(
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  authContollers.userProfileData.value?.data?.name ?? "",
                                  style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontSize: 20.sp),
                                ),
                              );
                            }),
                          ],
                        ),
                        Row(
                          children: [
                            Obx(() {
                              return Container(
                                height: 35,
                                width: 35,
                                clipBehavior: Clip.antiAliasWithSaveLayer,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,

                                  border: Border.all(color: Colors.white),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: CachedNetworkImage(
                                    imageUrl: authContollers.userProfileData.value?.data?.media ?? "https://media.istockphoto.com/id/2212478721/vector/minimalistic-grey-silhouette-of-unidentified-man.jpg?s=612x612&w=0&k=20&c=Dw0xLhcc8a2opQYXMjqyTnNjRMmqMc860KUSvE5oAec=",
                                    fit: BoxFit.cover,
                                    placeholder: (context, url) => Center(child: CircularProgressIndicator(strokeWidth: 2)),
                                    errorWidget: (context, url, error) => Center(child: Icon(Icons.error)),
                                  ),
                                ),
                              );
                            }),
                            SizedBox(width: size.width * 0.02),
                            GestureDetector(
                              onTap: () {
                                Get.to(() => AllNotificationsScreen());
                              },
                              child: SvgPicture.asset("assets/svgs/notification.svg"),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),

                    // Search
                    CustomField(
                      textColor: const Color(0xffA0A0A0),
                      color: Colors.white,
                      text: "search_placeholder".tr,
                      isPrefixIcon: true,
                      controller: _searchController,
                      prefixIcon: const Icon(Icons.search, color: Colors.grey),
                      onChange: (value) {
                        searchQuery.value = value.trim().toLowerCase();
                      },
                    ),
                    SizedBox(height: 16.h),
                  ],
                ),
              ),

              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                  ),
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Obx(() {
                          return Container(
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
                                  authContollers.categoriesData.value?.banner[0].name ?? "",
                                  style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontSize: 16.sp),
                                ),
                                SizedBox(height: 6.h),
                                Text("${authContollers.categoriesData.value?.banner[0].description ?? ""}. Use code: ${authContollers.categoriesData.value?.banner[0].code ?? ""}", style: AppTextStyles.simpleTextStyle().copyWith(color: Colors.white)),
                              ],
                            ),
                          );
                        }),
                        SizedBox(height: 15.h),

                        Text("customize_jobs".tr, style: AppTextStyles.simpleTextStyle().copyWith(fontWeight: FontWeight.w500)),
                        SizedBox(height: 10.h),

                        CustomButton(
                          onTap: () {
                            Get.to(() => PostJobScreen(categoryId: ""));
                          },
                          name: "post_a_job".tr,
                          textColor: Colors.white,
                        ),

                        SizedBox(height: 20.h),

                        // Categories Header
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("browse_categories".tr, style: AppTextStyles.simpleTextStyle().copyWith(fontWeight: FontWeight.w500)),
                            GestureDetector(
                              onTap: () {
                                Get.to(() => AllCategoriesScreen());
                              },
                              child: Text("view_all".tr, style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.blackColor)),
                            ),
                          ],
                        ),
                        SizedBox(height: 14.h),

                        // Categories List with Search
                        Obx(() {
                          if (authContollers.categoryIsLoading.value) {
                            return Center(child: CircularProgressIndicator(color: AppColors.primaryColor));
                          }

                          var allCategories = authContollers.categoriesData.value?.data ?? [];

                          // Apply search filter
                          var filteredCategories = searchQuery.value.isEmpty ? allCategories : allCategories.where((cat) => (cat.name ?? "").toLowerCase().contains(searchQuery.value)).toList();

                          return filteredCategories.isEmpty
                              ? Center(
                                  child: Padding(
                                    padding: EdgeInsets.only(top: 20.h),
                                    child: Text("No categories found", style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.blackColor)),
                                  ),
                                )
                              : Center(
                                  child: Wrap(
                                    children: List.generate(
                                      filteredCategories.length < 7 ? filteredCategories.length : 7,
                                      (index) => GestureDetector(
                                        onTap: () => Get.to(() => BookCleaningScreen(index: index, categoryId: (filteredCategories[index].id).toString())),
                                        child: Padding(padding: const EdgeInsets.only(left: 4, bottom: 8), child: _buildCategory(filteredCategories[index].icon ?? '', " ${filteredCategories[index].name ?? ''} ", size)),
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

  Widget _buildCategory(String icon, String title, Size size) {
    return Container(
      width: size.width * 0.27,
      height: size.height * 0.2,
      padding: const EdgeInsets.symmetric(horizontal: 10),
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
              // image: DecorationImage(fit: BoxFit.cover, image: NetworkImage(icon)),
            ),
            child: CachedNetworkImage(
              imageUrl: icon,
              fit: BoxFit.cover,
              placeholder: (context, url) => Center(child: CircularProgressIndicator(strokeWidth: 2)),
              errorWidget: (context, url, error) => Center(child: Icon(Icons.error)),
            ),
          ),
          SizedBox(height: 8.h),
          Text(title, textAlign: TextAlign.center, style: AppTextStyles.simpleTextStyle()),
        ],
      ),
    );
  }

  @override
  void dispose() {
    authContollers.setUserOnlineStatus(false);
    super.dispose();
  }
}
