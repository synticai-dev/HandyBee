import 'dart:convert';

import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_constant.dart';
import 'package:handy_bee_app/controllers/utills/my_shared_preference.dart';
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
import 'package:handy_bee_app/view/screens/bottom_nav_screen.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class AuthApis {
  AuthContollers authContollers = Get.find();
  Future<bool> userSignupMethod({required String fullName, required String phoneNumber, required String userEmail, required String password, required String city}) async {
    final url = Uri.parse("$baseUrl$signupEp");
    final headers = {"Content-Type": "application/json"};
    final encodedBody = jsonEncode({"name": fullName, "phone": phoneNumber, "email": userEmail, "password": password, "city": city});
    final response = await http.post(url, headers: headers, body: encodedBody);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      await MySharedPreferences.setString(token, decodedBody['data']['token']);

      var tokeen = await MySharedPreferences.getString(token);
      print('token= ${tokeen}');

      // await MySharedPreferences.setBool('isLoggedIn', true);

      // isSendOtp ? showSuccessSnackbar("Opt send successfully") :
      showSuccessSnackbar(decodedBody['message']);
      return true;
    } else {
      print('other response code');

      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      print(decodedBody);

      showErrorSnackbar("${decodedBody["message"]}");
      return false;
    }
  }

  Future<bool> technicianRegisterMethod({required String fullName, required String phoneNumber, required String skillId, required String categoryId, required String address}) async {
    var tokenn = MySharedPreferences.getString(token);

    final url = Uri.parse("$baseUrl$registerTechnician");
    final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};
    final encodedBody = jsonEncode({"name": fullName, "phone": phoneNumber, "category": categoryId, "skill": skillId, "address": address});
    final response = await http.post(url, headers: headers, body: encodedBody);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      // await MySharedPreferences.setString(token, decodedBody['data']['token']);

      // var tokeen = await MySharedPreferences.getString(token);
      // print('token= ${tokeen}');

      // await MySharedPreferences.setBool('isLoggedIn', true);

      // isSendOtp ? showSuccessSnackbar("Opt send successfully") :
      showSuccessSnackbar(decodedBody['message']);
      return true;
    } else {
      print('other response code');

      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      print(decodedBody);

      showErrorSnackbar("${decodedBody["message"]}");
      return false;
    }
  }

  Future<bool> requestOtpMethod({required String email}) async {
    try {
      final url = Uri.parse("$baseUrl$requestOtpEP");
      var tokenn = MySharedPreferences.getString(token);

      final headers = {"Authorization": "Bearer $tokenn"};

      var body = {"email": email};
      var response = await http.post(body: body, headers: headers, url);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var decodedBody = jsonDecode(response.body);
        print(decodedBody);
        await MySharedPreferences.setString(token, decodedBody['token']);

        return decodedBody["success"];
      } else {
        showErrorSnackbar('Something went wrong');
        return false;
      }
    } catch (e) {
      showErrorSnackbar(e.toString());
      print(e);
      return false;
    }
  }

  Future<bool> verifyOtp({required String otpCode}) async {
    var tokeen = await MySharedPreferences.getString(token);
    final url = Uri.parse("$baseUrl$verifyOtpEp");
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $tokeen", // Include Bearer token here
    };
    final encodedBody = jsonEncode({"otp": otpCode, "token": tokeen});

    final response = await http.post(url, headers: headers, body: encodedBody);

    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showSuccessSnackbar(decodedBody['message']);
      return true;
    } else {
      print('Error status code: ${response.statusCode}');
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody["message"] ?? "An error occurred"}");
      return false;
    }
  }

  Future<bool> loginMethod({required String identifier, required String password}) async {
    final url = Uri.parse("$baseUrl$loginEp");
    final headers = {"Content-Type": "application/json"};
    final encodedBody = jsonEncode({"identifier": identifier, "password": password});
    final response = await http.post(url, headers: headers, body: encodedBody);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      print(decodedBody);
      authContollers.isActivate.value = decodedBody["data"]["is_active"] == 0 ? false : true;
      print(authContollers.isActivate.value);
      await MySharedPreferences.setBool('isLoggedIn', true);
      await MySharedPreferences.setString(token, decodedBody['data']['token']);
      var tokenn = await MySharedPreferences.getString(token);

      print('Token is: $tokenn');

      showSuccessSnackbar(decodedBody['message']);
      return true;
      // decodedBody["data"]['two_factor'] == 1
      //     ? "true"
      //     : decodedBody["data"]['two_factor'] == 0
      //     ? "false"
      //     : "";
    } else {
      print('other response code');
      print(response.statusCode);

      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody["message"]}");
      return false;
    }
  }

  Future<bool> forgotPasswordMethod({required String password}) async {
    final url = Uri.parse("$baseUrl$forgetPassword");
    var tokeen = MySharedPreferences.getString(token);

    final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokeen"};
    final encodedBody = jsonEncode({"new_password": password});
    final response = await http.post(url, headers: headers, body: encodedBody);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      // await MySharedPreferences.setString(token, decodedBody['token']);

      showSuccessSnackbar(decodedBody['message']);
      return decodedBody['success'];
    } else {
      print('other response code');
      print(response.statusCode);

      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody["message"]}");
      return false;
    }
  }

  Future googleCheckDataMethod({required String email}) async {
    try {
      var tokenn = MySharedPreferences.getString(token);

      final url = Uri.parse("$baseUrl$googleCheckDataEp");

      final headers = {"Authorization": "Bearer $tokenn"};

      var body = {"email": email};
      var response = await http.post(body: body, url, headers: headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var decodedBody = jsonDecode(response.body);
        // showSuccessSnackbar(decodedBody["message"]);
        print(decodedBody);
        MySharedPreferences.setString(token, decodedBody["data"]["token"]);

        return decodedBody["user_exists"];
      } else {
        var decodedBody = jsonDecode(response.body);

        showErrorSnackbar('Something went wrong');
        return decodedBody["user_exists"];
      }
    } catch (e) {
      showErrorSnackbar(e.toString());
      print(e);
    }
  }

  Future<bool> verificationDocumentsUploadMethod({required String reportMedia, required String certificateMedia, required String profileMedia, required String idBack, required String idFront}) async {
    var tokenn = await MySharedPreferences.getString(token);

    final url = Uri.parse("$baseUrl$technicianDocumentUpload");
    print('step1');

    final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

    var request = http.MultipartRequest("POST", url);
    request.headers.addAll(headers);

    reportMedia.isEmpty ? null : request.files.add(await http.MultipartFile.fromPath('report_media', reportMedia));
    idBack.isEmpty ? null : request.files.add(await http.MultipartFile.fromPath('id_card_back', idBack));
    idFront.isEmpty ? null : request.files.add(await http.MultipartFile.fromPath('id_card_front', idFront));
    certificateMedia.isEmpty ? null : request.files.add(await http.MultipartFile.fromPath('certificate_media', certificateMedia));
    profileMedia.isEmpty ? null : request.files.add(await http.MultipartFile.fromPath('profile_media', profileMedia));
    print('step2');

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);
    print('step3');

    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showSuccessSnackbar(decodedBody['message']);
      return true;
    } else {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody}");
      print(response.statusCode);

      return false;
    }
  }

  Future getSkillsMethod() async {
    try {
      final url = Uri.parse("$baseUrl$getSkillsEP");

      final headers = {"Content-Type": "application/json"};

      // var body = {"email": email};
      var response = await http.get(url, headers: headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var decodedBody = jsonDecode(response.body);

        print(decodedBody);
        // await MySharedPreferences.setString(token, decodedBody['token']);

        var data = skillsModelFromJson(response.body);
        return data;
      } else {
        var decodedBody = jsonDecode(response.body);

        showErrorSnackbar(decodedBody["message"]);
      }
    } catch (e) {
      showErrorSnackbar(e.toString());
      print(e);
    }
  }

  Future getCategoriesMethod() async {
    try {
      final url = Uri.parse("$baseUrl$getCategoriesEp");

      final headers = {"Content-Type": "application/json"};

      // var body = {"email": email};
      var response = await http.get(url, headers: headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var decodedBody = jsonDecode(response.body);

        print(decodedBody);
        // await MySharedPreferences.setString(token, decodedBody['token']);

        var data = categoriesModelFromJson(response.body);
        return data;
      } else {
        var decodedBody = jsonDecode(response.body);

        showErrorSnackbar(decodedBody["message"]);
      }
    } catch (e) {
      showErrorSnackbar(e.toString());
      print(e);
    }
  }

  Future notificationAlertMethod() async {
    try {
      final url = Uri.parse("$baseUrl$notificationAlertsEp");
      var tokenn = await MySharedPreferences.getString(token);

      final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

      // var body = {"email": email};
      var response = await http.get(url, headers: headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var decodedBody = jsonDecode(response.body);

        print(decodedBody);
        // await MySharedPreferences.setString(token, decodedBody['token']);

        var data = notificationAlertsModelFromJson(response.body);
        return data;
      } else {
        var decodedBody = jsonDecode(response.body);

        showErrorSnackbar(decodedBody["message"]);
      }
    } catch (e) {
      showErrorSnackbar(e.toString());
      print(e);
    }
  }

  Future updateNotificationAlertMethod({required bool wallet, required bool promotion, required bool job}) async {
    try {
      final url = Uri.parse("$baseUrl$updateNotificationAlertsEp");
      var tokenn = await MySharedPreferences.getString(token);

      final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

      var body = jsonEncode({"wallet": wallet, "job": job, "promotion": promotion});
      // var body = {"email": email};
      var response = await http.post(url, headers: headers, body: body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var decodedBody = jsonDecode(response.body);

        print(decodedBody);
        showSuccessSnackbar("Setting updated successfully");
        var data = notificationAlertsModelFromJson(response.body);
        return data;
      } else {
        var decodedBody = jsonDecode(response.body);

        showErrorSnackbar(decodedBody["message"]);
      }
    } catch (e) {
      showErrorSnackbar(e.toString());
      print(e);
    }
  }

  Future getProfileDataController() async {
    try {
      final url = Uri.parse("$baseUrl$getProfileDataEp");
      var tokeen = await MySharedPreferences.getString(token);

      final headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer $tokeen", // Include Bearer token here
      };
      // var body = {"email": email};
      var response = await http.get(url, headers: headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var decodedBody = jsonDecode(response.body);

        print(decodedBody);
        // await MySharedPreferences.setString(token, decodedBody['token']);

        var data = profileModelFromJson(response.body);
        return data;
      } else {
        var decodedBody = jsonDecode(response.body);

        showErrorSnackbar(decodedBody["message"]);
      }
    } catch (e) {
      showErrorSnackbar(e.toString());
      print(e);
    }
  }

  Future getJobsbyCategoriesMethod({required String id}) async {
    try {
      final url = Uri.parse("$baseUrl$categoryJobsEp");

      var tokeen = await MySharedPreferences.getString(token);
      final headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer $tokeen", // Include Bearer token here
      };

      // var body = {"email": email};
      final body = jsonEncode({"category_id": id});

      var response = await http.post(url, headers: headers, body: body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var decodedBody = jsonDecode(response.body);

        print(decodedBody);
        // await MySharedPreferences.setString(token, decodedBody['token']);

        var data = jobByCategoryModelFromJson(response.body);
        return data;
      } else {
        var decodedBody = jsonDecode(response.body);

        // showErrorSnackbar(decodedBody["message"]);
      }
    } catch (e) {
      showErrorSnackbar(e.toString());
      print(e);
    }
  }

  Future jobDetailsMethod({required String id}) async {
    try {
      final url = Uri.parse("$baseUrl$jobDetailsEp");

      var tokeen = await MySharedPreferences.getString(token);
      final headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer $tokeen", // Include Bearer token here
      };

      // var body = {"email": email};
      final body = jsonEncode({"task_id": id});

      var response = await http.post(url, headers: headers, body: body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var decodedBody = jsonDecode(response.body);

        print(decodedBody);
        // await MySharedPreferences.setString(token, decodedBody['token']);

        var data = jobDetailsModelFromJson(response.body);
        // showSuccessSnackbar("done");

        return data;
      } else {
        var decodedBody = jsonDecode(response.body);

        // showErrorSnackbar(decodedBody["message"]);
      }
    } catch (e) {
      showErrorSnackbar(e.toString());
      print(e);
    }
  }

  Future<bool> bookJobMethod({
    required String technicianId,
    required String categoryId,

    required String name,
    required String address,
    required String city,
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
    print("new ${jsonEncode(addOns)}");
    var tokenn = await MySharedPreferences.getString(token);

    final url = Uri.parse("$baseUrl$bookServiceEp");
    print('step1');

    final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

    var request = http.MultipartRequest("POST", url);
    request.headers.addAll(headers);

    categoryId.isEmpty ? null : request.fields['category_id'] = categoryId;

    technicianId.isEmpty ? null : request.fields['technician_id'] = technicianId;
    gender.isEmpty ? null : request.fields['gender'] = gender;

    name.isEmpty ? null : request.fields['name'] = name;
    estimatedTime.isEmpty ? null : request.fields['estimated_time'] = estimatedTime;
    request.fields['is_booking'] = isBooking ? "1" : "0";

    packageId.isEmpty ? null : request.fields['package_id'] = packageId;
    request.fields['address'] = address;
    budget.isEmpty ? null : request.fields['budget'] = budget;
    request.fields['city'] = city;
    description.isEmpty ? null : request.fields['description'] = description;
    request.fields['date'] = date;
    request.fields['start_time'] = startTime;

    if (addOns.isNotEmpty) {
      for (int i = 0; i < addOns.length; i++) {
        request.fields['addon_ids[$i][id]'] = addOns[i]['id'].toString();
        request.fields['addon_ids[$i][quantity]'] = addOns[i]['quantity'].toString();
      }
    }
    vourcherCode.isEmpty ? null : request.fields['voucher_code'] = vourcherCode;

    if (media.isEmpty) {
    } else {
      try {
        for (int i = 0; i < media.length; i++) {
          XFile image = media[i];
          request.files.add(
            await http.MultipartFile.fromPath(
              'media[$i]', // This format is likely what your backend expects
              image.path,
              filename: image.name,
            ),
          );
        }
      } catch (e) {
        showErrorSnackbar("Failed to attach images: $e");
        return false;
      }
    }
    print('step2');

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);
    print('step3');

    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showSuccessSnackbar(decodedBody['message']);
      return true;
    } else {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody}");
      print(response.statusCode);

      return false;
    }
  }

  Future checkVoucherCodeMethod({required String code, required String amount}) async {
    try {
      final url = Uri.parse("$baseUrl$checkVoucherCodeEp");

      var tokeen = await MySharedPreferences.getString(token);
      final headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer $tokeen", // Include Bearer token here
      };

      // var body = {"email": email};
      final body = jsonEncode({"code": code, "amount": amount});

      var response = await http.post(url, headers: headers, body: body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var decodedBody = jsonDecode(response.body);

        print(decodedBody);
        // await MySharedPreferences.setString(token, decodedBody['token']);

        var data = voucherDetailsModelFromJson(response.body);
        showSuccessSnackbar(decodedBody["message"]);

        return data;
      } else {
        var decodedBody = jsonDecode(response.body);

        showErrorSnackbar(decodedBody["message"]);
      }
    } catch (e) {
      showErrorSnackbar(e.toString());
      print(e);
    }
  }

  Future getNotificationMethod() async {
    try {
      final url = Uri.parse("$baseUrl$getNotificationsEp");
      var tokeen = await MySharedPreferences.getString(token);

      final headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer $tokeen", // Include Bearer token here
      };
      // var body = {"email": email};
      var response = await http.get(url, headers: headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var decodedBody = jsonDecode(response.body);

        print(decodedBody);
        // await MySharedPreferences.setString(token, decodedBody['token']);

        var data = notificationModelFromJson(response.body);
        return data;
      } else {
        var decodedBody = jsonDecode(response.body);

        showErrorSnackbar(decodedBody["message"]);
      }
    } catch (e) {
      showErrorSnackbar(e.toString());
      print(e);
    }
  }

  Future sendFcmMethod() async {
    var tokenn = await MySharedPreferences.getString(token);
    final url = Uri.parse("$baseUrl$sendFCMTokenEP");
    print('step1');

    final fcmToken = await FirebaseMessaging.instance.getToken();

    var body = jsonEncode({"token": fcmToken});

    final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

    var response = await http.post(url, headers: headers, body: body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return true;
    } else {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody}");
      print(response.body);

      return false;
    }
  }

  Future GetTechnicianProfileMethod({required String id}) async {
    var tokenn = await MySharedPreferences.getString(token);
    final url = Uri.parse("$baseUrl$getTechnicianProfileEp");
    print('step1');

    var body = jsonEncode({"id": id});

    final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

    var response = await http.post(url, headers: headers, body: body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      var data = technicianProfileModelFromJson(response.body);
      Map<String, dynamic> decodedBody = jsonDecode(response.body);

      return data;
    } else {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("error is ${decodedBody}");
      print(response.body);
    }
  }

  Future<bool> updateTechnicianJobStatusMethod({required String id, required List<XFile> media, required String description, required String status}) async {
    var tokenn = await MySharedPreferences.getString(token);
    final url = Uri.parse("$baseUrl$submitTaskEp");
    print('step1');

    final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

    var request = http.MultipartRequest("POST", url);
    request.headers.addAll(headers);

    request.fields['task_id'] = id;
    if (description.isNotEmpty) {
      request.fields['description'] = description;
    }
    if (status.isNotEmpty) {
      request.fields['status'] = status;
    }

    if (media.isNotEmpty) {
      try {
        for (int i = 0; i < media.length; i++) {
          XFile image = media[i];
          request.files.add(
            await http.MultipartFile.fromPath(
              'media[$i]', // This format is likely what your backend expects
              image.path,
              filename: image.name,
            ),
          );
        }
      } catch (e) {
        showErrorSnackbar("Failed to attach images: $e");
        return false;
      }
    } else {
      showErrorSnackbar("Please select at least one image.");
      return false;
    }
    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);
    print('step3');

    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showSuccessSnackbar(decodedBody['message']);
      return true;
    } else {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody}");
      print(response.statusCode);

      return false;
    }
  }

  Future viewSubmissionMethod({required String id}) async {
    var tokenn = await MySharedPreferences.getString(token);
    final url = Uri.parse("$baseUrl$viewSubmissionEp");
    print('step1');

    var body = jsonEncode({"task_id": id});

    final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

    var response = await http.post(url, headers: headers, body: body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      var data = viewSubmissionModelFromJson(response.body);
      Map<String, dynamic> decodedBody = jsonDecode(response.body);

      return data;
    } else {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody}");
      print(response.body);
    }
  }

  Future getJobsListMethod() async {
    var tokenn = await MySharedPreferences.getString(token);
    final url = Uri.parse("$baseUrl$myJobListEP");
    print('step1');

    final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

    var response = await http.get(url, headers: headers);

    if (response.statusCode == 200 || response.statusCode == 201) {
      var data = jobsListModelFromJson(response.body);
      Map<String, dynamic> decodedBody = jsonDecode(response.body);

      return data;
    } else {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody}");
      print(response.body);
    }
  }

  Future supportScreenMethod() async {
    var tokenn = await MySharedPreferences.getString(token);
    final url = Uri.parse("$baseUrl$supportScreenEp");
    print('step1');

    final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

    var response = await http.get(url, headers: headers);

    if (response.statusCode == 200 || response.statusCode == 201) {
      var data = getSupportModelFromJson(response.body);
      Map<String, dynamic> decodedBody = jsonDecode(response.body);

      return data;
    } else {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody}");
      print(response.body);
    }
  }

  Future closeSupportChatMethod() async {
    var tokenn = await MySharedPreferences.getString(token);
    final url = Uri.parse("$baseUrl$closeSupportChat");
    print('step1');

    final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

    var response = await http.get(url, headers: headers);

    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showSuccessSnackbar("Conversation ended successfully");
      decodedBody["success"] ? Get.off(() => BottomNavScreen()) : null;

      var data = getSupportModelFromJson(response.body);

      return data;
    } else {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody}");
      print(response.body);
    }
  }

  Future sendSupportMessage({required String message, required String media}) async {
    var tokenn = await MySharedPreferences.getString(token);
    final url = Uri.parse("$baseUrl$sendSupportMessageEp");
    print('step1');

    print("media is ${media}");

    print("message is ${message}");

    final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

    var request = http.MultipartRequest("POST", url);
    request.headers.addAll(headers);

    if (message.isNotEmpty) {
      request.fields['message'] = message;
    }

    if (media.isNotEmpty) {
      var file = await http.MultipartFile.fromPath('media', media);
      request.files.add(file);
    }

    print('step2');

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);
    print('step3');

    if (response.statusCode == 200 || response.statusCode == 201) {
      var data = getSupportModelFromJson(response.body);
      Map<String, dynamic> decodedBody = jsonDecode(response.body);

      return data;
    } else {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody}");
      print(response.body);
    }
  }

  Future<bool> approveSubmissionMethod({required String id}) async {
    var tokenn = await MySharedPreferences.getString(token);
    final url = Uri.parse("$baseUrl$approveSubmissionEp");
    print('step1');

    var body = jsonEncode({"id": id});

    final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

    var response = await http.post(url, headers: headers, body: body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);

      showSuccessSnackbar("${decodedBody["message"]}");

      return decodedBody["success"];
    } else {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody}");
      print(response.body);
      return false;
    }
  }

  Future sendSupportRequestMethod({required String media, required String id, required String reason, required String message}) async {
    var tokenn = await MySharedPreferences.getString(token);

    final url = Uri.parse("$baseUrl$sendSupportRequestEp");
    print('step1');

    final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

    var request = http.MultipartRequest("POST", url);
    request.headers.addAll(headers);
    request.fields.addAll({"task_id": id, "reason": reason, "description": message});
    await http.MultipartFile.fromPath('media', media);
    print('step2');

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);
    print('step3');

    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showSuccessSnackbar("Ticket Created Successfully");
      var data = getSupportModelFromJson(response.body);
      return data;
    } else {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody}");
      print(response.statusCode);
    }
  }

  Future<bool> applyForJobMethod({required String time, required List<XFile> media, required String id, required String amount, required String message}) async {
    var tokenn = await MySharedPreferences.getString(token);

    final url = Uri.parse("$baseUrl$applyJobEp");
    print('step1');

    final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

    var request = http.MultipartRequest("POST", url);
    request.headers.addAll(headers);
    request.fields.addAll({"task_id": id, "budget": amount, "description": message, "time": time});
    if (media.isNotEmpty) {
      try {
        for (int i = 0; i < media.length; i++) {
          XFile image = media[i];
          request.files.add(
            await http.MultipartFile.fromPath(
              'media[$i]', // This format is likely what your backend expects
              image.path,
              filename: image.name,
            ),
          );
        }
      } catch (e) {
        showErrorSnackbar("Failed to attach images: $e");
        return false;
      }
    } else {
      showErrorSnackbar("Please select at least one image.");
      return false;
    }
    print('step2');

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);
    print('step3');

    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showSuccessSnackbar(decodedBody["message"]);
      return decodedBody["success"];
    } else {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody}");
      print(response.statusCode);

      return false;
    }
  }

  // Future<bool> applyForJobMethod({required String time, required String media, required String id, required String amount, required String message}) async {
  //   var tokenn = await MySharedPreferences.getString(token);
  //   final url = Uri.parse("$baseUrl$applyJobEp");
  //   print('step1');

  //   var body = jsonEncode({"task_id": id, "budget": amount, "description": message});

  //   final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

  //   var response = await http.post(url, headers: headers, body: body);

  //   if (response.statusCode == 200 || response.statusCode == 201) {
  //     var data = viewSubmissionModelFromJson(response.body);
  //     Map<String, dynamic> decodedBody = jsonDecode(response.body);
  //     showSuccessSnackbar(decodedBody["message"]);
  //     return decodedBody["success"];
  //   } else {
  //     Map<String, dynamic> decodedBody = jsonDecode(response.body);
  //     showErrorSnackbar("${decodedBody}");
  //     print(response.body);
  //     return false;
  //   }
  // }

  Future showBiddingListMethod({required String id}) async {
    var tokenn = await MySharedPreferences.getString(token);
    final url = Uri.parse("$baseUrl$biddingListEp");
    print('step1');

    var body = jsonEncode({"task_id": id});

    final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

    var response = await http.post(url, headers: headers, body: body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      var data = biddingListModelFromJson(response.body);
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      return data;
    } else {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody}");
      print(response.body);
    }
  }

  Future<bool> acceptBidMethod({required String id}) async {
    var tokenn = await MySharedPreferences.getString(token);
    final url = Uri.parse("$baseUrl$acceptBidEp");
    print('step1');

    var body = jsonEncode({"bid_id": id});

    final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

    var response = await http.post(url, headers: headers, body: body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showSuccessSnackbar(decodedBody["message"]);

      return decodedBody["success"];
    } else {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody["message"]}");
      print(response.body);
    }
    return false;
  }

  Future<bool> applyForBroadcastJob({required String id}) async {
    var tokenn = await MySharedPreferences.getString(token);
    final url = Uri.parse("$baseUrl$applyBroadcastJobEp");
    print('step1');

    var body = jsonEncode({"task_id": id});

    final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

    var response = await http.post(url, headers: headers, body: body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showSuccessSnackbar(decodedBody["message"]);

      return decodedBody["success"];
    } else {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody["message"]}");
      print(response.body);
    }
    return false;
  }

  Future<bool> changeLanguage({required String language}) async {
    var tokenn = await MySharedPreferences.getString(token);
    final url = Uri.parse("$baseUrl$changeLanguageEp");
    print('step1');

    var body = jsonEncode({"language": language});

    final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

    var response = await http.post(url, headers: headers, body: body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showSuccessSnackbar(decodedBody["message"]);

      return decodedBody["success"];
    } else {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody["message"]}");
      print(response.body);
    }
    return false;
  }

  Future getClientJobsMethod() async {
    try {
      final url = Uri.parse("$baseUrl$getClientJobsEp");
      var tokeen = await MySharedPreferences.getString(token);

      final headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer $tokeen", // Include Bearer token here
      };
      // var body = {"email": email};
      var response = await http.get(url, headers: headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var decodedBody = jsonDecode(response.body);

        print(decodedBody);
        // await MySharedPreferences.setString(token, decodedBody['token']);

        var data = clientJobsModelFromJson(response.body);
        return data;
      } else {
        var decodedBody = jsonDecode(response.body);

        showErrorSnackbar(decodedBody["message"]);
      }
    } catch (e) {
      showErrorSnackbar(e.toString());
      print(e);
    }
  }

  Future getBroadcastJobsMethod() async {
    try {
      final url = Uri.parse("$baseUrl$getBroadcastJobsEp");
      var tokeen = await MySharedPreferences.getString(token);

      final headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer $tokeen", // Include Bearer token here
      };
      // var body = {"email": email};
      var response = await http.get(url, headers: headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var decodedBody = jsonDecode(response.body);

        print(decodedBody);
        // await MySharedPreferences.setString(token, decodedBody['token']);

        var data = getBroadcastJobModelFromJson(response.body);
        return data;
      } else {
        var decodedBody = jsonDecode(response.body);

        showErrorSnackbar(decodedBody["message"]);
      }
    } catch (e) {
      showErrorSnackbar(e.toString());
      print(e);
    }
  }

  Future getTechnicianDashBoardMethod() async {
    try {
      final url = Uri.parse("$baseUrl$getTechnicianDashBoardEp");
      var tokeen = await MySharedPreferences.getString(token);

      final headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer $tokeen", // Include Bearer token here
      };
      // var body = {"email": email};
      var response = await http.get(url, headers: headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var decodedBody = jsonDecode(response.body);

        print(decodedBody);
        // await MySharedPreferences.setString(token, decodedBody['token']);

        var data = technicianDashBoardModelFromJson(response.body);
        return data;
      } else {
        var decodedBody = jsonDecode(response.body);

        showErrorSnackbar(decodedBody["message"]);
      }
    } catch (e) {
      showErrorSnackbar(e.toString());
      print(e);
    }
  }

  Future<bool> logoutMethod() async {
    try {
      final url = Uri.parse("$baseUrl$logoutEp");
      var tokeen = await MySharedPreferences.getString(token);

      final headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer $tokeen", // Include Bearer token here
      };
      // var body = {"email": email};
      var response = await http.get(url, headers: headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var decodedBody = jsonDecode(response.body);

        print(decodedBody);
        // await MySharedPreferences.setString(token, decodedBody['token']);

        bool data = decodedBody["success"];
        if (data) {
          await MySharedPreferences.setString(token, "");
        }
        return data;
      } else {
        var decodedBody = jsonDecode(response.body);

        showErrorSnackbar(decodedBody["message"]);
        return false;
      }
    } catch (e) {
      showErrorSnackbar(e.toString());
      print(e);
      return false;
    }
  }

  Future<bool> changeTechnicianStatusMethod() async {
    try {
      final url = Uri.parse("$baseUrl$changeTechnicianStatus");
      var tokeen = await MySharedPreferences.getString(token);

      final headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer $tokeen", // Include Bearer token here
      };
      // var body = {"email": email};
      var response = await http.get(url, headers: headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var decodedBody = jsonDecode(response.body);

        print(decodedBody);
        // await MySharedPreferences.setString(token, decodedBody['token']);

        return decodedBody["success"];
      } else {
        var decodedBody = jsonDecode(response.body);

        showErrorSnackbar(decodedBody["message"]);
        return false;
      }
    } catch (e) {
      showErrorSnackbar(e.toString());
      print(e);
      return false;
    }
  }

  Future getChatContactsMethod() async {
    try {
      var tokenn = MySharedPreferences.getString(token);

      final url = Uri.parse("$baseUrl$getChatContactsEp");

      final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

      var response = await http.get(url, headers: headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var decodedBody = jsonDecode(response.body);
        print(decodedBody);
        var data = getChatContactsModelFromJson(response.body);
        print(data);

        return data;
      } else {
        var decodedBody = jsonDecode(response.body);

        print(decodedBody);
        print(decodedBody);
        showErrorSnackbar('Something went wrong');

        return false;
      }
    } catch (e) {
      showErrorSnackbar(e.toString());
      print(e);
      return false;
    }
  }

  Future<bool> sendMessageMethod({required String receiverId, required String message, required String chatMedia}) async {
    var tokenn = MySharedPreferences.getString(token);

    final url = Uri.parse("$baseUrl$sendMessageEp");
    print('step1');

    final receiverStatusSnap = await FirebaseDatabase.instance.ref("user_status").child(receiverId).child("is_online").get();

    bool isReceiverOnline = receiverStatusSnap.value == true;
    final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

    var request = http.MultipartRequest("POST", url);
    request.headers.addAll(headers);

    print("is ONLINE: ${isReceiverOnline}");
    chatMedia.isEmpty ? null : request.files.add(await http.MultipartFile.fromPath('media', chatMedia));
    message.isEmpty ? null : request.fields['message'] = message;
    request.fields["delivered"] = isReceiverOnline == true ? "1" : "0";
    receiverId.isEmpty ? null : request.fields['user_id'] = receiverId;

    print('step2');

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);
    print('step3');

    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      authContollers.chatIdFromSendMessage.value = decodedBody['data']['chat_id'].toString();

      print("send message Response: ${decodedBody}");
      return true;
    } else {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody}");
      print(response.statusCode);

      return false;
    }
  }

  Future<bool> rateJobMethod({required String taskId, required String rating, required String review, required List<XFile> media}) async {
    var tokenn = await MySharedPreferences.getString(token);

    final url = Uri.parse("$baseUrl$ratingEp");
    print('step1');

    final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

    var request = http.MultipartRequest("POST", url);
    request.headers.addAll(headers);

    taskId.isEmpty ? null : request.fields['task_id'] = taskId;
    rating.isEmpty ? null : request.fields['rating'] = rating;
    request.fields['review'] = review;

    if (media.isNotEmpty) {
      try {
        for (int i = 0; i < media.length; i++) {
          XFile image = media[i];
          request.files.add(
            await http.MultipartFile.fromPath(
              'media[$i]', // This format is likely what your backend expects
              image.path,
              filename: image.name,
            ),
          );
        }
      } catch (e) {
        showErrorSnackbar("Failed to attach images: $e");
        return false;
      }
    } else {
      showErrorSnackbar("Please select at least one image.");
      return false;
    }

    print('step2');

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);
    print('step3');

    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      Get.back();

      showSuccessSnackbar(decodedBody['message']);

      return true;
    } else {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody}");
      print(response.statusCode);

      return false;
    }
  }

  Future<bool> deactivateAccountMethod() async {
    try {
      var tokenn = MySharedPreferences.getString(token);

      final url = Uri.parse("$baseUrl$decativateAccountEp");

      final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

      var response = await http.get(url, headers: headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var decodedBody = jsonDecode(response.body);
        print(decodedBody);
        bool data = decodedBody["success"];
        showSuccessSnackbar(decodedBody["message"]);
        if (data) {
          await MySharedPreferences.setString(token, "");
        }
        return data;
      } else {
        var decodedBody = jsonDecode(response.body);

        print(decodedBody);
        print(decodedBody);
        showErrorSnackbar('Something went wrong');

        return false;
      }
    } catch (e) {
      showErrorSnackbar(e.toString());
      print(e);
      return false;
    }
  }

  Future<bool> reactivateAccountMethod() async {
    try {
      var tokenn = MySharedPreferences.getString(token);

      final url = Uri.parse("$baseUrl$recativateAccountEp");

      final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

      var response = await http.get(url, headers: headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var decodedBody = jsonDecode(response.body);
        print(decodedBody);
        bool data = decodedBody["success"];
        showSuccessSnackbar(decodedBody["message"]);

        return data;
      } else {
        var decodedBody = jsonDecode(response.body);

        print(decodedBody);
        showErrorSnackbar('Something went wrong');

        return false;
      }
    } catch (e) {
      showErrorSnackbar(e.toString());
      print(e);
      return false;
    }
  }

  Future<bool> deleteAccountMethod() async {
    try {
      var tokenn = MySharedPreferences.getString(token);

      final url = Uri.parse("$baseUrl$deleteAccountEp");

      final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

      var response = await http.get(url, headers: headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var decodedBody = jsonDecode(response.body);
        print(decodedBody);
        bool data = decodedBody["success"];
        showSuccessSnackbar(decodedBody["message"]);
        if (data) {
          await MySharedPreferences.setString(token, "");
        }

        return data;
      } else {
        var decodedBody = jsonDecode(response.body);

        print(decodedBody);
        print(decodedBody);
        showErrorSnackbar('Something went wrong');

        return false;
      }
    } catch (e) {
      showErrorSnackbar(e.toString());
      print(e);
      return false;
    }
  }

  Future viewBidsBroadcastJobsMethod({required String id}) async {
    try {
      final url = Uri.parse("$baseUrl$broadcastBidEp");
      var tokenn = await MySharedPreferences.getString(token);

      final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

      var body = jsonEncode({"id": id});
      // var body = {"email": email};
      var response = await http.post(url, headers: headers, body: body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var decodedBody = jsonDecode(response.body);

        print(decodedBody);
        var data = viewBroadcastJobBidModelFromJson(response.body);
        return data;
      } else {
        var decodedBody = jsonDecode(response.body);

        // showErrorSnackbar(decodedBody["message"]);
      }
    } catch (e) {
      showErrorSnackbar(e.toString());
      print(e);
    }
  }

  Future<bool> broadcastAcceptRejectBid({required String id, required String status}) async {
    try {
      final url = Uri.parse("$baseUrl$acceptRejectBroadcastApi");
      var tokenn = await MySharedPreferences.getString(token);

      final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

      var body = jsonEncode({"id": id, "status": status});
      // var body = {"email": email};
      var response = await http.post(url, headers: headers, body: body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var decodedBody = jsonDecode(response.body);
        showSuccessSnackbar(decodedBody["message"]);

        return decodedBody["success"];
      } else {
        var decodedBody = jsonDecode(response.body);

        showErrorSnackbar(decodedBody["message"]);
        return false;
      }
    } catch (e) {
      showErrorSnackbar(e.toString());
      print(e);
      return false;
    }
  }

  Future updateUserProfileMethod({required String name, required String media, required String phone, required String city}) async {
    var tokenn = await MySharedPreferences.getString(token);
    final url = Uri.parse("$baseUrl$updateUserProfileEp");
    print('step1');

    final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

    var request = http.MultipartRequest("POST", url);
    request.headers.addAll(headers);

    request.fields['name'] = name;
    if (phone.isNotEmpty) {
      request.fields['phone'] = phone;
    }
    if (city.isNotEmpty) {
      request.fields['city'] = city;
    }

    media.isEmpty ? null : request.files.add(await http.MultipartFile.fromPath('media', media));

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);
    print('step3');

    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showSuccessSnackbar(decodedBody['message']);
      var data = profileModelFromJson(response.body);
      return data;
    } else {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody}");
      print(response.statusCode);
    }
  }

  Future updateTechnicianProfileMethod({required String name, required String media, required String phone, required String city, required String description}) async {
    var tokenn = await MySharedPreferences.getString(token);
    final url = Uri.parse("$baseUrl$updateTechnicianProfileEp");
    print('step1');

    final headers = {"Content-Type": "application/json", "Authorization": "Bearer $tokenn"};

    var request = http.MultipartRequest("POST", url);
    request.headers.addAll(headers);

    request.fields['name'] = name;

    request.fields['phone'] = phone;
    request.fields['address'] = city;
    if (description.isNotEmpty) {
      request.fields['description'] = description;
    }

    media.isEmpty ? null : request.files.add(await http.MultipartFile.fromPath('media', media));

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);
    print('step3');

    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showSuccessSnackbar(decodedBody['message']);
      var data = technicianDashBoardModelFromJson(response.body);
      return data;
    } else {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody}");
      print(response.statusCode);
    }
  }
}
