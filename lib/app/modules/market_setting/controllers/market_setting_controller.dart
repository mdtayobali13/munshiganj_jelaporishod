import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:market_app/app/data/providers/market_setting_provider.dart';
import '../../../data/models/market_setting_model.dart';
import '../../../data/models/setting_model.dart';

class MarketSettingController extends GetxController {
  //TODO: Implement MarketSettingController
  RxBool isLoading = true.obs;

  final companyNameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final addressController = TextEditingController();
  final metaTitleController = TextEditingController();
  final metaDescriptionController = TextEditingController();
  final metaKeywordController = TextEditingController();
  final sloganController = TextEditingController();
  final licensecodeController = TextEditingController();
  final districtController = TextEditingController();
  final rentIncrementYearPerController = TextEditingController();
  final upazillaController = TextEditingController();
  final postOfficeController = TextEditingController();
  final headerurlController = TextEditingController();
  final facebookPageUrlController = TextEditingController();
  final eshtablishedController = TextEditingController();
  final websiteController = TextEditingController();
  final roadController = TextEditingController();
  final wardController = TextEditingController();

  final bankNameController = TextEditingController();
  final bankRateController = TextEditingController();
  final bankDraftNoController = TextEditingController();
  final bkashNumberController = TextEditingController();
  final bkashRateController = TextEditingController();
  final nagadRateController = TextEditingController();
  final nagadNumberController = TextEditingController();
  final itChargeController = TextEditingController();
  final vatRateController = TextEditingController();
  final fineRateController = TextEditingController();
  final firstFinePercentageController = TextEditingController();
  final secondFinePercentageController = TextEditingController();
  final thirdFinePercentageController = TextEditingController();
  final transferAmountController = TextEditingController();

  ScrollController scrollController = ScrollController();
  late MarketSettingProvider marketSettingProvider;

  RxString transfer_date = "Select date".obs;
  RxString date_of_death = "Select date".obs;

  final List<String> listitems = ["Fixed", "Not Fixed"];
  final List<String> bank = ["Yes", "No"];

  final List<int> numerList = [1, 2, 3, 4, 5, 6, 7];
  final List<String> dayList = [
    "1",
    "2",
    "3",
    "4",
    "5",
    "6",
    "7",
    "8",
    "9",
    "10",
    "11",
    "12",
    "13",
    "14",
    "15",
    "16",
    "17",
    "18",
    "19",
    "20",
    "21",
    "22",
    "23",
    "24",
    "25",
    "26",
    "27",
    "28",
    "29",
    "30"
  ];

  RxString fineType = "".obs;
  RxString isBankActive = "".obs;
  RxString isbKashActive = "".obs;
  RxString isNagadActive = "".obs;

  RxInt firstFineMonth = 0.obs;
  RxInt secondFineMonth = 0.obs;
  RxInt thirdFineMonth = 0.obs;
  RxString lastDayOfPayment = "".obs;

  RxString isActive = "Yes".obs;

  final _setting = MarketView().obs;
  MarketView get setting => _setting.value;

  final _marketSettingViewModel = MarketSettingViewModel().obs;
  MarketSettingViewModel get marketSettingViewModel => _marketSettingViewModel.value;
  @override
  void onInit() async {
    super.onInit();
    marketSettingProvider = MarketSettingProvider();
    print('on init call');
    await getSettings();
    await getMarketSettings();

  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
    companyNameController.dispose();
    phoneController.dispose();
    sloganController.dispose();
    licensecodeController.dispose();
    districtController.dispose();
    rentIncrementYearPerController.dispose();
    upazillaController.dispose();
    postOfficeController.dispose();
    headerurlController.dispose();
    facebookPageUrlController.dispose();
    eshtablishedController.dispose();
    websiteController.dispose();
    roadController.dispose();
    wardController.dispose();
    vatRateController.dispose();
    bankNameController.dispose();
    bankRateController.dispose();
    bankDraftNoController.dispose();
    bkashNumberController.dispose();
    bkashRateController.dispose();
    nagadRateController.dispose();
    nagadNumberController.dispose();
    itChargeController.dispose();
    fineRateController.dispose();
    firstFinePercentageController.dispose();
    secondFinePercentageController.dispose();
    thirdFinePercentageController.dispose();
    transferAmountController.dispose();
  }

  Future<void> getSettings() async {
    print('get settings call');
    try {
      var getResponse = await marketSettingProvider.getSettings();
      if (getResponse != null) {
        _setting.value = getResponse;
      } else {
        print('do not comming data');
      }
    } catch (e) {
      print(e.toString());
    }
  }

  Future<void> getMarketSettings() async {
    try {
      var getResponse = await marketSettingProvider.getMarketSettings();
      if (getResponse != null) {
        _marketSettingViewModel.value = getResponse;
        print(setting.name);

        isBankActive.value = marketSettingViewModel.bankActive == 1 ? "Yes" : "No";
        isbKashActive.value = marketSettingViewModel.bkashActive == 1 ? "Yes" : "No";
        isNagadActive.value = marketSettingViewModel.nagadActive == 1 ? "Yes" : "No";
        isActive.value = marketSettingViewModel.isActive == 1 ? "Yes" : "No";

        firstFineMonth.value = marketSettingViewModel.firstFineMonth ?? 0;
        secondFineMonth.value = marketSettingViewModel.secondFineMonth ?? 0;
        thirdFineMonth.value = marketSettingViewModel.thirdFineMonth ?? 0;
        lastDayOfPayment.value = marketSettingViewModel.lastDayOfPayment == null ? "0" : "${marketSettingViewModel.lastDayOfPayment}";

        isLoading.value = false;
      } else {
        print('do not comming data');
      }
    } catch (e) {
      print(e.toString());
    }
    isLoading.value = false;
  }

  Future<void> updateMarketSettings() async {
    EasyLoading.show(status: "Loading..", dismissOnTap: false);
    Map<String, dynamic> data = {
      "fine_type": fineType.value == "" ? marketSettingViewModel.fineType : fineType.value,
      "fine_rate": fineRateController.text.isEmpty ? marketSettingViewModel.fineRate : fineRateController.text,
      "bkash_active": isbKashActive.value == "Yes" ? 1 : 0,
      "bkash_rate": bkashRateController.text.isEmpty ? marketSettingViewModel.bkashRate : bkashRateController.text,
      "bkash_no": bankNameController.text.isEmpty ? marketSettingViewModel.bkashNo : bankNameController.text,
      "nagad_active": isNagadActive.value == "Yes" ? 1 : 0,
      "nagad_rate": nagadRateController.text.isEmpty ? marketSettingViewModel.nagadRate : nagadRateController.text,
      "nagad_no": nagadNumberController.text.isEmpty ? marketSettingViewModel.nagadNo : nagadNumberController.text,
      "bank_name": bankNameController.text.isEmpty ? marketSettingViewModel.bankName : bankNameController.text,
      "bank_rate": bankRateController.text.isEmpty ? marketSettingViewModel.bkashRate : bankRateController.text,
      "bank_active": isBankActive.value == "Yes" ? 1 : 0,
      "bank_draft_no": bankDraftNoController.text.isEmpty ? marketSettingViewModel.bankDraftNo : bankDraftNoController.text,
      "it_charge": itChargeController.text.isEmpty ? marketSettingViewModel.itCharge : itChargeController.text,
      "vat_rate": vatRateController.text.isEmpty ? marketSettingViewModel.vatRate : vatRateController.text,
      "first_fine_month": firstFineMonth.value,
      "first_fine_percentage": firstFinePercentageController.text.isEmpty ? marketSettingViewModel.firstFinePercentage : firstFinePercentageController.text,
      "second_fine_month": secondFineMonth.value,
      "second_fine_percentage": secondFinePercentageController.text.isEmpty ? marketSettingViewModel.secondFinePercentage : secondFinePercentageController.text,
      "third_fine_month": thirdFineMonth.value,
      "third_fine_percentage": thirdFinePercentageController.text.isEmpty ? marketSettingViewModel.thirdFinePercentage : thirdFinePercentageController.text,
      "last_day_of_payment": lastDayOfPayment.value,
      "transfer_amount": transferAmountController.text.isEmpty ? marketSettingViewModel.transferAmount : transferAmountController.text,
      "is_active": isActive.value == "Yes" ? 1 : 0
    };
    var getResponse = await marketSettingProvider.updateMarketSettings(marketSettingsMap: data);
    if (getResponse == true) {
      EasyLoading.showSuccess("Successfully Market setting Updated");
      EasyLoading.dismiss();
    } else {
      EasyLoading.showError("Do not updated", dismissOnTap: false);
      EasyLoading.dismiss();
    }
  }

  Future<void> updateSettings() async {
    EasyLoading.show(status: "Loading..", dismissOnTap: false);
    Map<String, dynamic> data = {
      "name": companyNameController.text.isEmpty ? setting.name : companyNameController.text,
      "slogan": sloganController.text.isEmpty ? setting.slogan : sloganController.text,
      "eshtablished": eshtablishedController.text.isEmpty ? setting.eshtablished : eshtablishedController.text,
      "licensecode": licensecodeController.text.isEmpty ? setting.licensecode : licensecodeController.text,
      "logo": null,
      "headerurl": headerurlController.text.isEmpty ? setting.headerurl : headerurlController.text,
      "phone": phoneController.text.isEmpty ? setting.phone : phoneController.text,
      "email": emailController.text.isEmpty ? setting.email : emailController.text,
      "address": addressController.text.isEmpty ? setting.address : addressController.text,
      "website": websiteController.text.isEmpty ? setting.website : websiteController.text,
      "meta_title": metaTitleController.text.isEmpty ? setting.metaTitle : metaTitleController.text,
      "meta_description": metaDescriptionController.text.isEmpty ? setting.metaDescription : metaDescriptionController.text,
      "meta_keywords": metaKeywordController.text.isEmpty ? setting.metaKeywords : metaKeywordController.text,
      "facebook_page_url": facebookPageUrlController.text.isEmpty ? setting.facebookPageUrl : facebookPageUrlController.text,
      "favicon": null,
      "timezone": null,
      "road": roadController.text.isEmpty ? setting.road : roadController.text,
      "ward_no": wardController.text.isEmpty ? setting.wardNo : wardController.text,
      "post_office": roadController.text.isEmpty ? setting.postOffice : roadController.text,
      "upazilla": upazillaController.text.isEmpty ? setting.upazilla : upazillaController.text,
      "district": districtController.text.isEmpty ? setting.district : districtController.text,
    };
    var getResponse = await marketSettingProvider.updateSettings(settingsMap: data);
    if (getResponse == true) {
      EasyLoading.showSuccess("Successfully Settings Updated");
      EasyLoading.dismiss();
    } else {
      EasyLoading.showError("Do not update settings", dismissOnTap: false);
      EasyLoading.dismiss();
    }
  }
}
