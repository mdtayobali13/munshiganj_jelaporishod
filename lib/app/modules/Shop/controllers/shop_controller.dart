import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:market_app/app/data/providers/shop_providers.dart';
import '../../../data/helpers.dart';
import '../../../data/models/shop_model.dart';

class ShopController extends GetxController {
  final count = 0.obs;
  RxBool isLoading = true.obs;

  final shopNameController = TextEditingController();
  final shopNumberController = TextEditingController();
  final shopDescriptionController = TextEditingController();
  final shopRemarkController = TextEditingController();
  final rentIncrementYearPerController = TextEditingController();
  final shopAdvanceController = TextEditingController();
  final rentAmountController = TextEditingController();
  final totalVolumeController = TextEditingController();
  final shopLengthController = TextEditingController();
  final shopFloorController = TextEditingController();
  final shopWidthController = TextEditingController();
  final shopTaxController = TextEditingController();
  final shopVatController = TextEditingController();
  RxString rentType = "Monthly".obs; //Yearly
  RxString allowtmentStart = DateFormat('yyyy-MM-dd').format(DateTime.now()).obs;
  RxString allowtmentEnd = DateFormat('yyyy-MM-dd').format(DateTime.now()).obs;

  //Yes/No
  RxString isUnderGround = "".obs;
  RxString isAllotment = "".obs;
  RxString isParking = "".obs;
  // RxString? incrementYears;

  RxString isActive = "Yes".obs;

  final _allShopList = <ShopModel>[].obs;
  List<ShopModel> get allShopList => _allShopList;
  RxString addedDate = "".obs;
  String marketId = "";
  late ShopProvider shopProvider;

  @override
  void onInit() async {
    super.onInit();
    shopProvider = ShopProvider();
    marketId = Get.arguments.toString();
    await getAllShopData(Get.arguments);

  }


  Future<void> getAllShopData(int id) async {
    isLoading(true);
    var getResponse = await shopProvider.getAllShopList(id);
    if (getResponse != []) {
      _allShopList.value = getResponse;
      isLoading(false);
    } else {
      print('don not comming data');
    }
    isLoading(false);
  }

  Future<void> storeNewShop() async {
    print(marketId);
    if (await Helpers.checkInternetConnectivity()) {
      EasyLoading.show(status: "Loading..", dismissOnTap: false);
      Map<String, dynamic> data = {
        "shop_name": shopNameController.text,
        "shop_number": shopNumberController.text,
        "shop_floor": shopFloorController.text,
        "shop_width": shopWidthController.text,
        "shop_length": shopLengthController.text,
        "total_volume": totalVolumeController.text,
        "rent_type": rentType.value, //Monthly,Yearly
        "rent_amount": rentAmountController.text,
        "is_allotment": isAllotment.value,
        "is_active": isActive.value == "Yes" ? 1 : 0,
        "shop_advance": shopAdvanceController.text,
        "shop_tax": shopTaxController.text,
        "shop_vat": shopVatController.text,
        "allotment_start": allowtmentStart.value,
        "allotment_end": allowtmentEnd.value,
        "remark": shopRemarkController.text,
        "market_description": shopDescriptionController.text,
      };
      var getResponse = await shopProvider.createNewShop(marketMap: data, id: marketId);
      if (getResponse == true) {
        shopNameController.clear();
        shopNumberController.clear();
        shopVatController.clear();
        shopTaxController.clear();
        rentIncrementYearPerController.clear();
        shopLengthController.clear();
        shopWidthController.clear();
        shopAdvanceController.clear();
        shopDescriptionController.clear();
        shopFloorController.clear();
        shopRemarkController.clear();
        rentType.value = "Tin Shade"; //Building
        isUnderGround.value = "";
        isAllotment.value = "";
        isParking.value = "";
        isActive.value = "Yes";
        EasyLoading.showSuccess("Successfully New Shop Inserted");
        EasyLoading.dismiss();
      } else {
        EasyLoading.showError("Do not add new shop", dismissOnTap: false);
        EasyLoading.dismiss();
      }
    }
  }
  Future<void> updateShopRent(int id,String amount) async {
      EasyLoading.show(status: "Loading..", dismissOnTap: false);
      Map<String, dynamic> data = {
        "shop_rent_detail_id": id,
        "rent_amount": amount,
      };
      var getResponse = await shopProvider.updateRentAmountShop(updateData: data,);
      if (getResponse == true) {
        EasyLoading.showSuccess("Successfully New Shop Inserted");
        EasyLoading.dismiss();
        Get.back();
      } else {
        EasyLoading.showError("Do not add new shop", dismissOnTap: false);
        EasyLoading.dismiss();
      }

  }

  Future<void> updateShop(ShopModel shopModel) async {
    print(marketId);
    EasyLoading.show(status: "Loading..", dismissOnTap: false);
    Map<String, dynamic> data = {
      "shop_name": shopNameController.text.isEmpty ? shopModel.shopName : shopNameController.text,
      "shop_number": shopNumberController.text.isEmpty ? shopModel.shopNumber : shopNumberController.text,
      "shop_floor": shopFloorController.text.isEmpty ? shopModel.shopFloor : shopFloorController.text,
      "shop_width": shopWidthController.text.isEmpty ? shopModel.shopWidth : shopWidthController.text,
      "shop_length": shopLengthController.text.isEmpty ? shopModel.shopLength : shopLengthController.text,
      "total_volume": totalVolumeController.text.isEmpty ? shopModel.totalVolume : totalVolumeController.text,
      "rent_type": rentType.value, //Monthly,Yearly
      "rent_amount": rentAmountController.text.isEmpty ? shopModel.rentAmount : rentAmountController.text,
      "is_allotment": isAllotment.value,
      "is_active": isActive.value == "Yes" ? 1 : 0,
      "shop_advance": shopAdvanceController.text.isEmpty ? shopModel.shopAdvance : shopAdvanceController.text,
      "shop_tax": shopTaxController.text.isEmpty ? shopModel.shopTax : shopTaxController.text,
      "shop_vat": shopVatController.text.isEmpty ? shopModel.shopVat : shopVatController.text,
      "allotment_start": allowtmentStart.value,
      "allotment_end": allowtmentEnd.value,
      "remark": shopRemarkController.text.isEmpty ? shopModel.remark : shopRemarkController.text,
      "market_description": shopDescriptionController.text.isEmpty ? shopModel.description : shopDescriptionController.text,
    };
    var getResponse = await shopProvider.updateShop(shopMap: data, id: shopModel.id.toString());
    if (getResponse == true) {
      EasyLoading.showSuccess("Successfully Shop Updated");
      EasyLoading.dismiss();
    } else {
      EasyLoading.showError("Do not add new shop", dismissOnTap: false);
      EasyLoading.dismiss();
    }
  }
}
