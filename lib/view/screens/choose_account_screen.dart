import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_dropdown.dart';

class ChooseAccountScreen extends StatefulWidget {
  const ChooseAccountScreen({super.key});

  @override
  State<ChooseAccountScreen> createState() => _ChooseAccountScreenState();
}

class _ChooseAccountScreenState extends State<ChooseAccountScreen> {
  // Add-ons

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
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 25),
                child: Row(
                  children: [
                    Expanded(flex: 3, child: ArrowBackButton(backgroundColor: Colors.white)),
                    Expanded(
                      flex: 5,
                      child: Text(
                        "Choose Account",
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
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: List.generate(3, (index) {
                            return Container(
                              width: size.width * 0.25,
                              height: size.height * 0.1,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                // color: AppColors.greyColor.withOpacity(0.1),
                                image: DecorationImage(fit: BoxFit.contain, image: AssetImage(imagesUrls[index])),
                              ),
                            );
                          }),
                        ),

                        const SizedBox(height: 20),

                        CustomButton(
                          name: "Confirm Booking",
                          color: AppColors.primaryColor,
                          textColor: Colors.white,
                          onTap: () {
                            Get.snackbar("Success", "Booking Confirmed!");
                          },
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

  List<String> imagesUrls = ["assets/images/esewa_icon.png", "assets/images/kahlti_icon.png", "assets/images/fone_pay_icon.png", "assets/images/imepay_icon.png", "assets/images/bank_transfer_icon.png", "assets/images/cash_on_delivery_icon.png"];
}
