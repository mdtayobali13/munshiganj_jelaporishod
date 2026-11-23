import 'dart:convert';
import 'dart:developer';
import 'package:get/get.dart';
import 'package:market_app/app/data/models/my_shop_models.dart';
import 'package:market_app/app/data/models/shop_details_model.dart';
import 'package:market_app/app/routes/app_pages.dart';
import '../../../main.dart';
import '../api_confiq.dart';
import '../helpers.dart';
import '../models/advance_payment_data.dart';
import '../models/handover_info_model.dart';
import '../models/invoice_model.dart';

class CustomerProvider extends GetConnect {
  final Map<String, String> headerData = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'Authorization': 'Bearer ${pref.getString('user_token')}',
  };

  Future<List<MyShopModel>> getUserShop() async {
    try {
      final Map<String, String> headerData = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer ${pref.getString('user_token')}',
      };
      String getUrl = ApiConfig.userShop;
      Response response = await get(getUrl, headers: headerData);
      // log("shopmodel :${response.body}");
      return myShopFromJson(response.body["data"]);
    } catch (exception) {
      print('festndfg $exception');
      return [];
    }
  }

  Future<ShopDetails?> getShopDetails({required String id}) async {
    String getUrl = "${ApiConfig.baseUrl}user/$id/monthly_rents";
    //log(getUrl);
    try {
      Response response = await get(getUrl, headers: headerData);
      // log("shob details : ${response.body}");
      return ShopDetails.fromJson(response.body);
    } catch (e) {
      log(e.toString());
      return null;
    }
  }

  Future<InvoiceModel?> getInvoiceData(String id) async {
    String getUrl = "${ApiConfig.baseUrl}rent_payment/$id/print";
    print(getUrl);
    Response response = await get(getUrl, headers: headerData);
    log(jsonEncode(response.body));

    if (response.statusCode == 200) {
      return InvoiceModel.fromJson(response.body['data']);
    }
    return null;
  }

  Future<AdvancePaymentData?> getAdvanceData({required String id}) async {
    String getUrl = "${ApiConfig.baseUrl}$id/advance-payment";
    try {
      Response response = await get(getUrl, headers: headerData);
      log("$getUrl : ${response.body.toString()}");
      return AdvancePaymentData.fromJson(response.body);
    } catch (exception) {
      log('$exception');
      return null;
    }
  }

  Future<HandoverInfo?> getHandoverDetails({required String id}) async {
    String getUrl = "${ApiConfig.baseUrl}$id/shop_transfer_request_create";
    print(getUrl);
    Response response = await get(getUrl, headers: headerData);
    if (response.statusCode == 200) {
      return HandoverInfo.fromJson(response.body);
    }
    return null;
  }

  Future<bool> handoverShop({required String shopId, required Map<String, dynamic> bodyData}) async {
    print("id: $shopId");
    print("data: $bodyData");
    String getUrl = "${ApiConfig.baseUrl}$shopId/shop_transfer_request_create";
    Response response = await post(getUrl, bodyData, headers: headerData);
    // print(response.body);
    if (response.statusCode == 200 && response.body['status']) {
      Helpers.showMessage(title: "Success", message: response.body['message'], duration: 3);
      return true;
    } else {
      Helpers.showMessage(title: "Error", message: response.body['message'], duration: 3);
    }
    return false;
  }

  Future<void> paymentRentNagad({required Map<String, dynamic> bodyData}) async {
    String getUrl = ApiConfig.rentPay;
    print(getUrl);
    log("nagad data: $bodyData");
    //log("data: $headerData");
    Response response = await post(getUrl, bodyData, headers: headerData);
    log(response.body.toString());
    if (response.statusCode == 200 && response.body['status']) {
      //
      // Get.to(() => PaymentGateAway(
      //       url: response.body["nagad"]??"",
      //     ));
      Get.toNamed(Routes.PAYMENT, arguments: response.body["nagad"] ?? "");
    } else {}
  }

  Future<bool> paymentRent({required Map<String, dynamic> bodyData}) async {
    print("data: $bodyData");
    String getUrl = ApiConfig.rentPay;
    Response response = await post(getUrl, bodyData, headers: headerData);
    print(response.body);
    if (response.statusCode == 200 && response.body['status']) {
      Helpers.showMessage(title: "Success", message: response.body['message'], duration: 3);
      return true;
    } else {
      Helpers.showMessage(title: "Error", message: response.body['message'], duration: 3);
    }
    return false;
  }

  Future<dynamic> postPayment({required int id, required Map<String, dynamic> map}) async {
    try {
      log(map.toString());
      String getUrl = "${ApiConfig.baseUrl}$id/advance-payment/store";
      print(getUrl);
      Response response = await post(getUrl, map, headers: headerData);
      log(response.body.toString());
      if (response.statusCode == 200) {
        return response.body;
      }
    } catch (exception) {
      print('$exception');
      return "something went to wrong";
    }
  }
}
