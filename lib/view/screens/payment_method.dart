import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_dropdown.dart';

class PaymentMethodScreen extends StatefulWidget {
  const PaymentMethodScreen({super.key});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  // Add-ons

  bool saveCard = false;

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController cardNumberController = TextEditingController();
  final TextEditingController expiryController = TextEditingController();
  final TextEditingController cvvController = TextEditingController();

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
                        "Payment Methods",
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
                        /// Full Name
                        CustomField(controller: fullNameController, text: "Full Name", keyboardType: TextInputType.name),
                        SizedBox(height: 12.h),

                        /// Card Number + Visa icon
                        CustomField(
                          controller: cardNumberController,
                          text: "Card Number",
                          keyboardType: TextInputType.number,
                          isSuffixIcon: true,
                          suffixIcon: Padding(
                            padding: EdgeInsets.only(right: 12.w),
                            child: Image.asset(
                              "assets/images/visa.png", // make sure to add VISA icon in assets
                              width: 40.w,
                              height: 20.h,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        SizedBox(height: 12.h),

                        /// Expiration Date
                        CustomField(controller: expiryController, text: "Expiration date", keyboardType: TextInputType.datetime),
                        SizedBox(height: 12.h),

                        /// CVV
                        CustomField(controller: cvvController, text: "CVV", keyboardType: TextInputType.number),
                        SizedBox(height: 16.h),

                        /// Save Card Checkbox
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Checkbox(
                              value: saveCard,
                              onChanged: (value) {
                                setState(() {
                                  saveCard = value ?? false;
                                });
                              },
                              activeColor: AppColors.blackColor,
                            ),
                            Expanded(
                              child: RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "Save this card for future payments\n",
                                      style: AppTextStyles.simpleTextStyle().copyWith(fontWeight: FontWeight.w600, color: AppColors.blackColor),
                                    ),
                                    TextSpan(
                                      text: "Your card details are encrypted and securely stored by our payment partner. HandyBee never saves your card information...",
                                      style: AppTextStyles.simpleTextStyle().copyWith(fontSize: 12.sp, color: Colors.grey[700]),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        CustomButton(name: "Continue", textColor: Colors.white),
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
