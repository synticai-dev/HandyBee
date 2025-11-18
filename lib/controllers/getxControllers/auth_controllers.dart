import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:handy_bee_app/controllers/apis/auth_apis.dart';
import 'package:handy_bee_app/controllers/utills/snackbar.dart';
import 'package:handy_bee_app/models/all_jobs_model.dart';
import 'package:handy_bee_app/models/bidding_list_model.dart';
import 'package:handy_bee_app/models/categories_model.dart';
import 'package:handy_bee_app/models/chat_support_model.dart';
import 'package:handy_bee_app/models/client_jobs_model.dart';
import 'package:handy_bee_app/models/get_broadcast_job_model.dart';
import 'package:handy_bee_app/models/get_chat_contacts_model.dart';
import 'package:handy_bee_app/models/job_details_model.dart';
import 'package:handy_bee_app/models/jobs_by_category_model.dart';
import 'package:handy_bee_app/models/notification_alert_model.dart';
import 'package:handy_bee_app/models/notifications_model.dart';
import 'package:handy_bee_app/models/profile_model.dart';
import 'package:handy_bee_app/models/skills_model.dart';
import 'package:handy_bee_app/models/technician_dashboard_model.dart';
import 'package:handy_bee_app/models/technician_profile_model.dart';
import 'package:handy_bee_app/models/view_broadcast_job_bid_model.dart';
import 'package:handy_bee_app/models/view_submission_model.dart';
import 'package:handy_bee_app/models/voucher_details_model.dart';
import 'package:image_picker/image_picker.dart';

class AuthContollers extends GetxController {
  final DatabaseReference userStatusRef = FirebaseDatabase.instance.ref().child("user_status");

  RxBool isOnline = false.obs;

  void listenToUserOnlineStatus(String uid) {
    final userRef = userStatusRef.child(uid).child("is_online");

    userRef.onValue.listen((event) {
      final online = event.snapshot.value as bool?;
      if (online != null) {
        isOnline.value = online;
      }
    });
  }

  Future<void> setUserOnlineStatus(bool isOnline) async {
    final uid = userProfileData.value?.data?.id.toString();
    if (uid == null) return;

    final userRef = userStatusRef.child(uid);

    if (isOnline) {
      // Set online
      await userRef.update({"is_online": true, "last_seen": DateTime.now().toIso8601String()});

      // Automatically set offline when app disconnects
      userRef.onDisconnect().update({"is_online": false, "last_seen": DateTime.now().toIso8601String()});

      await markUndeliveredMessagesAsDelivered(uid);
    } else {
      // Manual offline call
      await userRef.update({"is_online": false, "last_seen": DateTime.now().toIso8601String()});
    }
  }

  // Future<void> markUndeliveredMessagesAsDelivered(String receiverId) async {
  //   final DatabaseReference chatsRef = FirebaseDatabase.instance.ref().child("chats");

  Future<void> markUndeliveredMessagesAsDelivered(String receiverId) async {
    final DatabaseReference chatsRef = FirebaseDatabase.instance.ref().child("chats");
    final snapshot = await chatsRef.get();

    if (!snapshot.exists) return;

    final chatThreads = snapshot.value;

    // chatThreads can be Map OR List
    if (chatThreads is Map) {
      for (final chatThreadEntry in chatThreads.entries) {
        final thread = chatThreadEntry.value;

        // Thread can be Map OR List
        if (thread is Map) {
          for (final msgEntry in thread.entries) {
            final msg = msgEntry.value;

            if (msg is Map && msg['receiver_id'].toString() == receiverId && msg['is_delivered'] == false) {
              await chatsRef.child(chatThreadEntry.key).child(msgEntry.key).update({"is_delivered": true});
            }
          }
        }
        // If thread is a List
        else if (thread is List) {
          for (int i = 0; i < thread.length; i++) {
            final msg = thread[i];
            if (msg is Map && msg['receiver_id'].toString() == receiverId && msg['is_delivered'] == false) {
              await chatsRef.child(chatThreadEntry.key).child(i.toString()).update({"is_delivered": true});
            }
          }
        }
      }
    }
    // If chats root is a List
    else if (chatThreads is List) {
      for (int threadIndex = 0; threadIndex < chatThreads.length; threadIndex++) {
        final thread = chatThreads[threadIndex];

        if (thread is Map) {
          for (final msgEntry in thread.entries) {
            final msg = msgEntry.value;

            if (msg is Map && msg['receiver_id'].toString() == receiverId && msg['is_delivered'] == false) {
              await chatsRef.child(threadIndex.toString()).child(msgEntry.key).update({"is_delivered": true});
            }
          }
        }
      }
    }
  }

  //   final snapshot = await chatsRef.get();

  //   if (snapshot.exists) {
  //     final chatThreads = Map<String, dynamic>.from(snapshot.value as Map);

  //     for (final chatThreadEntry in chatThreads.entries) {
  //       final messages = Map<String, dynamic>.from(chatThreadEntry.value);

  //       for (final msgEntry in messages.entries) {
  //         final msg = Map<String, dynamic>.from(msgEntry.value);

  //         if (msg['receiver_id'].toString() == receiverId && msg['is_delivered'] == false) {
  //           await chatsRef.child(chatThreadEntry.key).child(msgEntry.key).update({"is_delivered": true});
  //         }
  //       }
  //     }
  //   }
  // }

  RxBool signUpLoading = false.obs;

  RxBool isActivate = true.obs;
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

  RxString supportImagePath = "".obs;

  RxString applyImage = "".obs;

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

  Rxn<NotificationAlertsModel> notificationAlertData = Rxn<NotificationAlertsModel>();
  RxBool notificationAlertLoading = false.obs;

  Future notificationAlertsController() async {
    try {
      notificationAlertLoading.value = true;
      var data = await AuthApis().notificationAlertMethod();
      notificationAlertData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      notificationAlertLoading.value = false;
    } catch (e) {
      notificationAlertLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
    }
  }

  RxBool updateNotificationAlertLoading = false.obs;

  Future<bool> updateNotificationAlertsController({required bool wallet, required bool promotion, required bool job}) async {
    try {
      updateNotificationAlertLoading.value = true;
      var data = await AuthApis().updateNotificationAlertMethod(job: job, promotion: promotion, wallet: wallet);
      notificationAlertData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      updateNotificationAlertLoading.value = false;
      return notificationAlertData.value?.success ?? true;
    } catch (e) {
      updateNotificationAlertLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      return false;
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
      // print(jobDetailsData.value!.data?.task ?? 0);
      jobDetailsIsLoading.value = false;
    } catch (e) {
      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      jobDetailsIsLoading.value = false;
    }
  }

  RxBool bookJobIsLoading = false.obs;

  Future<bool> bookJobController({
    required String technicianId,
    required String categoryId,
    required String address,
    required String city,

    required String name,
    required String date,
    required String packageId,
    required String startTime,
    required List<Map<String, dynamic>> addOns,
    required String vourcherCode,
    required List<XFile> media,
    required String description,
    required String budget,
    required String estimatedTime,
    required String gender,
    required bool isBooking,
  }) async {
    try {
      bookJobIsLoading.value = true;
      // loginLoading.value = true;
      bool data = await AuthApis().bookJobMethod(
        technicianId: technicianId,
        name: name,
        estimatedTime: estimatedTime,
        gender: gender,
        isBooking: isBooking,

        addOns: addOns,
        address: address,
        city: city,
        date: date,
        startTime: startTime,
        categoryId: categoryId,
        vourcherCode: vourcherCode,
        budget: budget,
        description: description,
        media: media,
        packageId: packageId,
      );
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

  Rxn<ProfileModel> userProfileData = Rxn<ProfileModel>();
  RxBool profileDataIsLoading = false.obs;

  Future getUserProfileDataController() async {
    try {
      profileDataIsLoading.value = true;
      var data = await AuthApis().getProfileDataController();
      userProfileData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      profileDataIsLoading.value = false;
    } catch (e) {
      profileDataIsLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
    }
  }

  RxBool userUpdateProfileLoading = false.obs;

  Future<bool> updateUserProfileController({required String name, required String media, required String phone, required String city}) async {
    try {
      userUpdateProfileLoading.value = true;
      var data = await AuthApis().updateUserProfileMethod(city: city, media: media, name: name, phone: phone);
      userProfileData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      userUpdateProfileLoading.value = false;
      return userProfileData.value?.success ?? false;
    } catch (e) {
      userUpdateProfileLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      return false;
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

  RxBool technicianProfileLoading = false.obs;

  Rxn<TechnicianProfileModel> technicianProfileData = Rxn<TechnicianProfileModel>();

  Future getTechnicianProfileController({required String id}) async {
    try {
      technicianProfileLoading.value = true;
      // var data =
      var data = await AuthApis().GetTechnicianProfileMethod(id: id);
      // notificationsData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      technicianProfileData.value = data;
      technicianProfileLoading.value = false;
    } catch (e) {
      technicianProfileLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
    }
  }

  RxBool viewSubmissionLoading = false.obs;

  Rxn<ViewSubmissionModel> viewStatusData = Rxn<ViewSubmissionModel>();

  Future viewSubmissionController({required String id}) async {
    try {
      viewSubmissionLoading.value = true;
      // var data =
      var data = await AuthApis().viewSubmissionMethod(id: id);
      // notificationsData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      viewStatusData.value = data;
      viewSubmissionLoading.value = false;
    } catch (e) {
      viewSubmissionLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
    }
  }

  RxBool getJobsLoading = false.obs;

  Rxn<JobsListModel> getJobsListData = Rxn<JobsListModel>();

  Future getJobsListController() async {
    try {
      getJobsLoading.value = true;
      // var data =
      var data = await AuthApis().getJobsListMethod();
      // notificationsData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      getJobsListData.value = data;
      getJobsLoading.value = false;
    } catch (e) {
      getJobsLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
    }
  }

  RxBool supportScreenLoading = false.obs;

  Rxn<GetSupportModel> supportScreenData = Rxn<GetSupportModel>();

  RxString chatStatus = ''.obs;

  Future supportScreenController() async {
    try {
      supportScreenLoading.value = true;
      // var data =
      var data = await AuthApis().supportScreenMethod();
      // notificationsData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      supportScreenData.value = data;
      chatStatus.value = supportScreenData.value?.status ?? "";
      print('support Screen: ${supportScreenData.value?.status ?? ""}');
      supportScreenLoading.value = false;
    } catch (e) {
      supportScreenLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
    }
  }

  RxBool closeChatLoading = false.obs;

  Future<bool> closeSupportChatController() async {
    try {
      closeChatLoading.value = true;
      // var data =
      var data = await AuthApis().closeSupportChatMethod();
      // notificationsData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      supportScreenData.value = data;
      chatStatus.value = supportScreenData.value?.status ?? "";
      print('support Screen: ${supportScreenData.value?.status ?? ""}');
      closeChatLoading.value = false;
      return supportScreenData.value!.success;
    } catch (e) {
      closeChatLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      return false;
    }
  }

  RxBool sendSupportMessageLoading = false.obs;

  Future sendSupportController({required String message, required String media}) async {
    try {
      sendSupportMessageLoading.value = true;
      // var data =
      var data = await AuthApis().sendSupportMessage(media: media, message: message);
      // notificationsData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      supportScreenData.value = data;
      chatStatus.value = supportScreenData.value?.status ?? "";
      print('support Screen: ${supportScreenData.value?.status ?? ""}');
      sendSupportMessageLoading.value = false;
    } catch (e) {
      sendSupportMessageLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
    }
  }

  RxBool approveSubmissionLoading = false.obs;

  Future<bool> approveSubmissionController({required String id}) async {
    try {
      approveSubmissionLoading.value = true;
      // var data =
      bool data = await AuthApis().approveSubmissionMethod(id: id);
      // notificationsData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      approveSubmissionLoading.value = false;
      return data;
    } catch (e) {
      approveSubmissionLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      return false;
    }
  }

  RxBool updateJobStatusLoading = false.obs;

  Future<bool> updateJobStatusController({required String id, required List<XFile> media, required String description, required String status}) async {
    try {
      updateJobStatusLoading.value = true;
      // var data =
      bool data = await AuthApis().updateTechnicianJobStatusMethod(id: id, description: description, media: media, status: status);
      // notificationsData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      updateJobStatusLoading.value = false;
      return data;
    } catch (e) {
      updateJobStatusLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
    }
    return false;
  }

  RxBool clientJobsLoading = false.obs;

  Rxn<ClientJobsModel> clientJobsData = Rxn<ClientJobsModel>();

  Future getClientJobsController() async {
    try {
      clientJobsLoading.value = true;
      // var data =
      var data = await AuthApis().getClientJobsMethod();
      // notificationsData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      clientJobsData.value = data;
      clientJobsLoading.value = false;
    } catch (e) {
      clientJobsLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
    }
  }

  RxBool applyForJobLoading = false.obs;

  Future<bool> applyForJobController({required String time, required List<XFile> media, required String id, required String amount, required String message}) async {
    try {
      applyForJobLoading.value = true;
      // var data =
      bool data = await AuthApis().applyForJobMethod(media: media, time: time, id: id, amount: amount, message: message);
      // notificationsData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      applyForJobLoading.value = false;
      return data;
    } catch (e) {
      applyForJobLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
    }
    return false;
  }

  RxBool applyForBroadCastJobLoading = false.obs;

  Future<bool> applyForBroadcastJobController({required String id}) async {
    try {
      applyForBroadCastJobLoading.value = true;
      // var data =
      bool data = await AuthApis().applyForBroadcastJob(id: id);
      // notificationsData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      applyForBroadCastJobLoading.value = false;
      return data;
    } catch (e) {
      applyForBroadCastJobLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
    }
    return false;
  }

  Rxn<ViewBroadcastJobBidModel> viewBroadcastBidData = Rxn<ViewBroadcastJobBidModel>();

  RxBool viewBroadcastbidLoading = false.obs;

  Future<bool> viewBroadcastBidController({required String id}) async {
    try {
      viewBroadcastbidLoading.value = true;
      // var data =
      var data = await AuthApis().viewBidsBroadcastJobsMethod(id: id);
      viewBroadcastBidData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      viewBroadcastbidLoading.value = false;
      return viewBroadcastBidData.value?.success ?? true;
    } catch (e) {
      viewBroadcastbidLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
    }
    return false;
  }

  RxBool acceptRejectBroadcastJobLoading = false.obs;

  Future<bool> acceptRejectBroadcastBidController({required String id, required String status}) async {
    try {
      acceptRejectBroadcastJobLoading.value = true;
      // var data =
      bool data = await AuthApis().broadcastAcceptRejectBid(id: id, status: status);
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      acceptRejectBroadcastJobLoading.value = false;
      return data;
    } catch (e) {
      acceptRejectBroadcastJobLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
    }
    return false;
  }

  Rxn<GetBroadcastJobModel> myBroadcastJob = Rxn<GetBroadcastJobModel>();

  RxBool loadingMyBroadcast = false.obs;

  Future<bool> myBroadcastController() async {
    try {
      loadingMyBroadcast.value = true;
      // var data =
      var data = await AuthApis().getBroadcastJobsMethod();
      // notificationsData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      myBroadcastJob.value = data;
      loadingMyBroadcast.value = false;
      return myBroadcastJob.value?.success ?? true;
    } catch (e) {
      loadingMyBroadcast.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
    }
    return false;
  }

  RxBool broadCastJobLoading = false.obs;

  Future<bool> broadcastJobsController() async {
    try {
      broadCastJobLoading.value = true;
      // var data =
      bool data = await AuthApis().getBroadcastJobsMethod();
      // notificationsData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      broadCastJobLoading.value = false;
      return data;
    } catch (e) {
      broadCastJobLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
    }
    return false;
  }

  Rxn<BiddingListModel> biddingListData = Rxn<BiddingListModel>();
  RxBool biddingListLoading = false.obs;

  Future biddingListController({required String id}) async {
    try {
      biddingListLoading.value = true;
      // var data =
      var data = await AuthApis().showBiddingListMethod(id: id);
      // notificationsData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");

      biddingListData.value = data;

      biddingListLoading.value = false;
    } catch (e) {
      biddingListLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
    }
  }

  RxBool changeLanguageLoading = false.obs;

  Future<bool> changeLanguageController({required String language}) async {
    try {
      changeLanguageLoading.value = true;
      // var data =
      bool data = await AuthApis().changeLanguage(language: language);
      // notificationsData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");

      changeLanguageLoading.value = false;
      return data;
    } catch (e) {
      changeLanguageLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      return false;
    }
  }

  RxBool logoutLoading = false.obs;

  Future<bool> logoutController() async {
    try {
      logoutLoading.value = true;
      // var data =
      bool data = await AuthApis().logoutMethod();
      // notificationsData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");

      logoutLoading.value = false;
      return data;
    } catch (e) {
      logoutLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      return false;
    }
  }

  RxBool acceptBidLoading = false.obs;

  Future<bool> acceptBidController({required String id, required int index}) async {
    try {
      acceptBidLoadingMap[index] = true; // set loading for this index
      // var data =
      bool data = await AuthApis().acceptBidMethod(id: id);
      // notificationsData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      acceptBidLoadingMap[index] = false; // set loading for this index

      return data;
    } catch (e) {
      acceptBidLoadingMap[index] = false; // set loading for this index

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      return false;
    }
  }

  var acceptBidLoadingMap = <int, bool>{}.obs;

  RxBool technicianDashboardLoading = false.obs;

  Rxn<TechnicianDashBoardModel> technicianDashboardData = Rxn<TechnicianDashBoardModel>();

  Future technicianDashboardController() async {
    try {
      technicianDashboardLoading.value = true;
      // var data =
      var data = await AuthApis().getTechnicianDashBoardMethod();
      // notificationsData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      technicianDashboardData.value = data;
      technicianDashboardLoading.value = false;
    } catch (e) {
      technicianDashboardLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
    }
  }

  Future<bool> changeTechnicianStatusController() async {
    try {
      // var data =
      bool data = await AuthApis().changeTechnicianStatusMethod();

      return data;
    } catch (e) {
      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      return false;
    }
  }

  Rxn<GetChatContactsModel> chatContactsData = Rxn<GetChatContactsModel>();

  RxBool getContactsLoading = false.obs;
  Future<void> getContactsDataController() async {
    try {
      getContactsLoading.value = true;
      var contactData = await AuthApis().getChatContactsMethod();
      chatContactsData.value = contactData;
      print('chat done');
      getContactsLoading.value = false;
    } catch (e) {
      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      getContactsLoading.value = false;
    }
  }

  RxBool deactivateAccountLoading = false.obs;
  Future<bool> deactivateAccountController() async {
    try {
      deactivateAccountLoading.value = true;
      bool contactData = await AuthApis().deactivateAccountMethod();
      print('chat done');
      deactivateAccountLoading.value = false;
      return contactData;
    } catch (e) {
      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      deactivateAccountLoading.value = false;
      return false;
    }
  }

  RxBool reactivateAccountLoading = false.obs;
  Future<bool> reactivateAccountController() async {
    try {
      reactivateAccountLoading.value = true;
      bool contactData = await AuthApis().reactivateAccountMethod();
      print('chat done');
      reactivateAccountLoading.value = false;
      return contactData;
    } catch (e) {
      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      reactivateAccountLoading.value = false;
      return false;
    }
  }

  RxBool deleteAccountLoading = false.obs;
  Future<bool> deleteAccountController() async {
    try {
      deleteAccountLoading.value = true;
      bool contactData = await AuthApis().deleteAccountMethod();
      print('chat done');
      deleteAccountLoading.value = false;
      return contactData;
    } catch (e) {
      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      deleteAccountLoading.value = false;
      return false;
    }
  }

  RxString chatIdFromSendMessage = ''.obs;

  RxBool messageSendLoading = false.obs;

  Future<void> sendMessageController({required String id, String? media, String? message}) async {
    try {
      messageSendLoading.value = true;
      await AuthApis().sendMessageMethod(chatMedia: media ?? '', message: message ?? "", receiverId: id);
      print('message sent done');
      messageSendLoading.value = false;
    } catch (e) {
      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      messageSendLoading.value = false;
    }
  }

  RxBool technicianUpdateProfileLoading = false.obs;

  Future<bool> technicianUpdateProfileController({required String name, required String media, required String phone, required String city, required String description}) async {
    try {
      technicianUpdateProfileLoading.value = true;
      // var data =
      var data = await AuthApis().updateTechnicianProfileMethod(city: city, description: description, media: media, name: name, phone: phone);
      // notificationsData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      technicianDashboardData.value = data;
      technicianUpdateProfileLoading.value = false;
      return technicianDashboardData.value?.success ?? false;
    } catch (e) {
      technicianUpdateProfileLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      return false;
    }
  }

  RxBool addRatingIsLoading = false.obs;

  Future<bool> addRatingController({required String taskId, required String rating, required String review, required List<XFile> media}) async {
    try {
      addRatingIsLoading.value = true;
      bool rated = await AuthApis().rateJobMethod(media: media, rating: rating, review: review, taskId: taskId);
      print('message sent done');
      addRatingIsLoading.value = false;
      return rated;
    } catch (e) {
      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      addRatingIsLoading.value = false;
      return false;
    }
  }

  RxBool requestChatSupportLoading = false.obs;

  Future<bool> sendSupportRequestController({required String media, required String id, required String reason, required String message}) async {
    try {
      requestChatSupportLoading.value = true;
      var request = await AuthApis().sendSupportRequestMethod(media: media, id: id, message: message, reason: reason);

      supportScreenData.value = request;
      chatStatus.value = supportScreenData.value?.status ?? "";

      requestChatSupportLoading.value = false;
      return supportScreenData.value?.success ?? false;
    } catch (e) {
      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      requestChatSupportLoading.value = false;
      return false;
    }
  }

  final DatabaseReference dbRef = FirebaseDatabase.instance.ref().child("chats");
  RxInt currentUserId = 0.obs;
  RxList<Map<String, dynamic>> messages = <Map<String, dynamic>>[].obs;

  StreamSubscription<DatabaseEvent>? _chatSubscription;

  Future<void> fetchChatMessages({required String chatThreadId}) async {
    // Cancel any old listener first to avoid duplicates
    await _chatSubscription?.cancel();

    _chatSubscription = dbRef.child(chatThreadId).onValue.listen((event) async {
      final rawData = event.snapshot.value as Map<dynamic, dynamic>?;

      if (rawData != null) {
        final fetchedMessages = rawData.entries.map((entry) {
          final msg = Map<String, dynamic>.from(entry.value);

          return {
            "key": entry.key,
            "isSentByMe": msg['sender_id'].toString() == userProfileData.value?.data?.id.toString(),
            "message": msg['message'] ?? '',

            "isOnline": msg['is_online'] ?? false,

            "media": msg['media'] ?? '',
            "media_type": msg['message_type'] ?? 'text',
            "createdAt": msg['created_at'],
            "is_read": msg['is_read'] ?? false,
            "is_delivered": msg['is_delivered'] ?? false,
            "sender_id": msg['sender_id'],
            "receiver_id": msg['receiver_id'],
            "time": msg['created_at'] != null ? msg['created_at'].toString().substring(11, 16) : '',
            "userPic": "assets/images/Ellipse 20.png",
          };
        }).toList();

        fetchedMessages.sort((a, b) => DateTime.parse(a['createdAt']).compareTo(DateTime.parse(b['createdAt'])));

        messages.value = fetchedMessages;

        // ✅ Update delivered messages first
        _updateDeliveredMessages(chatThreadId, fetchedMessages);

        // ✅ Mark as read only if there are unread messages
        final hasUnread = fetchedMessages.any((m) => m['receiver_id'].toString() == userProfileData.value?.data?.id.toString() && m['is_read'] == false);

        if (hasUnread) {
          markMessagesAsRead(chatThreadId);
        }
      } else {
        messages.clear();
      }
    });
  }

  Future<void> _updateDeliveredMessages(String chatThreadId, List<Map<String, dynamic>> messages) async {
    for (var msg in messages) {
      if (msg['receiver_id'].toString() == userProfileData.value?.data?.id.toString() && msg['is_delivered'] == false) {
        await dbRef.child(chatThreadId).child(msg['key']).update({"is_delivered": true});
      }
    }
  }

  Future<void> markMessagesAsRead(String chatThreadId) async {
    final snapshot = await dbRef.child(chatThreadId).get();
    if (snapshot.exists) {
      final messagesMap = Map<String, dynamic>.from(snapshot.value as Map);
      messagesMap.forEach((key, value) {
        if (value['receiver_id'].toString() == userProfileData.value?.data?.id.toString() && value['is_read'] == false) {
          dbRef.child(chatThreadId).child(key).update({"is_read": true});
        }
      });
    }
  }

  final DatabaseReference newdbRef = FirebaseDatabase.instanceFor(app: Firebase.app(), databaseURL: 'https://ar-weather-app-aa15b-default-rtdb.firebaseio.com/').ref();

  RxList<Map<String, dynamic>> categoryData = <Map<String, dynamic>>[].obs;

  fetchCategoryData(String categoryId) {
    print('🔍 Fetching data for categoryId: $categoryId ...');

    newdbRef
        .child("categories")
        .child(categoryId)
        .onValue
        .listen(
          (event) {
            if (event.snapshot.exists && event.snapshot.value != null) {
              final Map data = Map<String, dynamic>.from(event.snapshot.value as Map);
              final List<Map<String, dynamic>> loadedData = [];

              data.forEach((key, value) {
                loadedData.add(Map<String, dynamic>.from(value));
              });

              categoryData.assignAll(loadedData);

              print('✅ Data fetched successfully for categoryId: $categoryId');
              print('📦 Raw Data: ${event.snapshot.value}');
            } else {
              print('⚠️ No data found for categoryId: $categoryId');
              categoryData.clear();
            }
          },
          onError: (error) {
            print('❌ Firebase error while fetching categoryId: $categoryId');
            print(error);
          },
        );
  }

  final DatabaseReference _dbRef = FirebaseDatabase.instance.ref().child('categories');

  RxBool taskExists = false.obs;
  RxBool jobCheckLoading = false.obs;

  StreamSubscription<DatabaseEvent>? listener;

  /// Watch specific category & task in real-time
  watchTaskExistence({required String categoryId, required String taskId}) {
    // Cancel any previous listener
    listener?.cancel();

    jobCheckLoading.value = true;

    final ref = _dbRef.child(categoryId).child(taskId);

    listener = ref.onValue.listen(
      (event) {
        jobCheckLoading.value = false;
        taskExists.value = event.snapshot.exists;
        viewBroadcastBidController(id: (myBroadcastJob.value?.data?.id ?? 0).toString());
        print("Realtime update → task exists: ${event.snapshot.exists}");
      },
      onError: (error) {
        jobCheckLoading.value = false;
        print("Error watching task existence: $error");
      },
    );
  }

  void cancelChatListener() {
    _chatSubscription?.cancel();
  }

  @override
  void onClose() {
    setUserOnlineStatus(false);
    _chatSubscription?.cancel();
    super.onClose();
  }
}
