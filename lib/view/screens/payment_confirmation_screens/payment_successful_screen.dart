import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/commonWidgets/job_name_widget.dart';

class PaymentSuccessfulScreen extends StatelessWidget {
  const PaymentSuccessfulScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(color: AppColors.blueColor),
                child: Column(
                  children: [
                    SizedBox(height: mediaQuerySize.height * 0.04.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.04),
                      child: Row(
                        children: [
                          Expanded(child: ArrowBackButton(backgroundColor: Colors.white)),
                          //  SizedBox(width: mediaQuerySize.width*0.05.w,),
                          Expanded(
                            flex: 4,
                            child: Text(
                              'Payment Confirmation',
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
                            ),
                          ),
                          Expanded(child: SizedBox()),
                        ],
                      ),
                    ),
                    SizedBox(height: mediaQuerySize.height * 0.03.h),
                    Container(
                      height: mediaQuerySize.height * 0.8.h,
                      width: mediaQuerySize.width * 1.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                        color: Colors.white,
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            Container(
                              height: mediaQuerySize.height * 0.3.h,
                              width: mediaQuerySize.width * 0.3.w,
                              decoration: BoxDecoration(color: Color(0xff115740).withOpacity(0.1), shape: BoxShape.circle),
                              child: Center(
                                // Center the smaller container
                                child: Container(
                                  height: mediaQuerySize.height * 0.25.h, // Adjust size as needed
                                  width: mediaQuerySize.width * 0.25.w, // Adjust size as needed
                                  decoration: BoxDecoration(
                                    color: Color(0xff28A745),
                                    shape: BoxShape.circle, // Keep the inner container circular
                                  ),
                                  child: Icon(Icons.check_circle, color: Colors.white, size: 40),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 30),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center, // Center the divider
                                children: List.generate(
                                  10, // Number of small lines
                                  (index) => Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 4.0), // Gap between lines
                                    child: Container(
                                      height: 2, // Height of the line
                                      width: 20, // Width of each line
                                      color: Colors.grey.withOpacity(0.6), // Line color
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Center(
                              child: Text('Payment Successful', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                            ),
                            Center(
                              child: Text('"Your payment was completed\n            successfully"', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300)),
                            ),
                            SizedBox(height: mediaQuerySize.height * 0.02.h),
                            Text("Tip: Save this card for faster checkout next time."),
                            SizedBox(height: mediaQuerySize.height * 0.02.h),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20.0),
                              child: CustomButton(name: "Save Now", textColor: Colors.white),
                            ),
                            SizedBox(height: mediaQuerySize.height * 0.02.h),

                            JobNameWidget(),
                            SizedBox(height: mediaQuerySize.height * 0.03.h),
                            Container(
                              width: mediaQuerySize.width * 0.9.w,
                              height: mediaQuerySize.height * 0.07.h,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: AppColors.primaryColor),
                              ),
                              child: Center(
                                child: TextButton(
                                  onPressed: () {},
                                  child: Text(
                                    'Download Receipt (PDF)',
                                    style: TextStyle(color: AppColors.primaryColor, fontSize: 14, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                            ),
                            TextButton(
                              onPressed: () {},
                              child: Text(
                                'Back to Home',
                                style: TextStyle(color: AppColors.primaryColor, fontSize: 14, fontWeight: FontWeight.bold),
                              ),
                            ),
                            SizedBox(height: 30),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
