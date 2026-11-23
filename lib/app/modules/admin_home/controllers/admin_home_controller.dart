import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:market_app/app/data/helpers.dart';
import 'package:market_app/app/data/models/admin_dashboard_model.dart';
import 'package:market_app/app/data/models/market_model.dart';
import 'package:market_app/app/data/models/shop_model.dart';
import 'package:market_app/app/data/providers/admin_provider.dart';
import 'package:market_app/main.dart';
import 'package:in_app_update/in_app_update.dart';

class AdminHomeController extends GetxController {
  //TODO: Implement AdminHomeController
//for add markets

  final marketsNameController = TextEditingController();
  final marketsAddressController = TextEditingController();
  final marketsDescriptionController = TextEditingController();
  final marketsRemarkController = TextEditingController();
  final rentIncrementYearPerController = TextEditingController();
  final fullVolumeController = TextEditingController();
  final khutianController = TextEditingController();
  final dagNumberController = TextEditingController();
  final muzaController = TextEditingController();
  final totalFloorController = TextEditingController();
  final totalShopController = TextEditingController();
  RxString marketType = "Tin Shade".obs; //Building
  RxString founderYear = "${DateTime.now().year}".obs;
  //Yes/No
  RxString isUnderGround = "".obs;
  RxString isAllotment = "".obs;
  RxString isParking = "".obs;
  // RxString? incrementYears;
  final List<String> listitems = ["1", "2", "3", "4", "5", "7", "8", "9"];
  RxString incrementYears = "".obs;
  RxString isActive = "Yes".obs;
  AppUpdateInfo? _updateInfo;
  RxBool isLoading = true.obs;
  final _dashBoardData = AdminDashboardModel().obs;
  AdminDashboardModel get dashBoardData => _dashBoardData.value;

  final _allMarketList = <MarketModel>[].obs;
  List<MarketModel> get allMarketList => _allMarketList;

  final _allShopList = <ShopModel>[].obs;
  List<ShopModel> get allShopList => _allShopList;
  RxBool reInternet = false.obs;

  @override
  void onInit() async {
    super.onInit();
    reInternet.value = internet;
    await Future.wait([if (!kDebugMode) checkForUpdate(), getDashboardData(), getAllMarketData()]);
    isLoading(false);
  }


  @override
  void onClose() {
    super.onClose();
    marketsNameController.dispose();
    marketsAddressController.dispose();
    marketsDescriptionController.dispose();
    marketsRemarkController.dispose();
    rentIncrementYearPerController.dispose();
    fullVolumeController.dispose();
    khutianController.dispose();
    dagNumberController.dispose();
    muzaController.dispose();
    totalFloorController.dispose();
    totalShopController.dispose();
  }

  Future<void> checkForUpdate() async {
    if (Helpers.isUpdateCheck) return;
    Helpers.isUpdateCheck = true;
    InAppUpdate.checkForUpdate().then((info) {
      _updateInfo = info;
      if (_updateInfo?.updateAvailability == UpdateAvailability.updateAvailable) {
        if (_updateInfo?.flexibleUpdateAllowed == true) {
          InAppUpdate.startFlexibleUpdate().then((_) {
            InAppUpdate.completeFlexibleUpdate().then((value) {
              Helpers.showSnackbar(title: "App Update", message: "Successfully app Updated");
            }).catchError((e) {});
          }).catchError((e) {
            print(e);
          });
        } else if (_updateInfo?.immediateUpdateAllowed == true) {
          InAppUpdate.performImmediateUpdate().then((AppUpdateResult value) {
            if (value.index > 0) {
              Helpers.showSnackbar(title: "App Update", message: "Successfully app Updated");
            }
          }).catchError((e) {
            print(e);
          });
        }
      }
    }).catchError((e) {
      print(e.toString());
    });
  }

  Future<void> getDashboardData() async {
    print(reInternet.value);
    var getResponse = await AdminProvider().getAdminDashboardData(reInternet.value);
    if (getResponse != null) {
      _dashBoardData.value = getResponse;
    } else {
      print('donot comming data');
    }
  }

  Future<void> getAllMarketData() async {
    isLoading(true);
    try {
      var getResponse = await AdminProvider().getAllMarketList(reInternet.value);
      if (getResponse != []) {
        _allMarketList.value = getResponse;
      } else {
        print('do not comming data');
      }
    } catch (e) {
      print(e.toString());
    }
    isLoading(false);
  }

  Future<void> getAllShopData(int id) async {
    isLoading(true);
    var getResponse = await AdminProvider().getAllShopList(id);
    if (getResponse != []) {
      _allShopList.value = getResponse;
      isLoading(false);
    } else {
      print('don not comming data');
    }
    isLoading(false);
  }

  Future<void> storeNewMarket() async {
    if (await Helpers.checkInternetConnectivity()) {
      EasyLoading.show(status: "Loading..", dismissOnTap: false);
      Map<String, dynamic> data = {
        "market_name": marketsNameController.text,
        "market_address": marketsAddressController.text,
        "market_type": marketType.value,
        "founder_year": founderYear.value,
        "total_floor": totalFloorController.text,
        "total_shop": totalShopController.text,
        "is_under_ground": isUnderGround.value, //"2002-02-24",
        "is_allotment": isAllotment.value,
        "is_parking": isParking.value,
        "mouza": muzaController.text,
        "dag_number": dagNumberController.text,
        "khatian": khutianController.text,
        "full_volume": fullVolumeController.text,
        "is_active": isActive.value == "Yes" ? 1 : 0,
        "rent_increment_year": incrementYears.value,
        "rent_increment_percentage": rentIncrementYearPerController.text,
        "remark": marketsRemarkController.text,
        "market_description": marketsDescriptionController.text,
      };
      var getResponse = await AdminProvider().createNewMarket(marketMap: data);
      if (getResponse == true) {
        marketsNameController.clear();
        marketsAddressController.clear();
        marketsDescriptionController.clear();
        marketsRemarkController.clear();
        // final rentIncrementYearController = TextEditingController();
        rentIncrementYearPerController.clear();
        fullVolumeController.clear();
        khutianController.clear();
        dagNumberController.clear();
        muzaController.clear();
        totalFloorController.clear();
        totalShopController.clear();
        marketType.value = "Tin Shade"; //Building
        founderYear.value = "${DateTime.now().year}";
        //Yes/No
        isUnderGround.value = "";
        isAllotment.value = "";
        isParking.value = "";
        incrementYears.value = "";
        isActive.value = "Yes";
        EasyLoading.showSuccess("Successfully new market inserted");
        EasyLoading.dismiss();
      } else {
        print('don not comming data');
        EasyLoading.showError("New market not inserted", duration: const Duration(seconds: 3));
        EasyLoading.dismiss();
      }
    }
  }

  Future<void> updateMarket(MarketModel marketModel) async {
    if (await Helpers.checkInternetConnectivity()) {
      EasyLoading.show(status: "Loading..", dismissOnTap: false);
      Map<String, dynamic> data = {
        "market_name": marketsNameController.text.isEmpty ? marketModel.marketName : marketsNameController.text,
        "market_address":
            marketsAddressController.text.isEmpty ? marketModel.marketAddress : marketsAddressController.text,
        "market_type": marketType.value,
        "founder_year": founderYear.value,
        "total_floor": totalFloorController.text.isEmpty ? marketModel.howMuchFloor : totalFloorController.text,
        "total_shop": totalShopController.text.isEmpty ? marketModel.howMuchShop : totalShopController.text,
        "is_under_ground": isUnderGround.value, //"2002-02-24",
        "is_allotment": isAllotment.value,
        "is_parking": isParking.value,
        "mouza": muzaController.text.isEmpty ? marketModel.mouza : muzaController.text,
        "dag_number": dagNumberController.text.isEmpty ? marketModel.dagNumber : dagNumberController.text,
        "khatian": khutianController.text.isEmpty ? marketModel.khatian : khutianController.text,
        "full_volume": fullVolumeController.text.isEmpty ? marketModel.fullVolume : fullVolumeController.text,
        "is_active": isActive.value == "Yes" ? 1 : 0,
        "rent_increment_year": incrementYears.value,
        "rent_increment_percentage": rentIncrementYearPerController.text.isEmpty
            ? marketModel.rentIncrementPercentage
            : rentIncrementYearPerController.text,
        "remark": marketsRemarkController.text.isEmpty ? marketModel.remark : marketsRemarkController.text,
        "market_description": marketsDescriptionController.text.isEmpty
            ? marketModel.marketDescription
            : marketsDescriptionController.text,
      };
      var getResponse = await AdminProvider().updateMarket(marketMap: data, marketId: marketModel.id.toString());
      if (getResponse == true) {
        // marketsNameController.clear();
        // marketsAddressController.clear();
        // marketsDescriptionController.clear();
        // marketsRemarkController.clear();
        // // final rentIncrementYearController = TextEditingController();
        // rentIncrementYearPerController.clear();
        // fullVolumeController.clear();
        // khutianController.clear();
        // dagNumberController.clear();
        // muzaController.clear();
        // totalFloorController.clear();
        // totalShopController.clear();
        // marketType.value = "Tin Shade"; //Building
        // founderYear.value = "${DateTime.now().year}";
        // //Yes/No
        // isUnderGround.value = "";
        // isAllotment.value = "";
        // isParking.value = "";
        // incrementYears.value = "";
        // isActive.value = "Yes";
        await getAllMarketData();
        EasyLoading.showSuccess("Successfully market updated", duration: const Duration(seconds: 4));
        EasyLoading.dismiss();
      } else {
        print('don not comming data');
        EasyLoading.showError("New market not updated", duration: const Duration(seconds: 4));
        EasyLoading.dismiss();
      }
    }
  }

  Future<void> selectYear(BuildContext context) async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Select Year"),
        content: SizedBox(
          width: 300,
          height: 300,
          child: Theme(
            data: ThemeData.light().copyWith(
              colorScheme: const ColorScheme.light(
                primary: Colors.green, // This changes the color of the year picker
              ),
            ),
            child: YearPicker(
              firstDate: DateTime(DateTime.now().year - 23, 1),
              lastDate: DateTime(DateTime.now().year),
              initialDate: DateTime.now(),
              selectedDate: DateTime.now(),
              onChanged: (DateTime dateTime) {
                founderYear.value = dateTime.year.toString();
                Navigator.pop(context);
              },
            ),
          ),
        ),
      ),
    );
  }
}
