import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_dropdown.dart';

class PaymentConfirmationScreen extends StatefulWidget {
  const PaymentConfirmationScreen({super.key});

  @override
  State<PaymentConfirmationScreen> createState() => _PaymentConfirmationScreenState();
}

class _PaymentConfirmationScreenState extends State<PaymentConfirmationScreen> {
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
                        "Payment Confirmation",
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
                        Container(
                          padding: EdgeInsets.all(12.w),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(color: Colors.grey.shade300),
                            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2))],
                          ),
                          child: Row(
                            children: [
                              /// VISA Icon
                              Image.asset(
                                "assets/images/visa.png", // Add visa.png to assets
                                width: 40.w,
                                height: 24.h,
                                fit: BoxFit.contain,
                              ),
                              SizedBox(width: 10.w),

                              /// Payment Method Text
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Payment Method",
                                      style: AppTextStyles.simpleTextStyle().copyWith(fontWeight: FontWeight.w600, fontSize: 14.sp),
                                    ),
                                    SizedBox(height: 2.h),
                                    Text(
                                      "Visa ending in 1234",
                                      style: AppTextStyles.simpleTextStyle().copyWith(fontSize: 12.sp, color: Colors.grey[600]),
                                    ),
                                  ],
                                ),
                              ),

                              /// Default Badge
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.orange),
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                child: Text(
                                  "Default",
                                  style: AppTextStyles.simpleTextStyle().copyWith(fontSize: 12.sp, color: Colors.orange, fontWeight: FontWeight.w600),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 16.h),

                        /// ---------- Summary Card ----------
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(16.w),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(color: Colors.grey.shade300),
                            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2))],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// Summary Header
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Summary",
                                    style: AppTextStyles.simpleTextStyle().copyWith(fontWeight: FontWeight.w600, fontSize: 14.sp),
                                  ),
                                  Text(
                                    "Total",
                                    style: AppTextStyles.simpleTextStyle().copyWith(fontWeight: FontWeight.w600, fontSize: 14.sp),
                                  ),
                                ],
                              ),
                              SizedBox(height: 6.h),

                              /// Time + Total Amount
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("Time: 8:00 AM", style: AppTextStyles.simpleTextStyle().copyWith(fontSize: 13.sp)),
                                  Text(
                                    "Rs. 95.00",
                                    style: AppTextStyles.simpleTextStyle().copyWith(fontWeight: FontWeight.bold, fontSize: 16.sp, color: Colors.blue),
                                  ),
                                ],
                              ),
                              SizedBox(height: 4.h),

                              Text("Date: 22 Mar 2021, Sunday", style: AppTextStyles.simpleTextStyle().copyWith(fontSize: 13.sp)),
                              SizedBox(height: 4.h),

                              Text("Location: 1012 Ocean avenue, Nepal", style: AppTextStyles.simpleTextStyle().copyWith(fontSize: 13.sp)),
                              SizedBox(height: 4.h),

                              Text("Service Cost:  Rs. 100.00", style: AppTextStyles.simpleTextStyle().copyWith(fontSize: 13.sp)),
                              SizedBox(height: 4.h),

                              Text("Tax/Fees:  Rs. 10.00", style: AppTextStyles.simpleTextStyle().copyWith(fontSize: 13.sp)),
                            ],
                          ),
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
