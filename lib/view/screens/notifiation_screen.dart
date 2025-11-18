import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:timeago/timeago.dart' as timeago;

class AllNotificationsScreen extends StatefulWidget {
  const AllNotificationsScreen({super.key});

  @override
  State<AllNotificationsScreen> createState() => _AllNotificationsScreenState();
}

class _AllNotificationsScreenState extends State<AllNotificationsScreen> {
  AuthContollers authContollers = Get.find();

  callMethods() async {
    await authContollers.getNotificationsController();
  }

  @override
  void initState() {
    callMethods();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          height: size.height,
          width: size.width,
          color: AppColors.blueColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// --- AppBar with Back and Title ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 25),
                child: Row(
                  children: [
                    Expanded(child: ArrowBackButton(backgroundColor: Colors.white)),
                    Expanded(
                      child: Center(
                        child: FittedBox(
                          child: Text(
                            "all_notifications".tr,
                            style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w500),
                          ),
                        ),
                      ),
                    ),
                    Expanded(child: const SizedBox()), // balances space (same width as back button)
                  ],
                ),
              ),

              /// --- Notifications List ---
              Expanded(
                child: Obx(() {
                  return Container(
                    width: size.width,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                    child: authContollers.notificationsIsLoading.value
                        ? Center(child: CircularProgressIndicator(color: AppColors.primaryColor))
                        : (authContollers.notificationsData.value?.data?.length ?? 0) < 1
                        ? Center(
                            child: Text("no_notifications".tr, style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
                          )
                        : SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: List.generate(authContollers.notificationsData.value?.data?.length ?? 0, (index) {
                                return Container(
                                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4, offset: const Offset(0, 2))],
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      /// Title + Time
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              authContollers.notificationsData.value?.data?[index].title ?? "",
                                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          Text(timeago.format(DateTime.parse((authContollers.notificationsData.value?.data?[index].createdAt).toString())), style: const TextStyle(fontSize: 12, color: Colors.grey)),
                                        ],
                                      ),

                                      const SizedBox(height: 8),

                                      /// Description with left border
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            width: 3,
                                            height: 40,
                                            decoration: BoxDecoration(color: AppColors.textFieldColor, borderRadius: BorderRadius.circular(2)),
                                          ),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: Text(authContollers.notificationsData.value?.data?[index].description ?? "", style: const TextStyle(fontSize: 14, color: Colors.black87)),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              }),
                            ),
                          ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
