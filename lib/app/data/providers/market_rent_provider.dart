import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:market_app/app/data/models/handover_model.dart';
import 'package:market_app/app/data/models/market_setting_model.dart';
import 'package:market_app/app/data/models/monthly_shop_rent_model.dart';

import '../../../main.dart';
import '../api_confiq.dart';
import '../models/handover_info_model.dart';
import '../models/setting_model.dart';

class MarketRentProvider {
  final client = http.Client();

  late Map<String, String> headerData = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'Authorization': 'Bearer ${pref.getString('user_token')}',
  };
  Future<RentResponse?> getMonthlyShopRent({required int number, required bool month}) async {
    try {
      final getUrl =
          Uri.parse("${!month ? ApiConfig.getMonthlyShopRent : ApiConfig.getMonthlyPaymentRequest}?page=$number");
      print("$getUrl");
      var response = await client.get(getUrl, headers: headerData);
      log(response.body);
      var data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return RentResponse.fromJson(data);
      }
    } catch (exception) {
      print('$exception');
    }
    return null;
  }

  Future<List<MonthlyShopRentModel>> getShopRentByUser(String userId) async {
    try {
      final getUrl = Uri.parse("${ApiConfig.getRentShopListByUser}$userId/rent-shop-list-by-user");
      print("$getUrl");
      var response = await client.get(getUrl, headers: headerData);
      print(response.body);
      var data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return monthlyShopRentModelFromJson(data["data"]);
      }
    } catch (exception) {
      print('$exception');
    }
    return [];
  }

  Future<List<User>> getAllUserList() async {
    try {
      final getUrl = Uri.parse(ApiConfig.allMarketUsers);
      var response = await client.get(getUrl, headers: headerData);
      var data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return userallList(data["users"]);
      }
    } catch (exception) {
      print('$exception');
    }
    return [];
  }

  Future<MarketSettingViewModel?> getMarketSettings() async {
    try {
      final getUrl = Uri.parse(ApiConfig.getMarketSetting);
      var response = await client.get(getUrl, headers: headerData);
      var data = jsonDecode(response.body);
      return MarketSettingViewModel.fromJson(data);
    } catch (exception) {
      log('$exception');
      return null;
    }
  }

  Future<bool> updateMarketSettings({required Map<String, dynamic> marketSettingsMap}) async {
    try {
      final postUrl = Uri.parse(ApiConfig.postMarketSettingUpdate);
      print('api call $postUrl');
      var response = await client.post(postUrl, body: jsonEncode(marketSettingsMap), headers: headerData);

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

  Future<bool> updateSettings({required Map<String, dynamic> settingsMap}) async {
    try {
      final postUrl = Uri.parse(ApiConfig.postSettingUpdate);
      print('api call $postUrl');
      var response = await client.post(postUrl, body: jsonEncode(settingsMap), headers: headerData);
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

  Future<bool> updateStatus({required String id, required String status}) async {
    try {
      final postUrl = Uri.parse("${ApiConfig.updateRentStatus}status_id=$id&status=$status");

      var response = await client.get(postUrl, headers: headerData);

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
