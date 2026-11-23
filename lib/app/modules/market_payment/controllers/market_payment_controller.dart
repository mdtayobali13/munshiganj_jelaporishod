import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:market_app/app/data/providers/common_provider.dart';
import '../../../data/models/advance_payment_data.dart';
import '../../../data/models/handover_info_model.dart';
import '../../../data/models/market_setting_model.dart';
import '../../../data/models/shop_model.dart';
import '../../../data/models/shop_payment_details.dart';
import '../../../data/providers/admin_provider.dart';
import '../../../data/providers/market_rent_provider.dart';

class MarketPaymentController extends GetxController {
  final receiveNoController = TextEditingController();
  final bankDraftNoController = TextEditingController();
  final bankReceiveNoController = TextEditingController();
  final bankPayOrderNoController = TextEditingController();
  final bankNameController = TextEditingController();
  final branchNameController = TextEditingController();
  final transactionMobileController = TextEditingController();
  final transactionIdController = TextEditingController();
  final referenceNoController = TextEditingController();

  RxInt shopId = 0.obs;
  RxInt userId = 0.obs;
  RxBool type = false.obs;
  RxBool isLoad = true.obs;
  RxBool isGetShopCall = false.obs;

  RxString paymentType = "CASH".obs;
  RxString paymentDate = DateFormat('yyyy-MM-dd').format(DateTime.now()).obs;

  final _allShopList = <ShopModel>[].obs;
  List<ShopModel> get allShopList => _allShopList;

  final _allUserList = <User>[].obs;
  List<User> get allUserList => _allUserList;

  var multiSelectMonth = <bool>[].obs;
  List<int> monts = [];
  RxString years = "".obs;
  var selectShop = ShopModel().obs;

  final _advancePaymentData = AdvancePaymentData().obs;
  AdvancePaymentData get advancePaymentData => _advancePaymentData.value;

  final _shopPaymentDetails = ShopPaymentDetails().obs;
  ShopPaymentDetails get shopPaymentDetails => _shopPaymentDetails.value;

  RxSet<int> selectPaymentMonthIdsAdmin = <int>{}.obs;

  final _marketSettings = MarketSettingViewModel().obs;
  MarketSettingViewModel get marketSettings => _marketSettings.value;

  RxDouble changeAmount = RxDouble(0.0);
  RxDouble changeVat = RxDouble(0.0);
  RxDouble changeTax = RxDouble(0.0);
  RxDouble totalAmount = RxDouble(0.0);
  double percentAmount = 0.0;
  double percentVat = 0.0;
  double percentIt = 0.0;

  @override
  void onInit() async {
    super.onInit();
    type.value = Get.arguments as bool;
    Future.wait([getMarketSettings(), getAdvancePaymentData()]);
  }

  Future<void> refreshData() async {
    selectPaymentMonthIdsAdmin.clear();

    _allShopList.clear();

    shopPaymentDetails.data.clear();

    totalAmount.value = 0;

    shopId.value = 0;

    selectShop.value = ShopModel();

    await Future.wait([
      getMarketSettings(),
      getAdvancePaymentData(),
    ]);
  }

  @override
  void onClose() {
    super.onClose();
    receiveNoController.dispose();
    bankDraftNoController.dispose();
    bankReceiveNoController.dispose();
    bankPayOrderNoController.dispose();
    bankNameController.dispose();
    branchNameController.dispose();
    transactionMobileController.dispose();
    transactionIdController.dispose();
    referenceNoController.dispose();
  }

  Future<void> getAdvancePaymentData() async {
    var getResponse = await AdminProvider().getAdvancePaymentData(type.value);
    if (getResponse != null) {
      _advancePaymentData.value = getResponse;
      multiSelectMonth = List<bool>.generate(
        advancePaymentData.months.length,
        (index) => false,
      ).obs;
      print(advancePaymentData.users.length);
    }
    isLoad(false);
  }

  Future<void> getMarketSettings() async {
    var getResponse = await MarketRentProvider().getMarketSettings();
    if (getResponse != null) {
      _marketSettings.value = getResponse;
      print(marketSettings.itCharge);
      print(marketSettings.vatRate);

      percentVat = (_marketSettings.value.vatRate ?? 0.0) / 100;
      percentIt = (_marketSettings.value.itCharge ?? 0.0) / 100;

      print(percentVat);
      print(percentIt);
    }
  }

  double convertStringToDouble(String value) => double.parse(value.replaceAll(",", ""));

  Future<void> shopRentDetailsUserIDAndShpId() async {
    isGetShopCall(true);
    selectPaymentMonthIdsAdmin({});
    var getResponse = await AdminProvider().shopRentDetailsUserIDAndShpId(userId.value, shopId.value);
    if (getResponse != null) {
      _shopPaymentDetails.value = getResponse;
      selectPaymentMonthIdsAdmin.addAll(
        getResponse.data.map((e) => e.monthlyShopRentId).whereType<int>(),
      );
    }
    calculateAmountAdmin();
    isGetShopCall(false);
  }

  Future<void> getAllShopData(int id) async {
    if (id == 0) {
      _allShopList.clear();
      isGetShopCall(false);
      return;
    }
    isGetShopCall(true);
    _allShopList.clear();
    var getResponse = await AdminProvider().getAllShopListByUser(id);
    _allShopList.value = getResponse;
    isGetShopCall(false);
  }

  Future<void> postPayment() async {
    List<int> ids = selectPaymentMonthIdsAdmin.toList();
    if (ids.isEmpty) {
      Get.snackbar(
        "Error",
        "Please Select Month",
        backgroundColor: Colors.red,
      );
      return;
    }
    if (userId.value == 0 || shopId.value == 0) {
      Get.snackbar(
        "Error",
        "Please select user and shop",
        backgroundColor: Colors.blue,
      );
      return;
    }

    if (paymentType.value == "CASH" && receiveNoController.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Please enter received number",
        backgroundColor: Colors.red,
      );
      return;
    }

    if ((paymentType.value == "NAGAD" || paymentType.value == "BKASH") &&
        (transactionIdController.text.isEmpty ||
            transactionIdController.text.isEmpty ||
            referenceNoController.text.isEmpty)) {
      Get.snackbar(
        "Error",
        "Please Fill Transaction Information",
        backgroundColor: Colors.blue,
      );
      return;
    }
    if (paymentType.value == "BANK" &&
        (bankPayOrderNoController.text.isEmpty ||
            branchNameController.text.isEmpty ||
            bankDraftNoController.text.isEmpty)) {
      Get.snackbar(
        "Error",
        "Please Fill Bank Information",
        backgroundColor: Colors.red,
      );
      return;
    }

    EasyLoading.show(status: "Loading..", dismissOnTap: false);

    final makeDataMap = {
      "user": userId.value,
      "shop": shopId.value,
      "payment_option": paymentType.value,
      "pay_order_no": bankPayOrderNoController.text,
      "monthly_shop_rent_ids": ids ?? [],
      "bank_name": bankNameController.text,
      "branch_name": branchNameController.text,
      "account_no": bankDraftNoController.text,
      "transaction_number": transactionMobileController.text,
      "transaction_id": transactionIdController.text,
      "reference": referenceNoController.text,
      "receipt_no": receiveNoController.text,
      "date": paymentDate.value,
    };
    final advanceDataMap = {
      "user": userId.value,
      "shop": shopId.value,
      "year": years.value,
      "months": monts,
      "payment_option": paymentType.value,
      "pay_order_no": bankPayOrderNoController.text,
      "bank_name": bankNameController.text,
      "branch_name": branchNameController.text,
      "account_no": bankDraftNoController.text,
      "transaction_number": transactionMobileController.text,
      "transaction_id": transactionIdController.text,
      "reference": referenceNoController.text,
      "receipt_no": receiveNoController.text,
      "date": paymentDate.value,
    };

    var data = await AdminProvider().postPayment(type: type.value, map: type.value ? makeDataMap : advanceDataMap);
    if (data == true) {
      receiveNoController.clear();
      bankDraftNoController.clear();
      bankReceiveNoController.clear();
      bankPayOrderNoController.clear();
      bankNameController.clear();
      branchNameController.clear();
      transactionMobileController.clear();
      transactionIdController.clear();
      referenceNoController.clear();
      EasyLoading.dismiss();
      EasyLoading.showSuccess("Payment Successfully Sent");
    } else {
      EasyLoading.dismiss();
      EasyLoading.showError("Payment not sent", duration: const Duration(seconds: 3));
    }
  }

  void calculateAmount() {
    totalAmount(monts.length * double.parse(selectShop.value.rentAmount.toString()));
    changeTax(totalAmount.value * percentIt);
    changeVat(totalAmount.value * percentVat);
  }

  void selectRange(int index) {
    selectPaymentMonthIdsAdmin({});

    for (int i = 0; i <= index; i++) {
      final model = shopPaymentDetails.data[i];

      final id = model.monthlyShopRentId;

      if (id != null) {
        selectPaymentMonthIdsAdmin.add(id);
      }
    }

    calculateAmountAdmin();
  }

  void calculateAmountAdmin() {
    totalAmount(selectPaymentMonthIdsAdmin.length * (selectShop.value.rentAmount?.toDouble() ?? 0));
    changeTax(totalAmount.value * percentIt);
    changeVat(totalAmount.value * percentVat);
  }
}
