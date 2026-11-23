import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:market_app/app/data/models/market_setting_model.dart';
import '../../../main.dart';
import '../api_confiq.dart';
import '../models/setting_model.dart';

class MarketSettingProvider {
  final client = http.Client();

  late Map<String, String> headerData = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'Authorization': 'Bearer ${pref.getString('user_token')}',
  };

  Future<MarketView?> getSettings() async {
    try {
      final getUrl = Uri.parse(ApiConfig.getSetting);
      var response = await client.get(getUrl, headers: headerData);
      log("settings : ${response.body.toString()}");
      var data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return MarketView.fromJson(data);
      }
    } catch (exception) {
      print('$exception');
    }
    return null;
  }

  Future<MarketSettingViewModel?> getMarketSettings() async {
    try {
      final getUrl = Uri.parse(ApiConfig.marketSettings);
      print(getUrl);
      var response = await client.get(getUrl, headers: headerData);
      log("get all settings: ${response.body.toString()}");
      var data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return MarketSettingViewModel.fromJson(data);
      }
    } catch (exception) {
      print('$exception');
    }
    return null;
  }

  Future<MarketSettingViewModel?> getCommonMarketSettings() async {
    try {
      final getUrl = Uri.parse(ApiConfig.commonMarketSettings);
      var response = await client.get(getUrl, headers: headerData);
      //print(getUrl);
      //log("market setting model:${response.body}");
      var data = jsonDecode(response.body);

      return MarketSettingViewModel.fromJson(data);
    } catch (exception) {
      print('$exception');
      return null;
    }
  }

  Future<bool> updateMarketSettings({required Map<String, dynamic> marketSettingsMap}) async {
    try {
      final postUrl = Uri.parse(ApiConfig.postMarketSettingUpdate);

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
    print(settingsMap);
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
}
