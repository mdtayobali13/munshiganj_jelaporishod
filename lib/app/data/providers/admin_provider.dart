import 'dart:developer';

import 'package:get/get.dart';
import 'package:market_app/app/data/api_confiq.dart';
import 'package:market_app/app/data/models/admin_dashboard_model.dart';
import 'package:market_app/app/data/models/market_model.dart';
import 'package:market_app/app/data/models/shop_model.dart';
import 'package:market_app/app/data/providers/local_cashing_db.dart';
import '../../../main.dart';
import '../models/advance_payment_data.dart';
import '../models/handover_info_model.dart';
import '../models/shop_payment_details.dart';
import '../models/user_profile_model.dart';

class AdminProvider extends GetConnect {
  final Map<String, String> headerData = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'Authorization': 'Bearer ${pref.getString('user_token')}',
  };
  // Future<List<MarketModel>> getAllMarketList() async {
  //   try {
  //     String getUrl = ApiConfig.allMarket;
  //     Response response = await get(getUrl, headers: headerData);
  //     if (response.statusCode == 200 && response.body["status"]) {
  //       return marketModelFromJson(response.body["markets"]);
  //     }
  //   } catch (exception) {
  //     print('$exception');
  //   }
  //   return [];
  // }
  Future<List<MarketModel>> getAllMarketList(bool internet) async {
    try {
      print(internet);
      if (internet == true) {
        await LocalCashing().deleteMarketData();
        String getUrl = ApiConfig.allMarket;
        Response response = await get(getUrl, headers: headerData);
        // print(response.body);
        if (response.statusCode == 200 && response.body["status"]) {
          await LocalCashing().storeMarketData(response.body["markets"]);
          return marketModelFromJson(response.body["markets"]);
        }
      } else {
        var response = await LocalCashing().readMarketData();
        // print(response);
        return response != null ? marketModelFromJson(response) : [];
      }
    } catch (exception) {
      print('$exception');
    }
    return [];
  }

  Future<AdvancePaymentData?> getAdvancePaymentData(bool isMake) async {
    try {
      String getUrl = isMake ? ApiConfig.makePayment : ApiConfig.advancePayment;
      Response response = await get(getUrl, headers: headerData);
      return AdvancePaymentData.fromJson(response.body);
    } catch (exception) {
      print('$exception');
      return null;
    }
  }

  Future<ShopPaymentDetails?> shopRentDetailsUserIDAndShpId(int user, int shop) async {
    try {
      String getUrl = "${ApiConfig.shopRentDetailsUser}user_id=$user&shop_id=$shop";
      log(getUrl);
      Response response = await get(getUrl, headers: headerData);
      log(response.body.toString());
      return ShopPaymentDetails.fromJson(response.body);
    } catch (exception) {
      log('$exception');
      return null;
    }
  }

  Future<List<UserProfile>> getAllUserList() async {
    try {
      String getUrl = ApiConfig.allMarketUsers;
      Response response = await get(getUrl, headers: headerData);
      // print(response.body);
      if (response.statusCode == 200 && response.body["status"]) {
        return userModelFromJson(response.body["users"]);
      }
    } catch (exception) {
      print('$exception');
    }
    return [];
  }

  Future<List<User>> getAllUser() async {
    try {
      String getUrl = ApiConfig.allMarketUsers;
      Response response = await get(getUrl, headers: headerData);
      //  print(response.body);
      if (response.statusCode == 200 && response.body["status"]) {
        return userallList(response.body["users"]);
      }
    } catch (exception) {
      print('$exception');
    }
    return [];
  }

  Future<List<ShopModel>> getAllShopList(int marketId) async {
    try {
      String getUrl = "${ApiConfig.baseUrl}admin/shop/$marketId/index";
      print(getUrl);
      Response response = await get(getUrl, headers: headerData);
      log(response.body["shops"].toString());
      if (response.statusCode == 200 && response.body["status"]) {
        return shopModelFromJson(response.body["shops"]);
      }
    } catch (exception) {
      print('$exception');
    }
    return [];
  }

  Future<List<ShopModel>> getAllShopListByUser(int userId) async {
    try {
      String getUrl = "${ApiConfig.baseUrl}admin/get-shop-by-user?user_id=$userId";
      Response response = await get(getUrl, headers: headerData);
      return shopModelFromJson(response.body["data"]);
    } catch (exception) {
      print('$exception');
      return [];
    }
  }

  Future<AdminDashboardModel?> getAdminDashboardData(bool internet) async {
    if (internet) {
      await LocalCashing().deleteDashboardData();
      String getUrl = ApiConfig.adminDashboard;
      //String getUrl = ApiConfig.dashboardMenue;
      Response response = await get(getUrl, headers: headerData);
      // print(response.body);
      if (response.statusCode == 200) {
        await LocalCashing().storeDashboardData(response.body);
        return AdminDashboardModel.fromJson(response.body);
      }
    } else {
      var data = await LocalCashing().readDashboardData();
      //print(data);
      if (data != null) {
        return AdminDashboardModel.fromJson(data);
      }
    }
    return null;
  }

  Future<bool> createNewMarket({required Map<String, dynamic> marketMap}) async {
    //print(marketMap);
    try {
      String getUrl = ApiConfig.addMarkets;
      print('api call');
      Response response = await post(getUrl, marketMap, headers: headerData);

      //print(response.body);
      if (response.statusCode == 200) {
        return true;
      } else {
        // print(response.statusCode);
        return false;
      }
    } catch (exception) {
      print('$exception');
      return false;
    }
  }

  Future<bool> postPayment({required bool type, required Map<String, dynamic> map}) async {
    try {
      log(map.toString());
      String getUrl = type ? ApiConfig.make_payment_store : ApiConfig.advance_payment_store;
      Response response = await post(getUrl, map, headers: headerData);
      log(response.body.toString());
      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } catch (exception) {
      print('$exception');
      return false;
    }
  }

  Future<bool> updateMarket({required Map<String, dynamic> marketMap, required String marketId}) async {
    print(marketMap);
    try {
      String getUrl = "${ApiConfig.allMarket}/$marketId/edit";
      print('api call');
      Response response = await post(getUrl, marketMap, headers: headerData);

      //  print(response.body);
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
