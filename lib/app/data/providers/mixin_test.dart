// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import '../../../main.dart';
// import '../api_confiq.dart';
// import '../models/user_profile_model.dart';
//
// mixin MixinTest {
//   void printdata() {
//     print("working .......... ....... ..... ..mixin  class ............... ...");
//   }
//
//   final client = http.Client();
//
//   late Map<String, String> headerData = {
//     'Content-Type': 'application/json',
//     'Accept': 'application/json',
//     'Authorization': 'Bearer ${pref.getString('user_token')}',
//   };
//   Future<List<UserProfile>> getAllUserList() async {
//     try {
//       var getUrl = Uri.parse(ApiConfig.allMarketUsers);
//       var response = await client.get(getUrl, headers: headerData);
//       print(response.body);
//       var data = jsonDecode(response.body);
//       if (response.statusCode == 200 && data["status"]) {
//         return userModelFromJson(data["users"]);
//       }
//     } catch (exception) {
//       print('$exception');
//     }
//     return [];
//   }
// }
import 'dart:async';
import 'dart:convert';
import 'dart:isolate';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../../../main.dart';
import '../api_confiq.dart';
import '../models/user_profile_model.dart';

mixin MixinTest {
  void printdata() {
    print("working .......... ....... ..... ..mixin  class ............... ...");
  }

  final client = http.Client();

  late Map<String, String> headerData = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'Authorization': 'Bearer ${pref.getString('user_token')}',
  };

  Future<List<UserProfile>> getAllUserList() async {
    print('isolate calling');
    try {
      List<UserProfile> result = await compute(fetchUserList, headerData);
      return result;
    } catch (exception) {
      print('$exception');
    }
    return [];
  }

  Future<List<UserProfile>> fetchUserList(Map<String, String> headers) async {
    try {
      var getUrl = Uri.parse(ApiConfig.allMarketUsers);
      var response = await client.get(getUrl, headers: headers);
      var data = jsonDecode(response.body);
      if (response.statusCode == 200 && data["status"]) {
        return userModelFromJson(data["users"]);
      }
    } catch (exception) {
      print('$exception');
    } finally {
      client.close();
    }
    return [];
  }
}
