import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:handy_bee_app/controllers/apis/auth_apis.dart';
import 'package:handy_bee_app/controllers/utills/snackbar.dart';
import 'package:handy_bee_app/models/categories_model.dart';
import 'package:handy_bee_app/models/job_details_model.dart';
import 'package:handy_bee_app/models/jobs_by_category_model.dart';
import 'package:handy_bee_app/models/notifications_model.dart';
import 'package:handy_bee_app/models/profile_model.dart';
import 'package:handy_bee_app/models/skills_model.dart';
import 'package:handy_bee_app/models/voucher_details_model.dart';

class AuthContollers extends GetxController {
  RxBool signUpLoading = false.obs;
  RxBool forgotPasswordLoading = false.obs;
  RxBool changePasswordLoading = false.obs;
  RxBool loginLoading = false.obs;
  RxBool otpCodeLoading = false.obs;

  Future<bool> signUpUserController({required String fullName, required String email, required String password, required String phoneNumber, required String city}) async {
    try {
      signUpLoading.value = true;
      var userSigup = await AuthApis().userSignupMethod(city: city, fullName: fullName, userEmail: email, password: password, phoneNumber: phoneNumber);
      if (userSigup) {
        print('controller signup done');
        signUpLoading.value = false;

        return true;
      }
      signUpLoading.value = false;

      return false;
    } catch (e) {
      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      signUpLoading.value = false;
      return false;
    }
  }

  RxBool technicianIsLoading = false.obs;
  Future<bool> technicianRegisterController({required String fullName, required String phoneNumber, required String skillId, required String categoryId, required String address}) async {
    try {
      technicianIsLoading.value = true;
      var userSigup = await AuthApis().technicianRegisterMethod(address: address, fullName: fullName, categoryId: categoryId, skillId: skillId, phoneNumber: phoneNumber);
      if (userSigup) {
        print('controller signup done');
        technicianIsLoading.value = false;

        return true;
      }
      technicianIsLoading.value = false;

      return false;
    } catch (e) {
      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      technicianIsLoading.value = false;
      return false;
    }
  }

  RxString idCardBack = "".obs;
  RxString postJobImage = "".obs;

  RxString trainingCertificate = "".obs;
  RxString idCardFront = "".obs;
  RxString policeReport = "".obs;
  RxString profilePhoto = "".obs;

  RxString workSubmissionImage = "".obs;

  Future<bool> documentVerificationController({required String reportMedia, required String certificateMedia, required String profileMedia, required String idBack, required String idFront}) async {
    try {
      isDocumentVerificationLoading.value = true;
      bool documentVerfication = await AuthApis().verificationDocumentsUploadMethod(certificateMedia: certificateMedia, profileMedia: profileMedia, reportMedia: reportMedia, idBack: idBack, idFront: idFront);
      if (documentVerfication) {
        print('controller login done');
        isDocumentVerificationLoading.value = false;

        return documentVerfication;
      }
      isDocumentVerificationLoading.value = false;

      return false;
    } catch (e) {
      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      isDocumentVerificationLoading.value = false;
      return false;
    }
  }

  RxBool isDocumentVerificationLoading = false.obs;

  RxBool otpRequestIsLoading = false.obs;

  Future<bool> OtpRequestController({required String email}) async {
    try {
      otpRequestIsLoading.value = true;
      bool isRating = await AuthApis().requestOtpMethod(email: email);
      otpRequestIsLoading.value = false;
      return isRating;
    } catch (e) {
      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      otpRequestIsLoading.value = false;
      return false;
    }
  }

  Future<bool> verifyOtpController({required String otpCode}) async {
    try {
      otpCodeLoading.value = true;
      bool userSigup = await AuthApis().verifyOtp(otpCode: otpCode);
      if (userSigup) {
        print('controller otp done');
        otpCodeLoading.value = false;

        return true;
      }
      otpCodeLoading.value = false;

      return false;
    } catch (e) {
      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      otpCodeLoading.value = false;
      return false;
    }
  }

  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<UserCredential?> signInWithGoogle() async {
    // Create singleton instance
    final GoogleSignIn googleSignIn = GoogleSignIn(scopes: ['email']);

    // Pick an account
    final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
    if (googleUser == null) return null; // user cancelled

    // Get authentication details
    final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

    // Build Firebase credential
    final credential = GoogleAuthProvider.credential(accessToken: googleAuth.accessToken, idToken: googleAuth.idToken);

    // Sign in to Firebase
    return await _auth.signInWithCredential(credential);
  }

  Future<bool> loginController({required String identifier, required String password}) async {
    try {
      loginLoading.value = true;
      bool userSigup = await AuthApis().loginMethod(password: password, identifier: identifier);

      loginLoading.value = false;

      return userSigup;
    } catch (e) {
      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      loginLoading.value = false;
      return false;
    }
  }

  Future<bool> forgotPasswordController({required String password}) async {
    try {
      forgotPasswordLoading.value = true;
      bool userSigup = await AuthApis().forgotPasswordMethod(password: password);
      if (userSigup) {
        print('controller forgotPassword done');
        forgotPasswordLoading.value = false;

        return userSigup;
      }
      forgotPasswordLoading.value = false;

      return false;
    } catch (e) {
      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      forgotPasswordLoading.value = false;
      return false;
    }
  }

  RxBool googleCheckDataLoading = false.obs;
  Future<bool> googleCheckDataController({required String email}) async {
    try {
      googleCheckDataLoading.value = true;
      bool isRating = await AuthApis().googleCheckDataMethod(email: email);
      googleCheckDataLoading.value = false;
      return isRating;
    } catch (e) {
      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      googleCheckDataLoading.value = false;
      return false;
    }
  }

  Rxn<SkillsModel> skillsData = Rxn<SkillsModel>();

  Future skillsController() async {
    try {
      // loginLoading.value = true;
      var data = await AuthApis().getSkillsMethod();
      skillsData.value = data;
      print("skills are: ${skillsData.value?.data?[0].name}");
    } catch (e) {
      showErrorSnackbar("unexpected error occurred :${e.toString()}");
    }
  }

  Rxn<CategoriesModel> categoriesData = Rxn<CategoriesModel>();
  RxBool categoryIsLoading = false.obs;

  Future categoriesController() async {
    try {
      categoryIsLoading.value = true;
      var data = await AuthApis().getCategoriesMethod();
      categoriesData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      categoryIsLoading.value = false;
    } catch (e) {
      categoryIsLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
    }
  }

  Rxn<JobByCategoryModel> jobsByCategoryData = Rxn<JobByCategoryModel>();

  RxBool jobsByCategoryIsLoading = false.obs;

  Future jobsByCategoryController({required String id}) async {
    try {
      jobsByCategoryIsLoading.value = true;
      // loginLoading.value = true;
      var data = await AuthApis().getJobsbyCategoriesMethod(id: id);
      jobsByCategoryData.value = data;
      print("categories are: ${categoriesData.value?.data?[0].name}");
      jobsByCategoryIsLoading.value = false;
    } catch (e) {
      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      jobsByCategoryIsLoading.value = false;
    }
  }

  Rxn<JobDetailsModel> jobDetailsData = Rxn<JobDetailsModel>();

  RxBool jobDetailsIsLoading = false.obs;

  Future jobDetailsController({required String id}) async {
    try {
      jobDetailsIsLoading.value = true;
      // loginLoading.value = true;
      var data = await AuthApis().jobDetailsMethod(id: id);
      jobDetailsData.value = data;
      print(jobDetailsData.value!.data?.task ?? 0);
      jobDetailsIsLoading.value = false;
    } catch (e) {
      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      jobDetailsIsLoading.value = false;
    }
  }

  RxBool bookJobIsLoading = false.obs;

  Future<bool> bookJobController({required String taskId, required String address, required String city, required String date, required String hours, required String startTime, required List addOns, required String vourcherCode}) async {
    try {
      bookJobIsLoading.value = true;
      // loginLoading.value = true;
      bool data = await AuthApis().bookJobMethod(addOns: addOns, address: address, city: city, date: date, hours: hours, startTime: startTime, taskId: taskId, vourcherCode: vourcherCode);
      bookJobIsLoading.value = false;
      return data;
    } catch (e) {
      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      bookJobIsLoading.value = false;
      return false;
    }
  }

  Rxn<VoucherDetailsModel> voucherDetailsData = Rxn<VoucherDetailsModel>();
  RxBool voucherDetailsIsLoading = false.obs;

  Future voucherDetailsController({required String code, required String amount}) async {
    try {
      voucherDetailsIsLoading.value = true;
      var data = await AuthApis().checkVoucherCodeMethod(code: code, amount: amount);
      voucherDetailsData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      voucherDetailsIsLoading.value = false;
    } catch (e) {
      voucherDetailsIsLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
    }
  }

  Rxn<ProfileModel> profileData = Rxn<ProfileModel>();
  RxBool profileDataIsLoading = false.obs;

  Future getProfileDataController() async {
    try {
      profileDataIsLoading.value = true;
      var data = await AuthApis().getProfileDataController();
      profileData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      profileDataIsLoading.value = false;
    } catch (e) {
      profileDataIsLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
    }
  }

  Rxn<NotificationModel> notificationsData = Rxn<NotificationModel>();
  RxBool notificationsIsLoading = false.obs;

  Future getNotificationsController() async {
    try {
      notificationsIsLoading.value = true;
      var data = await AuthApis().getNotificationMethod();
      notificationsData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      notificationsIsLoading.value = false;
    } catch (e) {
      notificationsIsLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
    }
  }
}
