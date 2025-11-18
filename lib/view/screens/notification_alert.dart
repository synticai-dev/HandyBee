import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/screens/bottom_nav_screen.dart';
import 'package:timeago/timeago.dart' as timeago;

class NotificationsAlertScreen extends StatefulWidget {
  const NotificationsAlertScreen({super.key});

  @override
  State<NotificationsAlertScreen> createState() => _NotificationsAlertScreenState();
}

class _NotificationsAlertScreenState extends State<NotificationsAlertScreen> {
  RxBool jobAlerts = true.obs;
  RxBool promotions = true.obs;
  RxBool wallet = true.obs;
  AuthContollers authContollers = Get.find();

  callMethods() async {
    await authContollers.notificationAlertsController();
    jobAlerts.value = authContollers.notificationAlertData.value?.data.job ?? true;
    promotions.value = authContollers.notificationAlertData.value?.data.promotion ?? true;
    wallet.value = authContollers.notificationAlertData.value?.data.wallet ?? true;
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
                    ArrowBackButton(backgroundColor: Colors.white),
                    Expanded(
                      child: Center(
                        child: Text(
                          "notifications_alerts".tr,
                          style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ),
                    const SizedBox(width: 48), // balances space (same width as back button)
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
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
                    child: authContollers.notificationAlertLoading.value
                        ? Center(child: CircularProgressIndicator(color: AppColors.primaryColor))
                        : SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("notifications_alerts".tr, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                const SizedBox(height: 10),
                                _buildSwitch("job_alerts".tr, jobAlerts),
                                _buildSwitch("promotions".tr, promotions),
                                _buildSwitch("wallet".tr, wallet),
                                SizedBox(height: 20),
                                Obx(() {
                                  return CustomButton(
                                    textColor: AppColors.whiteColor,
                                    isLoading: authContollers.updateNotificationAlertLoading.value,
                                    name: "update".tr,
                                    onTap: () async {
                                      await authContollers.updateNotificationAlertsController(wallet: wallet.value, promotion: promotions.value, job: jobAlerts.value).then((value) {
                                        if (value == true) {
                                          Get.off(() => BottomNavScreen());
                                        }
                                      });
                                    },
                                  );
                                }),
                              ],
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

  Widget _buildSwitch(String title, RxBool value) {
    return Obx(
      () => Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: const TextStyle(fontSize: 15)),
            Switch(value: value.value, onChanged: (v) => value.value = v, activeColor: Colors.green),
          ],
        ),
      ),
    );
  }
}
