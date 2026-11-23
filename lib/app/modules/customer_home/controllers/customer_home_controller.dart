import 'dart:developer';
import 'dart:io';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:intl/intl.dart';
import 'package:market_app/app/data/helpers.dart';
import 'package:market_app/app/data/models/my_shop_models.dart';
import 'package:market_app/app/data/models/shop_details_model.dart';
import 'package:market_app/app/data/providers/customer_provider.dart';
import 'package:market_app/app/data/providers/market_setting_provider.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../../../main.dart';
import '../../../data/models/advance_payment_data.dart';
import '../../../data/models/handover_info_model.dart';
import '../../../data/models/market_setting_model.dart';
import '../../../data/models/user_profile_model.dart';
import '../../../data/providers/user_provider.dart';
import '../../../routes/app_pages.dart';

class CustomerHomeController extends GetxController {
  //TODO: Implement HomeController
  late CustomerProvider customerProvider;
  //late final WebViewController webViewController;
  final receiveNoController = TextEditingController();
  final bankDraftNoController = TextEditingController();
  final bankNameController = TextEditingController();
  final branchNameController = TextEditingController();

  final bankPayOrderNoController = TextEditingController();
  final transactionMobileController = TextEditingController();
  final transactionIdController = TextEditingController();
  final referenceNoController = TextEditingController();
  final reasonController = TextEditingController();
  Rx<List<DropdownItem<String>>> catUserItem = Rx<List<DropdownItem<String>>>([]);

  RxDouble duTotalCost = 0.0.obs;
  RxDouble duTotalFine = 0.0.obs;
  RxString selectUser = "0".obs;

  RxBool isLoading = true.obs;
  RxBool isShopLoading = true.obs;
  RxBool isShopAdvanceDetailsLoading = true.obs;
  RxBool isShopDetailsLoading = true.obs;
  RxInt showPayNowButton = 0.obs;

  final _userProfile = UserProfile().obs;
  UserProfile get userProfile => _userProfile.value;

  final _myShopList = <MyShopModel>[].obs;
  List<MyShopModel> get myShopList => _myShopList;

  List<Rent> dueRentList = [];
  List<int> dueSelectRentList = []; //<bool>
  List<Rent> dueSelectRentListData = []; //<bool>
  RxList dueRentCheckList = <bool>[].obs;
  List<Rent> paidRentList = [];
  List<Rent> pendingRentList = [];
  RxDouble monthCharge = 0.0.obs;
  RxDouble monthTax = 0.0.obs;
  RxDouble totalItCharge = 0.0.obs;
  RxDouble totalDueAmount = 0.0.obs;
  RxDouble totalVatCharge = 0.0.obs;

  final _shopDetails = ShopDetails().obs;
  ShopDetails get shopDetails => _shopDetails.value;

  final _handoverInfoDetails = HandoverInfo().obs;
  HandoverInfo get handoverInfoDetails => _handoverInfoDetails.value;

  RxInt selectedUserId = 0.obs;
  RxString transferDate = DateFormat('yyyy-MM-dd').format(DateTime.now()).obs;
  String? name;
  String? phone;
  String? userImage;
  int? userId;
  RxInt transferType = 1.obs;
  RxString paymentType = "CASH".obs;
  RxString paymentDate = DateFormat('yyyy-MM-dd').format(DateTime.now()).obs;

  File? draftImage;
  RxBool isImageSelect = false.obs;
  AppUpdateInfo? _updateInfo;
  var multiSelectMonth = <bool>[].obs;
  List<int> monts = [];
  RxString years = "".obs;
  final _advancePaymentData = AdvancePaymentData().obs;
  AdvancePaymentData get advancePaymentData => _advancePaymentData.value;
  RxDouble changeAmount = RxDouble(0.0);
  RxDouble changeVat = RxDouble(0.0);
  RxDouble changeTax = RxDouble(0.0);
  RxDouble totalAmount = RxDouble(0.0);
  RxDouble nagaChargeTotal = RxDouble(0.0);
  double monthPayAmountAdvance = 0.0;
  double percentVat = 0.0;
  double percentTax = 0.0;
  double itCharge = 0.0;
  double vatCharge = 0.0;
  final _marketSettingViewModel = MarketSettingViewModel().obs;
  MarketSettingViewModel get marketSettingViewModel => _marketSettingViewModel.value;

  @override
  void onInit() async {
    super.onInit();
    customerProvider = CustomerProvider();
    await Future.wait([
      if (!kDebugMode) checkForUpdate(),
      getUserProfileData(),
      getUserShopList(),
      getMarketSettings(),
    ]);
  }

  @override
  void onClose() {
    super.onClose();
    receiveNoController.dispose();
    bankDraftNoController.dispose();
    bankNameController.dispose();
    branchNameController.dispose();
    transactionMobileController.dispose();
    transactionIdController.dispose();
    referenceNoController.dispose();
    reasonController.dispose();
  }

  Future<void> checkForUpdate() async {
    if (Helpers.isUpdateCheck) return;
    Helpers.isUpdateCheck = true;
    InAppUpdate.checkForUpdate()
        .then((info) {
          _updateInfo = info;

          if (_updateInfo?.updateAvailability == UpdateAvailability.updateAvailable) {
            if (_updateInfo?.flexibleUpdateAllowed == true) {
              InAppUpdate.startFlexibleUpdate()
                  .then((_) {
                    InAppUpdate.completeFlexibleUpdate()
                        .then((value) {
                          Helpers.showSnackbar(title: "App Update", message: "Successfully app Updated");
                        })
                        .catchError((e) {});
                  })
                  .catchError((e) {
                    print(e);
                  });
            } else if (_updateInfo?.immediateUpdateAllowed == true) {
              InAppUpdate.performImmediateUpdate()
                  .then((AppUpdateResult value) {
                    if (value.index > 0) {
                      Helpers.showSnackbar(title: "App Update", message: "Successfully app Updated");
                    }
                  })
                  .catchError((e) {
                    print(e);
                  });
            }
          }
        })
        .catchError((e) {
          print(e.toString());
        });
  }

  void nagaCalculat() {
    if (paymentType.value == "NAGAD") {
      nagaChargeTotal.value = (totalItCharge.value + totalDueAmount.value + totalVatCharge.value) * 0.01;
    } else {
      nagaChargeTotal.value = 0.0;
    }
  }

  Future<void> getMarketSettings() async {
    var getResponse = await MarketSettingProvider().getCommonMarketSettings();
    if (getResponse != null) {
      _marketSettingViewModel.value = getResponse;
    }
  }

  Future<void> getUserShopList() async {
    isShopLoading(true);
    var getResponse = await customerProvider.getUserShop();
    _myShopList.value = getResponse;
    isShopLoading(false);
  }

  void calculateAmount() {
    changeAmount(monts.length * monthPayAmountAdvance);
    changeVat(changeAmount.value * percentVat);
    changeTax(changeAmount.value * percentTax);
    totalAmount(changeAmount.value + changeVat.value + changeTax.value);
  }

  void selectRange(int index) {
    dueSelectRentList.clear();
    dueSelectRentListData.clear();
    for (int i = 0; i < dueRentList.length; i++) {
      bool isSelected = (i <= index);
      dueRentCheckList[i] = isSelected;
      if (isSelected) {
        final model = dueRentList[i];
        dueSelectRentList.add(model.id!);
        dueSelectRentListData.add(model);
      }
    }
    calculateDueRentAmount();
  }

  void calculateDueRentAmount() {
    final amount = dueSelectRentListData.fold<double>(
      0.0,
      (sum, rent) => sum + (rent.amount?.toDouble() ?? 0.0) + (rent.fineAmount?.toDouble() ?? 0.0),
    );

    final vat = amount * percentVat;
    final tax = amount * percentTax;

    changeAmount(amount);
    changeVat(vat);
    changeTax(tax);

    totalAmount(amount + vat + tax);
  }

  Future<void> getShopDetailsData(int shopId) async {
    isShopDetailsLoading(true);
    var getResponse = await customerProvider.getShopDetails(id: shopId.toString());
    if (getResponse != null) {
      _shopDetails.value = getResponse;
      var it = shopDetails.setting?.itCharge ?? 0.0;
      var vat = shopDetails.setting?.vatRate ?? 0.0;
      itCharge = it / 100;
      vatCharge = vat / 100;
      print("itCharge : $itCharge");
      print("vatCharge : $vatCharge");
      _shopListShorted();
    }
    isShopDetailsLoading(false);
  }

  Future<void> getShopAdvanceDetails(int shopId) async {
    isShopAdvanceDetailsLoading(true);
    var getResponse = await customerProvider.getAdvanceData(id: shopId.toString());
    if (getResponse != null) {
      _advancePaymentData.value = getResponse;
      multiSelectMonth = List<bool>.generate(advancePaymentData.months.length, (index) => false).obs;

      monthPayAmountAdvance = (_advancePaymentData.value.shop?.rentAmount ?? 0.0).toDouble();
      percentVat = (_advancePaymentData.value.setting?.vatRate ?? 0.0) / 100;
      percentTax = (_advancePaymentData.value.setting?.itCharge ?? 0.0) / 100;
    }
    isShopAdvanceDetailsLoading(false);
  }

  Future<void> getHandOverData(int id) async {
    isLoading(true);
    try {
      var getResponse = await customerProvider.getHandoverDetails(id: id.toString());
      if (getResponse != null) {
        _handoverInfoDetails.value = getResponse;
        addCatDropdownList();
        print(handoverInfoDetails.status);
        print(handoverInfoDetails.users?.length);
        isLoading(false);
      } else {
        isLoading(false);
        print('don not comming data');
      }
    } catch (e) {
      isLoading(false);
      print(e.toString());
    }
  }

  Future<void> postHandOverShop({required int shopId}) async {
    final Map<String, dynamic> data = {
      "transfer_type": transferType.value, //1=Direct Transfer, 2=One to One
      "transfer_to": selectUser.value,
      "shop_number": "${handoverInfoDetails.details!.shopNumber}",
      "rent_amount": "${handoverInfoDetails.details!.rent}",
      "shop_advance": "",
      "transfer_fee": "${handoverInfoDetails.setting!.transferAmount}",
      "transfer_date": transferDate.value,
      "reason": reasonController.text,
    };
    try {
      EasyLoading.show(dismissOnTap: true);
      var getResponse = await customerProvider.handoverShop(bodyData: data, shopId: shopId.toString());
      EasyLoading.dismiss();
      if (getResponse == true) {
        transferType.value = 1;
        selectUser.value = "0";
        reasonController.clear();
        Get.back();
      } else {
        print('don not comming data');
      }
    } catch (e) {
      print(e.toString());
    }
  }

  void _shopListShorted() {
    duTotalCost(0.0);
    dueRentList.clear();
    dueRentCheckList.clear();
    paidRentList.clear();
    pendingRentList.clear();
    for (var rent in shopDetails.rents!) {
      if (rent.status == "DUE") {
        duTotalCost.value += rent.amount! + rent.fineAmount!;
        dueRentList.add(rent);
        dueRentCheckList.add(false);
      } else if (rent.status == "PAID") {
        paidRentList.add(rent);
      } else {
        pendingRentList.add(rent);
      }
    }
    // dueRentCheckList = List<bool>.generate(
    //   dueRentList.length,
    //       (index) => false,
    // ).obs;

    // _calculateChargeAndTax();
  }

  void calculateChargeAndTax() {
    dueSelectRentListData.clear();
    totalItCharge(0.0);
    totalVatCharge(0.0);
    totalDueAmount(0.0);
    for (var rent in dueRentList) {
      if (dueSelectRentList.contains(rent.id)) {
        dueSelectRentListData.add(rent);
        totalDueAmount.value = totalDueAmount.value + rent.amount!;
        totalItCharge.value += rent.amount! * itCharge;
        totalVatCharge.value += rent.amount! * vatCharge;
      }
    }
    print(totalDueAmount.value);
    print(totalItCharge.value);
    print(totalVatCharge.value);
  }

  Future<void> getUserProfileData() async {
    if (!await Helpers.checkInternetConnectivity()) {
      isLoading(false);
      return;
    }
    isLoading(true);
    var getResponse = await UserProvider().getUserProfile();
    if (getResponse != null) {
      _userProfile.value = getResponse;
      name = userProfile.name;
      userId = userProfile.id;
      phone = userProfile.phone;
      userImage = userProfile.photo;
      Future.wait([
        pref.setString('user_name', userProfile.name ?? ""),
        pref.setString('user_phone', userProfile.phone ?? ""),
        pref.setString('user_email', userProfile.emal ?? ""),
        pref.setString('user_photo', userProfile.photo ?? ""),
      ]);
    } else {
      await Future.wait([
        pref.remove('initScreen'),
        pref.remove('user_token'),
        pref.remove('user_name'),
        pref.remove('user_email'),
        pref.remove('user_phone'),
        pref.remove('user_photo'),
        pref.remove('user_type'),
      ]);
    }
    isLoading(false);
  }

  Future<void> selectImageFromGallery() async {
    //var path= await ImagePickerHelper().getImage();
    final picker = ImagePicker();
    //final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery, imageQuality: 40);
    if (pickedFile != null) {
      draftImage = File(pickedFile.path);
      isImageSelect(true);
    }
  }

  void addCatDropdownList() {
    catUserItem.value = [];
    catUserItem.value.add(
      DropdownItem(
        value: "0",
        child: Text(
          'Select Users',
          style: TextStyle(
            fontSize: 22,
            fontFamily: 'HindSiliguri',
            color: Colors.grey.shade400,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
    for (var i = 0; i < handoverInfoDetails.users!.length; i++) {
      User model = handoverInfoDetails.users!.elementAt(i);
      catUserItem.value.add(
        DropdownItem(
          value: model.id.toString(),
          child: ListTile(
            leading: model.photo == null
                ? Image.asset("assets/images/profile.png", height: 30, width: 30)
                : Image.network(model.photo.toString(), height: 30, width: 30),
            title: Text(
              "Name: ${model.name}",
              style: const TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.normal),
            ),
            subtitle: Text(
              "Phone: ${model.phone}",
              style: const TextStyle(fontSize: 14, fontFamily: 'HindSiliguri', fontWeight: FontWeight.normal),
            ),
          ),
        ),
      );
    }
  }

  Future<void> paymentRent() async {
    // List<int> ids = dueRentList.map((e) => e.id!).toList();

    final Map<String, dynamic> data = {
      "shop_id": "${shopDetails.shop?.id}",
      "monthly_shop_rent_ids": dueSelectRentList,
      //  "data": "${pref.getString('user_token')}",
      "payment_option": "${paymentType.value}",
      //"payment_option": "Nagad",
      "pay_order_no": "",
      "bank_name": "",
      "branch_name": "",
      "pay_order_or_bank_draft_image": null,
      "transaction_number": "",
      "transaction_id": "",
      "reference": "",
      "receipt_no": "${receiveNoController.text}",
      "date": "${paymentDate.value}",
      // "total_fine_amount": "${totalItCharge.value + duTotalCost.value + duTotalFine.value}",
      "total_fine_amount":
          "${nagaChargeTotal.value + totalItCharge.value + totalDueAmount.value + totalVatCharge.value}",
    };
    try {
      EasyLoading.show(dismissOnTap: true);
      if (paymentType.value == "NAGAD") {
        await customerProvider.paymentRentNagad(bodyData: data);
        return;
      } else {
        var getResponse = await customerProvider.paymentRent(bodyData: data);
        if (getResponse == true) {
          paymentType.value = "Cash";
          receiveNoController.clear();
        }
      }
      EasyLoading.dismiss();
    } catch (e) {
      print(e.toString());
    }
  }

  Future<void> postPayment(int id) async {
    if (years.value == "") {
      Get.snackbar("Error", "please Years select");
      return;
    }
    if (paymentType.value == "CASH" && receiveNoController.text.isEmpty) {
      Get.snackbar("Error", "Please enter received number", backgroundColor: Colors.red);
      return;
    }

    if (paymentType.value == "BKASH" &&
        (transactionIdController.text.isEmpty ||
            transactionIdController.text.isEmpty ||
            referenceNoController.text.isEmpty)) {
      Get.snackbar("Error", "Please Fill Transaction Information", backgroundColor: Colors.blue);
      return;
    }
    if (paymentType.value == "BANK" &&
        (bankPayOrderNoController.text.isEmpty ||
            branchNameController.text.isEmpty ||
            bankDraftNoController.text.isEmpty)) {
      Get.snackbar("Error", "Please Fill Bank Information", backgroundColor: Colors.red);
      return;
    }

    EasyLoading.show(status: "Loading..", dismissOnTap: false);
    final advanceDataMap = {
      "shop": id,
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
      "year": years.value,
      "total": totalAmount.value,
      "nagad_fee": paymentType.value == "NAGAD" ? totalAmount.value * 0.01 : 0.0,
    };
    var data = await customerProvider.postPayment(id: id, map: advanceDataMap);
    if (data["status"] == true) {
      if (data["nagad"] != null) {
        EasyLoading.dismiss();
        Get.toNamed(Routes.PAYMENT, arguments: data["nagad"]);
        return;
      }
      receiveNoController.clear();
      bankDraftNoController.clear();
      bankPayOrderNoController.clear();
      bankNameController.clear();
      branchNameController.clear();
      transactionMobileController.clear();
      transactionIdController.clear();
      referenceNoController.clear();
      EasyLoading.showSuccess(data["message"]);
      EasyLoading.dismiss();
    } else {
      print('don not comming data');
      EasyLoading.showError(data["message"], duration: const Duration(seconds: 3));
      EasyLoading.dismiss();
    }
    EasyLoading.dismiss();
  }
}
