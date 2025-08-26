import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/screens/bottom_nav_screen.dart';
import 'package:handy_bee_app/view/screens/proof_identity_screen.dart';
import 'package:handy_bee_app/view/screens/reset_password.dart';

class OtpScreen extends StatefulWidget {
  // final bool isTwoFactor;
  final bool isForgetPassword;
  // final String? otpType;
  // final String? userName;
  // final String? phoneNumber;
  final String? email;
  // final String? password;
  // final String? confirmPassword;

  OtpScreen({
    super.key,
    this.isForgetPassword = false,
    this.email,
    //  this.otpType, this.confirmPassword, this.email, this.password, this.phoneNumber, this.userName, required this.isTwoFactor
  });

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  var secondsRemaining = 30.obs;
  AuthContollers authContollers = Get.find();
  RxBool otpCodeLoading = false.obs;

  Timer? _timer;
  var enteredOtp = ''.obs;

  void startTimer() {
    secondsRemaining.value = 30;
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (secondsRemaining.value > 0) {
        secondsRemaining.value--;
      } else {
        _timer?.cancel();
      }
    });
  }

  @override
  void initState() {
    startTimer();
    super.initState();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("verification_code_title".tr, style: AppTextStyles.boldTextStyle().copyWith(fontWeight: FontWeight.w500)),
              const SizedBox(height: 8),
              Text("verification_code_email".tr, textAlign: TextAlign.center, style: AppTextStyles.simpleTextStyle()),
              const SizedBox(height: 24),
              SizedBox(
                width: mediaQuerySize.width,
                child: FittedBox(
                  child: OtpTextField(
                    borderRadius: BorderRadius.circular(10),
                    numberOfFields: 4,
                    borderColor: AppColors.primaryColor,
                    focusedBorderColor: AppColors.primaryColor,
                    showFieldAsBox: true,
                    fieldWidth: 50,
                    margin: const EdgeInsets.symmetric(horizontal: 6),
                    filled: true,
                    fillColor: Colors.white,
                    textStyle: AppTextStyles.simpleTextStyle(),
                    onCodeChanged: (String code) {},
                    onSubmit: (String verificationCode) {
                      enteredOtp.value = verificationCode;
                    },
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Obx(() {
                return CustomButton(
                  isLoading: authContollers.otpCodeLoading.value,
                  name: "continue".tr,
                  textColor: AppColors.whiteColor,
                  onTap: () async {
                    if (enteredOtp.value.length < 4) {
                      Get.snackbar("error".tr, "please_enter_otp".tr, backgroundColor: Colors.red, colorText: Colors.white);
                    } else {
                      if (widget.isForgetPassword) {
                        await authContollers.verifyOtpController(otpCode: enteredOtp.value).then((value) {
                          if (value == true) {
                            Get.off(() => EnterNewPasswordScreen());
                          }
                        });
                      } else {
                        await authContollers.verifyOtpController(otpCode: enteredOtp.value).then((value) {
                          if (value == true) {
                            Get.off(() => ProofIdentityScreen());
                          }
                        });
                      }
                    }
                  },
                );
              }),
              const SizedBox(height: 16),
              Obx(
                () => GestureDetector(
                  onTap: () async {
                    if (secondsRemaining.value == 0) {
                      await authContollers.OtpRequestController(email: widget.email ?? "");
                      startTimer();
                    }
                  },
                  child: RichText(
                    text: TextSpan(
                      style: AppTextStyles.simpleTextStyle(),
                      children: [
                        TextSpan(text: "didnt_receive_code".tr),
                        secondsRemaining.value == 0
                            ? TextSpan(
                                text: " ${"resend".tr}",
                                style: const TextStyle(color: Colors.green),
                              )
                            : TextSpan(
                                text: " ${secondsRemaining.value}s",
                                style: const TextStyle(color: Colors.green),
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
}
