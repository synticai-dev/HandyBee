import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:handy_bee_app/controllers/utills/app_constant.dart';
import 'package:handy_bee_app/controllers/utills/my_shared_preference.dart';
import 'package:handy_bee_app/controllers/utills/snackbar.dart';
import 'package:handy_bee_app/models/categories_model.dart';
import 'package:handy_bee_app/models/job_details_model.dart';
import 'package:handy_bee_app/models/jobs_by_category_model.dart';
import 'package:handy_bee_app/models/notifications_model.dart';
import 'package:handy_bee_app/models/profile_model.dart';
import 'package:handy_bee_app/models/skills_model.dart';
import 'package:handy_bee_app/models/voucher_details_model.dart';
import 'package:http/http.dart' as http;

class AuthApis {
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

    final url = Uri.parse("$baseUrl$categoryJobsEp");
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
        showSuccessSnackbar("done");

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

  Future<bool> bookJobMethod({required String taskId, required String address, required String city, required String date, required String hours, required String startTime, required List addOns, required String vourcherCode}) async {
    try {
      final url = Uri.parse("$baseUrl$bookServiceEp");

      var tokeen = await MySharedPreferences.getString(token);
      final headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer $tokeen", // Include Bearer token here
      };

      // var body = {"email": email};
      final body = jsonEncode({"task_id": taskId, "address": address, "city": city, "date": date, "start_time": startTime, "hours": hours, vourcherCode == "" ? "100" : "voucher_code": vourcherCode, "addon_ids": addOns});

      var response = await http.post(url, headers: headers, body: body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var decodedBody = jsonDecode(response.body);

        print(decodedBody);
        // await MySharedPreferences.setString(token, decodedBody['token']);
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
}
