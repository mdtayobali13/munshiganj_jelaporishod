import 'dart:developer';

import 'package:get/get.dart';
import 'package:market_app/app/data/models/district_model.dart';
import 'package:market_app/app/data/models/division_model.dart';
import 'package:market_app/app/data/models/info_model.dart';
import 'package:market_app/app/data/models/subdistrict_model.dart';
import '../../../main.dart';
import '../api_confiq.dart';
import '../models/admin_dashboard_model.dart';
import '../models/contract_model.dart';
import '../models/market_model.dart';
import '../models/officer_model.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/shop_model.dart';

mixin CommonProvider {
  final client = http.Client();

  late Map<String, String> headerData = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'Authorization': 'Bearer ${pref.getString('user_token')}',
  };

  Future<List<DivisionModel>> getAllDivisions() async {
    try {
      String getUrl = ApiConfig.division;
      var response = await client.get(Uri.parse(getUrl), headers: headerData);
      var data = jsonDecode(response.body);
      if (response.statusCode == 200 && data["status"]) {
        return divisionModelFromJson(data["divisions"]);
      }
    } catch (exception) {
      print('$exception');
    }
    return [];
  }

  Future<List<DistrictModel>> getAllDistricts({required String id}) async {
    try {
      String getUrl = ApiConfig.district + id;
      var response = await client.get(Uri.parse(getUrl), headers: headerData);
      var data = jsonDecode(response.body);
      if (response.statusCode == 200 && data["status"]) {
        return districtModelFromJson(data["districts"]);
      }
    } catch (exception) {
      print('$exception');
    }
    return [];
  }

  Future<List<SubDistrictModel>> getAllSubDistricts({required String id}) async {
    try {
      String getUrl = ApiConfig.subDistrict + id;
      var response = await client.get(Uri.parse(getUrl), headers: headerData);
      var data = jsonDecode(response.body);
      if (response.statusCode == 200 && data["status"]) {
        return subDistrictModelFromJson(data["subDistricts"]);
      }
    } catch (exception) {
      print('$exception');
    }
    return [];
  }

  Future<List<MarketModel>> getMarketList() async {
    try {
      String getUrl = ApiConfig.allMarketDashboard;
      var response = await client.get(Uri.parse(getUrl), headers: headerData);
      var data = jsonDecode(response.body);
      return marketModelFromJson(data["markets"]);
    } catch (exception) {
      print('$exception');
      return [];
    }
  }

  Future<AdminDashboardModel?> getDashboardData() async {
    String getUrl = ApiConfig.dashboardMenue;
    try {
      var response = await client.get(Uri.parse(getUrl), headers: headerData);
      var data = jsonDecode(response.body);
      return AdminDashboardModel.fromJson(data);
    } catch (e) {
      log(e.toString());
      return null;
    }
  }

  Future<AboutUsModel?> getAboutUs() async {
    String getUrl = ApiConfig.commonAboutUs;

    try {
      var response = await client.get(Uri.parse(getUrl), headers: headerData);

      var data = jsonDecode(response.body);
      log(data.toString());
      return AboutUsModel.fromJson(data["data"]);
    } catch (e) {
      log(e.toString());
      return null;
    }
  }

  Future<List<MarketContactDetail>> getContactUs() async {
    String getUrl = ApiConfig.commonContact;
    try {
      var response = await client.get(Uri.parse(getUrl), headers: headerData);
      var data = jsonDecode(response.body);
      return marketContactDetailFromJson(data['data']);
    } catch (e) {
      log(e.toString());
      return [];
    }
  }

  Future<List<MarqueModel>> getAllMarqueCommon() async {
    try {
      String getUrl = ApiConfig.commonMarquee;
      var response = await client.get(Uri.parse(getUrl), headers: headerData);
      List<dynamic> data = jsonDecode(response.body);
      log(data.toString());
      if (response.statusCode == 200) {
        return marqueModelFromJson(data.first['datas']);
      }
    } catch (exception) {
      print('$exception');
    }
    return [];
  }

  Future<List<Officer>> fetchOfficers() async {
    final response = await http
        .get(
          Uri.parse(ApiConfig.commonOfficers),
          headers: const {
            'Accept': 'application/json',
          },
        )
        .timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception('HTTP ${response.statusCode}');
    }

    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! Map<String, dynamic> || decoded['status'] != true) {
      return [];
    }

    final rawList = decoded['data'];
    if (rawList is! List) {
      return [];
    }

    return rawList
        .whereType<Map<String, dynamic>>()
        .map(Officer.fromJson)
        .toList();
  }
}
