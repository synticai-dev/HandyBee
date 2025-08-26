// import 'package:country_code_picker/country_code_picker.dart';

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:handy_bee_app/controllers/utills/app_colors.dart';
// import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
// import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
// import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
// import 'package:handy_bee_app/view/screens/login_screen.dart';

// class RegisterScreen extends StatefulWidget {
//   RegisterScreen({super.key});

//   @override
//   State<RegisterScreen> createState() => _RegisterScreenState();
// }

// class _RegisterScreenState extends State<RegisterScreen> {
//   // Reactive variables using GetX
//   final RxBool isObscuredPassword = true.obs;

//   final RxBool isObscuredConfirm = true.obs;

//   final RxBool isChecked = false.obs;

//   final RxString selectedCountryCode = "+1".obs;

//   // Controllers
//   final TextEditingController userNameController = TextEditingController();

//   final TextEditingController emailController = TextEditingController();

//   final TextEditingController phoneNumberController = TextEditingController();

//   final TextEditingController passwordController = TextEditingController();

//   final TextEditingController confirmPasswordController = TextEditingController();

//   GlobalKey<FormState> key = GlobalKey();

//   @override
//   Widget build(BuildContext context) {
//     Size mediaQuerySize = MediaQuery.of(context).size;

//     return Scaffold(
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
//           child: Form(
//             key: key,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text("Register", style: AppTextStyles.boldTextStyle()),
//                 const SizedBox(height: 8),
//                 Text("Enter your email below to continue", style: AppTextStyles.simpleTextStyle()),
//                 const SizedBox(height: 25),
//                 CustomField(
//                   text: "Username",
//                   controller: userNameController,
//                   validator: (Value) {
//                     if (Value!.isEmpty) {
//                       return 'Please fill this field';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 15),
//                 CustomField(
//                   text: "Email Address",
//                   controller: emailController,
//                   validator: (Value) {
//                     if (Value!.isEmpty) {
//                       return 'Please fill this field';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 15),
//                 CustomField(
//                   controller: phoneNumberController,
//                   validator: (Value) {
//                     if (Value!.isEmpty) {
//                       return 'Please fill this field';
//                     }
//                     return null;
//                   },
//                   keyboardType: TextInputType.number,
//                   text: "phone Number",
//                   prefixIcon: CountryCodePicker(
//                     onChanged: (country) {
//                       selectedCountryCode.value = country.dialCode!;
//                     },
//                     initialSelection: 'US',
//                     favorite: const ['+1', 'US', '+92', 'PK'],
//                     textStyle: AppTextStyles.simpleTextStyle(),
//                     showFlag: true,
//                     showCountryOnly: false,
//                     showOnlyCountryWhenClosed: false,
//                     alignLeft: false,
//                   ),
//                   isPrefixIcon: true,
//                 ),

//                 // Container(
//                 //   margin: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.02.w),
//                 //   decoration: BoxDecoration(
//                 //     color: const Color(0xFFEDEDED),
//                 //     borderRadius: BorderRadius.circular(10),
//                 //   ),
//                 //   padding: const EdgeInsets.symmetric(horizontal: 12),
//                 //   child: Row(
//                 //     children: [
//                 //       CountryCodePicker(
//                 //         onChanged: (country) {
//                 //           selectedCountryCode.value = country.dialCode!;
//                 //         },
//                 //         initialSelection: 'US',
//                 //         favorite: const ['+1', 'US', '+92', 'PK'],
//                 //         textStyle: AppTextStyles.simpleTextStyle(),
//                 //         showFlag: true,
//                 //         showCountryOnly: false,
//                 //         showOnlyCountryWhenClosed: false,
//                 //         alignLeft: false,
//                 //       ),
//                 //       const SizedBox(width: 8),
//                 //       Expanded(
//                 //         child: TextFormField(
//                 //           controller: phoneNumberController,
//                 //           keyboardType: TextInputType.phone,
//                 //           decoration: const InputDecoration(
//                 //             hintText: "Phone Number",
//                 //             border: InputBorder.none,
//                 //           ),
//                 //           validator: (Value) {
//                 //             if (Value!.isEmpty) {
//                 //               return 'Please fill this field';
//                 //             }
//                 //             return null;
//                 //           },
//                 //         ),
//                 //       )
//                 //     ],
//                 //   ),
//                 // ),
//                 const SizedBox(height: 15),
//                 Obx(() {
//                   return CustomField(
//                     validator: (Value) {
//                       final String passwordRegex = r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[^A-Za-z0-9]).{15,}$';
//                       final regex = RegExp(passwordRegex);

//                       if (Value!.isEmpty) {
//                         return 'Please fill this field';
//                       }
//                       if (!regex.hasMatch(Value)) {
//                         return 'Password must be 15+ characters and include A–Z, a–z, 0–9, and special characters';
//                       }
//                       return null;
//                     },
//                     text: "Password",
//                     controller: passwordController,
//                     isPasswordField: true,
//                     isObscured: isObscuredPassword.value,
//                     isSuffixIcon: true,
//                     suffixIcon: IconButton(
//                       icon: Icon(isObscuredPassword.value ? Icons.visibility_off : Icons.visibility, color: AppColors.blackColor),
//                       onPressed: () {
//                         isObscuredPassword.value = !isObscuredPassword.value;
//                       },
//                     ),
//                   );
//                 }),
//                 const SizedBox(height: 15),
//                 Obx(() {
//                   return CustomField(
//                     validator: (Value) {
//                       final String passwordRegex = r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[^A-Za-z0-9]).{15,}$';
//                       final regex = RegExp(passwordRegex);

//                       if (Value!.isEmpty) {
//                         return 'Please fill this field';
//                       }
//                       if (!regex.hasMatch(Value)) {
//                         return 'Password must be 15+ characters and include A–Z, a–z, 0–9, and special characters';
//                       }
//                       return null;
//                     },
//                     text: "Confirm Password",
//                     controller: confirmPasswordController,
//                     isPasswordField: true,
//                     isObscured: isObscuredConfirm.value,
//                     isSuffixIcon: true,
//                     suffixIcon: IconButton(
//                       icon: Icon(isObscuredConfirm.value ? Icons.visibility_off : Icons.visibility, color: AppColors.blackColor),
//                       onPressed: () {
//                         isObscuredConfirm.value = !isObscuredConfirm.value;
//                       },
//                     ),
//                   );
//                 }),
//                 const SizedBox(height: 15),
//                 Obx(
//                   () => Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Checkbox(
//                         value: isChecked.value,
//                         activeColor: AppColors.primaryColor,
//                         onChanged: (value) {
//                           isChecked.value = value ?? false;
//                         },
//                       ),
//                       Expanded(
//                         child: RichText(
//                           text: TextSpan(
//                             text: 'By checking you agree to the ',
//                             style: AppTextStyles.simpleTextStyle().copyWith(fontSize: 12),
//                             children: [
//                               TextSpan(
//                                 text: 'terms and conditions ',
//                                 style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.primaryColor, fontWeight: FontWeight.bold),
//                               ),
//                               const TextSpan(text: 'of the service provider'),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 Center(
//                   child: CustomButton(
//                     name: "Register",
//                     textColor: AppColors.whiteColor,
//                     width: mediaQuerySize.width,
//                     onTap: () {
//                       if (key.currentState!.validate()) {
//                         if (isChecked.value) {
//                           final fullPhoneNumber = '${selectedCountryCode.value}${phoneNumberController.text}';
//                           // Get.to(() => ChooseMethodScreen(isTwoFactor: false, confirmPassword: confirmPasswordController.text, emailAddress: emailController.text, password: passwordController.text, userName: userNameController.text, phoneNumber: fullPhoneNumber));

//                           print("Full Phone: $fullPhoneNumber");
//                         } else {}
//                         ;
//                       }
//                     },
//                     color: isChecked.value ? AppColors.primaryColor : AppColors.primaryColor.withOpacity(0.6),
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 Center(child: Text("Or", style: AppTextStyles.simpleTextStyle())),
//                 const SizedBox(height: 10),
//                 Center(
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text("Already have an account? ", style: AppTextStyles.simpleTextStyle()),
//                       GestureDetector(
//                         onTap: () {
//                           Get.to(() => LoginScreen());
//                         },
//                         child: Text(
//                           "Login",
//                           style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.primaryColor, fontWeight: FontWeight.bold),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/controllers/utills/snackbar.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/screens/forgot_password_screen.dart';
import 'package:handy_bee_app/view/screens/select_role_screen.dart';
import 'login_screen.dart';

class CreateAccountScreen extends StatefulWidget {
  CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  final RxBool rememberPassword = false.obs;
  final RxString dropDownSelectedValue = "Bhaktapur".obs;
  final RxBool isPasswordObscured = true.obs;
  final RxBool isConfirmPasswordObscured = true.obs;
  final RxBool agreeToTerms = false.obs;
  AuthContollers authContollers = Get.find();
  GlobalKey<FormState> globalKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Form(
          key: globalKey,
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.06),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: size.height * 0.03),

                /// Title
                Text("create_account".tr, style: AppTextStyles.boldTextStyle().copyWith(fontSize: 22, color: AppColors.blackColor)),
                SizedBox(height: size.height * 0.03),

                /// Full Name
                CustomField(
                  validator: (value) {
                    if (value?.isEmpty ?? true) {
                      return "please_fill_field".tr;
                    }
                    return null;
                  },
                  controller: fullNameController,
                  text: "full_name".tr,
                  borderColor: Colors.orange,
                ),
                SizedBox(height: size.height * 0.02),

                /// Phone
                CustomField(
                  validator: (value) {
                    if (value?.isEmpty ?? true) {
                      return "please_fill_field".tr;
                    }
                    return null;
                  },
                  controller: phoneController,
                  text: "phone_number".tr,
                  keyboardType: TextInputType.phone,
                  borderColor: Colors.orange,
                ),
                SizedBox(height: size.height * 0.02),

                /// Email
                CustomField(
                  validator: (value) {
                    if (value?.isEmpty ?? true) {
                      return "please_fill_field".tr;
                    }
                    return null;
                  },
                  controller: emailController,
                  text: "email_address".tr,
                  keyboardType: TextInputType.emailAddress,
                  borderColor: Colors.orange,
                ),
                SizedBox(height: size.height * 0.02),

                /// Password
                Obx(
                  () => CustomField(
                    validator: (value) {
                      if (value?.isEmpty ?? true) {
                        return "please_fill_field".tr;
                      }
                      return null;
                    },
                    borderColor: Colors.orange,
                    controller: passwordController,
                    text: "password".tr,
                    isPasswordField: true,
                    isObscured: isPasswordObscured.value,
                    isSuffixIcon: true,
                    suffixIcon: IconButton(
                      icon: Icon(isPasswordObscured.value ? Icons.visibility_off : Icons.visibility, color: AppColors.greyColor),
                      onPressed: () {
                        isPasswordObscured.value = !isPasswordObscured.value;
                      },
                    ),
                  ),
                ),
                SizedBox(height: size.height * 0.02),

                /// Confirm Password
                Obx(
                  () => CustomField(
                    validator: (value) {
                      if (value?.isEmpty ?? true) {
                        return "please_fill_field".tr;
                      }
                      if (passwordController.text != confirmPasswordController.text) {
                        return "password_error".tr;
                      }
                      return null;
                    },
                    borderColor: Colors.orange,
                    controller: confirmPasswordController,
                    text: "confirm_password".tr,
                    isPasswordField: true,
                    isObscured: isConfirmPasswordObscured.value,
                    isSuffixIcon: true,
                    suffixIcon: IconButton(
                      icon: Icon(isConfirmPasswordObscured.value ? Icons.visibility_off : Icons.visibility, color: AppColors.greyColor),
                      onPressed: () {
                        isConfirmPasswordObscured.value = !isConfirmPasswordObscured.value;
                      },
                    ),
                  ),
                ),
                SizedBox(height: size.height * 0.02),

                /// City Dropdown
                DropdownButtonFormField<String>(
                  value: dropDownSelectedValue.value,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: const Color(0xffEBEBEB),
                    contentPadding: EdgeInsets.symmetric(horizontal: size.width * 0.04, vertical: size.height * 0.022),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(size.width * 0.03),
                      borderSide: const BorderSide(color: Colors.white, width: 1),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(size.width * 0.03),
                      borderSide: const BorderSide(color: Colors.white, width: 1),
                    ),
                  ),
                  items: ["Kathmandu", "Latipur", "Bhaktapur"].map((city) => DropdownMenuItem(value: city, child: Text(city))).toList(),
                  onChanged: (val) {
                    dropDownSelectedValue.value = val ?? "";
                  },
                  hint: Text("city".tr, style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.blackColor)),
                ),
                SizedBox(height: size.height * 0.015),

                /// Remember password + Forgot Password
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Obx(() {
                      return Row(
                        children: [
                          Checkbox(
                            activeColor: Colors.amber,
                            focusColor: Colors.amber,
                            hoverColor: Colors.amber,
                            checkColor: Colors.black,
                            value: rememberPassword.value,
                            onChanged: (val) {
                              rememberPassword.value = val ?? false;
                            },
                          ),
                          Text("remember_password".tr, style: AppTextStyles.simpleTextStyle()),
                        ],
                      );
                    }),
                    GestureDetector(
                      onTap: () => Get.to(() => ForgetPasswordRequestScreen()),
                      child: Text("forgot_password".tr, style: AppTextStyles.simpleTextStyle().copyWith(fontWeight: FontWeight.w500)),
                    ),
                  ],
                ),
                SizedBox(height: size.height * 0.01),

                /// Terms & Conditions
                Obx(
                  () => Row(
                    children: [
                      Checkbox(activeColor: Colors.amber, focusColor: Colors.amber, hoverColor: Colors.amber, checkColor: Colors.black, value: agreeToTerms.value, onChanged: (val) => agreeToTerms.value = val ?? false),
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            // text: "agree_to".tr,
                            style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.blackColor),
                            children: [
                              TextSpan(
                                text: "terms_conditions".tr,
                                style: AppTextStyles.simpleTextStyle().copyWith(decoration: TextDecoration.underline, fontWeight: FontWeight.w500),
                              ),
                              // TextSpan(text: "and".tr),
                              // TextSpan(
                              //   text: "privacy_policy".tr,
                              //   style: AppTextStyles.simpleTextStyle().copyWith(decoration: TextDecoration.underline, fontWeight: FontWeight.w500),
                              // ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: size.height * 0.02),

                /// Sign Up Button
                Obx(() {
                  return CustomButton(
                    isLoading: authContollers.signUpLoading.value,
                    name: "signup".tr,
                    textColor: AppColors.whiteColor,
                    color: agreeToTerms.value ? AppColors.primaryColor : AppColors.primaryColor.withOpacity(0.3),
                    onTap: () {
                      if (agreeToTerms.value) {
                        if (globalKey.currentState!.validate()) {
                          if (dropDownSelectedValue.value.isEmpty) {
                            showErrorSnackbar("Please Select city");
                          } else {
                            authContollers.signUpUserController(fullName: fullNameController.text, email: emailController.text, password: passwordController.text, phoneNumber: phoneController.text, city: dropDownSelectedValue.value).then((value) {
                              if (value == true) {
                                Get.off(() => SelectRoleScreen(email: emailController.text));
                              }
                            });
                          }
                        }
                      } else {}

                      // Handle sign up
                    },
                  );
                }),
                SizedBox(height: size.height * 0.02),

                /// Already account
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("already_have_account".tr, style: AppTextStyles.simpleTextStyle()),
                    GestureDetector(
                      onTap: () => Get.off(() => LoginScreen()),
                      child: Text(
                        "login".tr,
                        style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.primaryColor, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: size.height * 0.02),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
