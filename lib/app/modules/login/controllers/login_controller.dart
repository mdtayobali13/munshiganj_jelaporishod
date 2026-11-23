import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:market_app/app/data/models/admin_dashboard_model.dart';
import 'package:market_app/app/data/models/contract_model.dart';
import 'package:market_app/app/data/models/info_model.dart';
import 'package:market_app/app/data/models/market_model.dart';
import 'package:market_app/app/data/models/officer_model.dart';

import '../../../../main.dart';
import '../../../data/api_confiq.dart';
import '../../../data/helpers.dart';
import '../../../data/providers/common_provider.dart';
import '../../../routes/app_pages.dart';
import 'package:http/http.dart' as http;

class LoginController extends GetxController with CommonProvider {
  LoginController get to => Get.find();
  //late CommonProvider commonProvider;
  final passwordController = TextEditingController();
  final nameController = TextEditingController();
  final confirmPassController = TextEditingController();

  var isObscure = true.obs;
  var isCheak = false.obs;
  var isRemember = false.obs;
  var isLoading = true.obs;
  RxString userType = "customer".obs;
  RxString pass = "".obs;

  // List<MarketModel>test=<MarketModel>[].obs;

  final _marketList = <MarketModel>[].obs;
  List<MarketModel> get marketList => _marketList;

  final _marqueeList = <MarqueModel>[].obs;
  List<MarqueModel> get marqueeList => _marqueeList;

  // final Rx<List<MarketModel>> _shortedNearbyServiceList = Rx<List<MarketModel>>([]);
  // List<MarketModel> get shortedNearbyServiceList => _shortedNearbyServiceList.value;
  final _dashBoardMenu = AdminDashboardModel().obs;
  AdminDashboardModel get dashBoardMenu => _dashBoardMenu.value;

  final _aboutUs = AboutUsModel().obs;
  AboutUsModel get aboutUs => _aboutUs.value;

  final _marketContactDetails = <MarketContactDetail>[].obs;
  List<MarketContactDetail> get marketContactDetails => _marketContactDetails;

  static const String _officersCacheKey = 'cached_officers_v1';
  final _storage = GetStorage();

  final _officers = <Officer>[].obs;
  List<Officer> get officers => _officers;
  final isOfficersLoading = false.obs;
  final officersError = RxnString();

  @override
  void onInit() async {
    super.onInit();
    userType.value = pref.getString('type') ?? "customer";
    nameController.text = pref.getString('user') ?? "";
    passwordController.text = pref.getString('password') ?? "";
    isLoading(false);
    _loadCachedOfficers();
    fetchOfficersData();
  }

  void _loadCachedOfficers() {
    try {
      final cached = _storage.read<List<dynamic>>(_officersCacheKey);
      if (cached != null && cached.isNotEmpty) {
        final parsed = cached
            .whereType<Map>()
            .map((item) => Officer.fromJson(Map<String, dynamic>.from(item)))
            .toList();
        if (parsed.isNotEmpty) {
          _officers.assignAll(parsed);
        }
      }
    } catch (e) {
      log('Failed to read cached officers: $e');
    }
  }

  Future<void> fetchOfficersData({bool isRefresh = false}) async {
    if (_officers.isEmpty && !isRefresh) {
      isOfficersLoading(true);
    }
    officersError.value = null;

    try {
      final fetched = await fetchOfficers();
      _officers.assignAll(fetched);
      await _storage.write(
        _officersCacheKey,
        fetched.map((o) => o.toJson()).toList(),
      );
    } catch (e) {
      log('Failed to fetch officers: $e');
      if (_officers.isEmpty) {
        officersError.value = 'কর্মকর্তাদের তথ্য লোড করা যায়নি। অনুগ্রহ করে আবার চেষ্টা করুন।';
      }
    } finally {
      isOfficersLoading(false);
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    passwordController.dispose();
    confirmPassController.dispose();
    super.onClose();
  }

  void _saveCredentials() async {
    await pref.setString('type', userType.value);
    await pref.setString('user', nameController.text);
    await pref.setString('password', passwordController.text);
    print('save');
  }

  Future<void> userLogin() async {
    print('call login');
    if (passwordController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter password',
        duration: const Duration(seconds: 2),
        snackPosition: SnackPosition.TOP,
      );
      return;
    }
    if (nameController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter user name',
        duration: const Duration(seconds: 2),
        snackPosition: SnackPosition.TOP,
      );
      return;
    }

    if (isRemember.value == true) {
      _saveCredentials();
    }

    try {
      EasyLoading.show(dismissOnTap: true,status: "Loading...");
      String postUrl = userType.value == 'customer' ? ApiConfig.userLogin : ApiConfig.adminLogin;
      Map<String, dynamic> bodyJson = {"email": nameController.text, "password": passwordController.text};

      log("$postUrl $bodyJson");
      var response = await http.post(Uri.parse(postUrl), body: bodyJson);
      final map = jsonDecode(response.body);
      log(response.statusCode.toString());
      log(response.body);
      EasyLoading.dismiss();
      if (response.statusCode == 200 && map["status"]) {
        await Future.wait([
          pref.setInt('initScreen', 1),
          pref.setString('user_token', map["token"]),
          pref.setString('user_name', map["user"]["name"] ?? ""),
          pref.setInt('user_id', map["user"]["id"] ?? 0),
          pref.setString('user_email', map["user"]["emal"] ?? ""),
          pref.setString('user_phone', map["user"]["phone"] ?? ""),
          pref.setString('user_photo', map["user"]["photo"] ?? ""),
          pref.setString('user_type', userType.value),
        ]);
        if (userType.value == 'customer') {
          Get.offAllNamed(Routes.CUSTOMER_HOME);
        } else {
          Get.offAllNamed(Routes.ADMIN_HOME);
        }
        EasyLoading.showSuccess("Successfully Login");
      } else {

        print(map["message"]);
        Helpers.showMessage(title: 'Error', message: map["message"], bgColor: Colors.redAccent, duration: 4);
      }
    } catch (exception) {
      log('$exception');
    }
  }

  Future<void> getAllMarketData() async {
    isLoading(true);
    if (await Helpers.checkInternetConnectivity()) {
      var getResponse = await getMarketList();
      if (getResponse != []) {
        _marketList.value = getResponse;
      }
    } else {
      Helpers.showMessage(title: "Error", message: 'No Internet', duration: 3, bgColor: Colors.red);
    }

    isLoading(false);
  }

  Future<void> getDashboardData2() async {
    isLoading(true);

    var getResponse = await getDashboardData();
    if (getResponse != null) {
      _dashBoardMenu.value = getResponse;
    }

    isLoading(false);
  }

  Future<void> getABoutUs2() async {
    isLoading(true);

    var getResponse = await getAboutUs();
    if (getResponse != null) {
      _aboutUs.value = getResponse;
    }

    isLoading(false);
  }

  Future<void> getContactUS2() async {
    isLoading(true);

    var getResponse = await getContactUs();
    _marketContactDetails.value = getResponse;

    isLoading(false);
  }

  Future<void> getAllMarquee() async {
    isLoading(true);
    try {
      var getResponse = await getAllMarqueCommon();

      if (getResponse != []) {
        _marqueeList.value = getResponse;
      }
    } catch (e) {
      print(e.toString());
    }

    isLoading(false);
  }
}
