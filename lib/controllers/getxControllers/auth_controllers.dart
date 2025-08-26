import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:handy_bee_app/controllers/apis/auth_apis.dart';
import 'package:handy_bee_app/controllers/utills/snackbar.dart';
import 'package:handy_bee_app/models/categories_model.dart';
import 'package:handy_bee_app/models/skills_model.dart';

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

  Future categoriesController() async {
    try {
      // loginLoading.value = true;
      var data = await AuthApis().getCategoriesMethod();
      categoriesData.value = data;
      print("categories are: ${categoriesData.value?.data?[0].name}");
    } catch (e) {
      showErrorSnackbar("unexpected error occurred :${e.toString()}");
    }
  }
}
