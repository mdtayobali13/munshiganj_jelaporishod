import 'dart:ffi';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:market_app/app/data/models/monthly_shop_rent_model.dart';

import '../../../data/models/handover_info_model.dart';
import '../../../data/providers/admin_provider.dart';
import '../../../data/providers/market_rent_provider.dart';

class MarketRentController extends GetxController {
  //TODO: Implement MarketRentController
  RxBool isLoading = true.obs;
  RxBool isByUserLoading = false.obs;
  RxBool isRefresh = false.obs;
  RxBool isMonth = false.obs;
  late ScrollController scrollController;

  late MarketRentProvider marketRentProvider;
  final _monthlyShopRentList = <MonthlyShopRentModel>[].obs;
  List<MonthlyShopRentModel> get monthlyShopRentList => _monthlyShopRentList;
  final _allUserList = <User>[].obs;
  List<User> get allUserList => _allUserList;

  Rx<List<MonthlyShopRentModel>> _searchShopRent = Rx<List<MonthlyShopRentModel>>([]);
  List<MonthlyShopRentModel> get searchShopRent => _searchShopRent.value;

  Rx<List<DropdownItem<String>>> catUserItem = Rx<List<DropdownItem<String>>>([]);

  RxString selectUser = "0".obs;

  final List<String> yearList = ["2019", "2020", "2021", "2022", "2023"];
  final List<String> statusList = ["PAID", "DUE", "PENDING",];
  List<String> months = ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'];

  RxString selectMonth = "".obs;
  RxString selectYear = "".obs;
  RxString selectStatus = "".obs;
  RxString changeStatus = "".obs;
  int count = 0;
  int totalPage = 1;
  @override
  void onInit() async {
    super.onInit();
    scrollController = ScrollController();
    isMonth.value = Get.arguments;
    marketRentProvider = MarketRentProvider();
    await getAllMarketUser();
    await getAllMarketRent();
    scrollController.addListener(_scrollListener);
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
    scrollController.dispose();
  }

  _scrollListener() async {
    if (scrollController.offset >= scrollController.position.maxScrollExtent && !scrollController.position.outOfRange && !isByUserLoading.value) {
      var message = "reach the bottom";
      print(message);
      await getAllMarketRent();
    }
    if (scrollController.offset <= scrollController.position.minScrollExtent && !scrollController.position.outOfRange) {
      var message = "reach the top";
      print('$message');
    }
    // print(scrollController.keepScrollOffset);
    // print(scrollController.offset);
  }

  void filterMarketRent({String status = "", String year = "", String month = ""}) {
    _searchShopRent.value = [];
    if (status != "") {
      _searchShopRent.value = monthlyShopRentList.where((element) => element.status == status).toList();
    } else if (year != "" && month == "") {
      _searchShopRent.value = monthlyShopRentList.where((element) => element.rentYear == year).toList();
    } else if (month != "" && year == "") {
      _searchShopRent.value = monthlyShopRentList.where((element) => element.rentMonth == month).toList();
    } else if (month != "" && year != "") {
      _searchShopRent.value = monthlyShopRentList.where((element) => element.rentMonth == month && element.rentYear == year).toList();
    } else {
      _searchShopRent.value.addAll(monthlyShopRentList);
    }
    // for(var rentModel in monthlyShopRentList){
    //
    // }
  }

  void clearFilter() async {
    selectMonth.value = "";
    selectYear.value = "";
    selectStatus.value = "";
    _searchShopRent.value = [];
    _monthlyShopRentList.value = [];
    await getAllMarketRent();
  }

  Future<void> getAllMarketRent() async {
    if (totalPage >= count) {
      isRefresh(true);
      count++;
    } else {
      return;
    }
    try {
      var getResponse = await marketRentProvider.getMonthlyShopRent(number: count, month: isMonth.value);
      if (getResponse != null) {
        // _rentResponse.value = getResponse;
        _monthlyShopRentList.addAll(getResponse.data == null ? [] : getResponse.data!);
        totalPage = getResponse.meta!.lastPage!;
        isLoading(false);
        isRefresh(false);
        isByUserLoading(false);
      } else {
        print('do not comming data');
      }
    } catch (e) {
      print(e.toString());
    }
    isLoading(false);
    isRefresh(false);
    isByUserLoading(false);
  }

  Future<void> getAllMarketRentByUser(String user) async {
    isLoading(true);
    isByUserLoading(true);
    try {
      var getResponse = await marketRentProvider.getShopRentByUser(user);
      if (getResponse != []) {
        _monthlyShopRentList.value = [];
        _monthlyShopRentList.addAll(getResponse);
        print(monthlyShopRentList.length);
        isLoading(false);
      } else {
        print('do not comming data');
      }
    } catch (e) {
      print(e.toString());
    }
    isLoading(false);
  }

  Future<void> getAllMarketUser() async {
    try {
      var getResponse = await marketRentProvider.getAllUserList();
      if (getResponse != []) {
        _allUserList.value = getResponse;
        print(allUserList.length);
        addCatDropdownList();
        isLoading.value = false;
      } else {
        print('do not comming data');
      }
    } catch (e) {
      print(e.toString());
    }
    isLoading.value = false;
  }

  void addCatDropdownList() {
    catUserItem.value = [];
    catUserItem.value.add(
      DropdownItem(
        value: "0",
        child: Text(
          'Rent shop by user',
          style: TextStyle(fontSize: 14, fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontWeight: FontWeight.w500),
        ),
      ),
    );
    for (var model in allUserList) {
      catUserItem.value.add(
        DropdownItem(
          value: model.id.toString(),
          child: ListTile(
            leading: model.photo == null
                ? Image.asset(
                    "assets/images/profile.png",
                    height: 30,
                    width: 30,
                  )
                : Image.network(
                    model.photo.toString(),
                    height: 30,
                    width: 30,
                  ),
            title: Text(
              "Name: ${model.name}",
              style: const TextStyle(fontSize: 14, fontFamily: 'HindSiliguri', fontWeight: FontWeight.normal),
            ),
            subtitle: Text(
              "Phone: ${model.phone}",
              style: const TextStyle(fontSize: 12, fontFamily: 'HindSiliguri', fontWeight: FontWeight.normal),
            ),
          ),
        ),
      );
    }
  }
}
