import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart';

import '../../../main.dart';
import '../api_confiq.dart';
import '../models/contract_model.dart';

class HomeSettingsProvider {
  final Map<String, String> headerData = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'Authorization': 'Bearer ${pref.getString('user_token')}',
  };
  Future<List<ContractModel>> getAllContract() async {
    try {
      String getUrl = ApiConfig.frontContact;
      var response = await get(Uri.parse(getUrl), headers: headerData);
      print(response.body);
      var data = jsonDecode(response.body);
      log(data.toString());
      if (response.statusCode == 200) {
        return contractModelFromJson(data);
      }
    } catch (exception) {
      print('$exception');
    }
    return [];
  }

  Future<List<MarqueModel>> getAllMarque() async {
    try {
      String getUrl = ApiConfig.frontMarque;
      var response = await get(Uri.parse(getUrl), headers: headerData);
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

  Future<dynamic> createContract(Map<String, dynamic> model) async {
    try {
      String getUrl = "${ApiConfig.frontContact}/store";
      print(getUrl);
      var response = await post(Uri.parse(getUrl), body: json.encode(model), headers: headerData);
      var data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return data;
      }
    } catch (exception) {
      print('$exception');
    }
  }

  Future<dynamic> updateContract(int id, Map<String, dynamic> map) async {
    try {
      String getUrl = "${ApiConfig.frontContact}/$id/edit";
      print(map.toString());
      print(getUrl);
      var response = await post(Uri.parse(getUrl), body: json.encode(map), headers: headerData);
      var data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return data;
      }
    } catch (exception) {
      print('$exception');
    }
  }

  Future<bool> deleteContract(int id) async {
    try {
      String getUrl = "${ApiConfig.frontContact}/$id/delete";
      var response = await delete(Uri.parse(getUrl), headers: headerData);
      var data = jsonDecode(response.body);
      log(data.toString());
      if (response.statusCode == 200 && data["status"]) {
        return true;
      } else {
        return false;
      }
    } catch (exception) {
      print('$exception');
      return false;
    }
  }

  Future<dynamic> createMarque(Map<String, dynamic> model) async {
    try {
      String getUrl = "${ApiConfig.frontMarque}/store";
      print(model.toString());
      print(getUrl);
      var response = await post(Uri.parse(getUrl), body: json.encode(model), headers: headerData);
      var data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return data;
      }
    } catch (exception) {
      print('$exception');
    }
  }

  Future<dynamic> updateMarque(int id, Map<String, dynamic> map) async {
    try {
      String getUrl = "${ApiConfig.frontMarque}/$id/edit";
      var response = await post(Uri.parse(getUrl), body: json.encode(map), headers: headerData);
      var data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return data;
      }
    } catch (exception) {
      print('$exception');
    }
  }

  Future<bool> deleteMarque(int id) async {
    try {
      String getUrl = "${ApiConfig.frontMarque}/$id/delete";
      var response = await delete(Uri.parse(getUrl), headers: headerData);
      var data = jsonDecode(response.body);
      log(data.toString());
      if (response.statusCode == 200 && data["status"]) {
        return true;
      } else {
        return false;
      }
    } catch (exception) {
      print('$exception');
      return false;
    }
  }
}
