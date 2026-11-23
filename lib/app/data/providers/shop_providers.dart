import 'dart:developer';

import 'package:get/get.dart';

import '../../../main.dart';
import '../api_confiq.dart';
import '../models/shop_model.dart';

class ShopProvider extends GetConnect {
  final Map<String, String> headerData = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'Authorization': 'Bearer ${pref.getString('user_token')}',
  };

  Future<List<ShopModel>> getAllShopList(int marketId) async {
    try {
      String getUrl = "${ApiConfig.baseUrl}admin/shop/$marketId/index";
      // print(getUrl);
      Response response = await get(getUrl, headers: headerData);
      log(response.body.toString());
      return shopModelFromJson(response.body["shops"]);
    } catch (exception) {
      print('$exception');
      return [];
    }
  }

  Future<bool> createNewShop({required Map<String, dynamic> marketMap, required String id}) async {
    print(marketMap);
    try {
      String getUrl = "${ApiConfig.addShop}$id/store";
      print('api call');
      Response response = await post(getUrl, marketMap, headers: headerData);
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

  Future<bool> updateRentAmountShop({required Map<String, dynamic> updateData}) async {
    try {
      String getUrl = ApiConfig.updateShopRent;
      Response response = await post(getUrl, updateData, headers: headerData);
      log(response.body.toString());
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

  Future<bool> updateShop({required Map<String, dynamic> shopMap, required String id}) async {
    print(shopMap);
    try {
      String getUrl = "${ApiConfig.baseUrl}admin/shop/$id/edit";
      print('api call');
      Response response = await post(getUrl, shopMap, headers: headerData);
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
