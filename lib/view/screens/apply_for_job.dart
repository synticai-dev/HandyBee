import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/screens/home_screen.dart';
import 'package:handy_bee_app/view/screens/technician_bottom_nav_screen.dart';

class ApplyForJobScreen extends StatefulWidget {
  String id;
  ApplyForJobScreen({super.key, required this.id});

  @override
  State<ApplyForJobScreen> createState() => _ApplyForJobScreenState();
}

class _ApplyForJobScreenState extends State<ApplyForJobScreen> {
  final AuthContollers authContollers = Get.find();

  TextEditingController messageController = TextEditingController();
  TextEditingController budgetController = TextEditingController();

  GlobalKey<FormState> _globalKey = GlobalKey();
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
          child: Form(
            key: _globalKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 25),
                  child: Row(
                    children: [
                      Expanded(flex: 3, child: ArrowBackButton(backgroundColor: Colors.white)),
                      Expanded(
                        flex: 5,
                        child: Text(
                          "apply_for_job".tr,
                          style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ],
                  ),
                ),

                /// Body
                Expanded(
                  child: Container(
                    width: size.width,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("submit_your_quote".tr, style: AppTextStyles.boldTextStyle().copyWith(fontSize: 17, color: AppColors.lightBlackColor)),
                          const SizedBox(height: 8),
                          CustomField(
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "Please fill this field";
                              }
                              return null;
                            },
                            keyboardType: TextInputType.number,
                            controller: budgetController,
                            text: "your_price_offer_npr".tr,
                            textColor: AppColors.lightBlackColor,
                          ),
                          const SizedBox(height: 10),

                          CustomField(
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "Please fill this field";
                              }
                              return null;
                            },
                            controller: messageController,
                            text: "message_to_customer".tr,
                            maxLine: 4,
                            textColor: AppColors.lightBlackColor,
                          ),
                          const SizedBox(height: 20),

                          Obx(() {
                            return CustomButton(
                              isLoading: authContollers.applyForJobLoading.value,
                              name: "apply".tr,
                              onTap: () async {
                                if (_globalKey.currentState!.validate()) {
                                  await authContollers.applyForJobController(id: widget.id, amount: budgetController.text, message: messageController.text).then((value) {
                                    if (value == true) {
                                      Get.offAll(() => TechnicianBottomNavScreen());
                                    }
                                  });
                                }
                              },
                              color: AppColors.primaryColor,
                              textColor: Colors.white,
                              borderRadius: 12,
                            );
                          }),
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
