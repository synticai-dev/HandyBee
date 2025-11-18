import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/screens/registration_sucessfull.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();
  AuthContollers authContollers = Get.find();

  final RxBool _obscurePassword = true.obs;
  final RxBool _obscureConfirm = true.obs;

  GlobalKey<FormState> key = GlobalKey();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Form(
          key: key,
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 25),
                Text('new_credentials'.tr, style: AppTextStyles.boldTextStyle().copyWith(fontSize: 20, color: AppColors.blueColor)),
                const SizedBox(height: 20),

                // Password Field
                Obx(
                  () => CustomField(
                    controller: _passwordController,
                    text: 'new_password'.tr,
                    isPasswordField: true,
                    validator: (value) {
                      final String passwordRegex = r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[^A-Za-z0-9]).{15,}$';
                      final regex = RegExp(passwordRegex);

                      if (value!.isEmpty) {
                        return 'please_fill_field'.tr;
                      }
                      if (!regex.hasMatch(value)) {
                        return 'password_requirement'.tr;
                      }
                      return null;
                    },
                    isObscured: _obscurePassword.value,
                    isSuffixIcon: true,
                    suffixIcon: IconButton(
                      icon: Icon(_obscurePassword.value ? Icons.visibility_off : Icons.visibility, color: Colors.grey),
                      onPressed: () => _obscurePassword.value = !_obscurePassword.value,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Confirm Password Field
                Obx(
                  () => CustomField(
                    controller: _confirmController,
                    text: 'confirm_password'.tr,
                    isPasswordField: true,
                    isObscured: _obscureConfirm.value,
                    isSuffixIcon: true,
                    validator: (value) {
                      final String passwordRegex = r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[^A-Za-z0-9]).{15,}$';
                      final regex = RegExp(passwordRegex);

                      if (value!.isEmpty) {
                        return 'please_fill_field'.tr;
                      }
                      if (!regex.hasMatch(value)) {
                        return 'password_requirement'.tr;
                      }
                      if (_passwordController.text != _confirmController.text) {
                        return 'password_mismatch'.tr;
                      }
                      return null;
                    },
                    suffixIcon: IconButton(
                      icon: Icon(_obscureConfirm.value ? Icons.visibility_off : Icons.visibility, color: Colors.grey),
                      onPressed: () => _obscureConfirm.value = !_obscureConfirm.value,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                Obx(() {
                  return CustomButton(
                    isLoading: authContollers.forgotPasswordLoading.value,
                    name: 'submit'.tr,
                    onTap: () async {
                      if (key.currentState!.validate()) {
                        authContollers.forgotPasswordController(password: _passwordController.text).then((value) {
                          if (value == true) {
                            Get.off(() => RegistrationSuccessScreen(registration: false));
                          }
                        });
                      }
                    },
                    isEnabled: true,
                    textColor: Colors.white,
                    width: size.width,
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
