import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:market_app/app/data/models/user_profile_model.dart';
import 'package:market_app/main.dart';
import '../api_confiq.dart';
import '../helpers.dart';
import 'package:http/http.dart' as http;

class UserProvider extends GetConnect {
  // final box = GetStorage();
  // @override
  late Map<String, String> headerData = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'Authorization': 'Bearer ${pref.getString('user_token')}',
  };
  void onInit() async {
    httpClient.baseUrl = 'YOUR-API-URL';
  }

  Future<bool> postLogin({required String userName, required String password, required String userType}) async {
    if (await Helpers.checkInternetConnectivity()) {
      try {
        String postUrl = userType == 'customer' ? ApiConfig.userLogin : ApiConfig.adminLogin;
        Map<String, dynamic> bodyJson = {
          "email": userName,
          "password": password,
        };
        var response = await post(postUrl, bodyJson);

        final map = jsonDecode(response.body);
        // print('${response.body}');
        if (response.statusCode == 200 && map["status"]) {
          await pref.setInt('initScreen', 1);
          await pref.setString('user_token', response.body["token"]);
          await pref.setString('user_name', response.body["user"]["name"] ?? "");
          await pref.setString('user_phone', response.body["user"]["phone"] ?? "");
          await pref.setString('user_photo', response.body["user"]["photo"] ?? "");
          await pref.setInt('user_id', response.body["user"]["id"] ?? "");
          //   Helpers.showMessage(title: 'Message', message: 'Login Successfully', duration: 3);
          return true;
        } else {
          print(response.body["message"]);
          //Helpers.showMessage(title: 'Error', message: response.body["message"], bgColor: Colors.redAccent, duration: 4);
          return false;
        }
      } catch (exception) {
        print('$exception');
        return false;
      }
    } else {
      //Get.snackbar('Error', 'No Internet');
      return false;
    }
  }

  Future<void> logout() async {
    try {
      const postUrl = ApiConfig.logout;
      var response = await post(postUrl, {}, headers: headerData);
      print(response.body);
    } catch (e) {
      log(e.toString());
    }
  }

  Future<UserProfile?> getUserProfile() async {
    try {
      String getUrl = ApiConfig.userProfile;
      //  print(getUrl);
      Response response = await get(getUrl, headers: headerData);
      //log("message${response.body}");
      final result = UserProfile.fromJson(response.body["data"]);
      return result;
    } catch (exception) {
      print('$exception');
      return null;
    }
  }

  Future<bool> userProfileAddressUpdate({required Map<String, dynamic> userDataMap}) async {
    print(userDataMap);
    try {
      String getUrl = ApiConfig.userProfile;
      print('api call');
      Response response = await post(getUrl, userDataMap, headers: headerData);

      print(response.body);
      if (response.statusCode == 200) {
        return true;
      } else {
        print(response.statusCode);
        return false;
      }
    } catch (exception) {
      print('$exception');
      return false;
    }
  }

  Future<bool> userProfileUpdate({required Map<String, dynamic> userDataMap}) async {
    print(userDataMap);
    try {
      String getUrl = ApiConfig.userProfile;
      print('api call');
      Response response = await post(getUrl, userDataMap, headers: headerData);
      print(response.body);
      if (response.statusCode == 200) {
        return true;
      } else {
        print(response.statusCode);
        return false;
      }
    } catch (exception) {
      print('$exception');
      return false;
    }
  }
}
