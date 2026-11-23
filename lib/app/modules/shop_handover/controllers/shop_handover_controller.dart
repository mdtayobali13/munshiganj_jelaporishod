import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:market_app/app/data/api_confiq.dart';
import 'package:market_app/app/data/models/handover_model.dart';
import 'package:market_app/app/data/models/market_model.dart';
import '../../../../main.dart';
import '../../../data/models/handover_info_model.dart';
import '../../../data/models/shop_model.dart';
import '../../../data/providers/admin_provider.dart';
import '../../../data/providers/handover_shop_provider.dart';
import 'package:http/http.dart' as http;

class ShopHandoverController extends GetxController {
  final _allHandoverList = <HandoverModel>[].obs;
  List<HandoverModel> get allHandoverList => _allHandoverList;

  final descriptionController = TextEditingController();
  final brotherController = TextEditingController();
  final relationController = TextEditingController();
  final sisterController = TextEditingController();

  final receiveNoController = TextEditingController();
  final bankDraftNoController = TextEditingController();
  final bankNameController = TextEditingController();
  final branchNameController = TextEditingController();
  final transactionMobileController = TextEditingController();
  final transactionIdController = TextEditingController();
  final referenceNoController = TextEditingController();
  final reasonController = TextEditingController();

  ScrollController scrollController = ScrollController();

  RxString transfer_date = "Select date".obs;
  RxString date_of_death = "Select date".obs;

  // RxString? incrementYears;
  final List<String> listitems = ["Father", "Mother", "Brother", "Sister"];

  RxString relation = "".obs;
  RxString marketId = "".obs;
  RxString shopId = "".obs;
  RxString userId = "".obs;

  RxString transferDate = DateFormat('yyyy-MM-dd').format(DateTime.now()).obs;
  RxString paymentType = "Bank".obs;
  RxString paymentDate = DateFormat('yyyy-MM-dd').format(DateTime.now()).obs;
  File? draftImage;
  RxBool isImageSelect = false.obs;

  final _allShopList = <ShopModel>[].obs;
  List<ShopModel> get allShopList => _allShopList;

  final _allMarketList = <MarketModel>[].obs;
  List<MarketModel> get allMarketList => _allMarketList;

  final _allUserList = <User>[].obs;
  List<User> get allUserList => _allUserList;

  RxBool warishSanadImageSelect = false.obs;
  RxBool noObjectionCertificateImageSelect = false.obs;
  RxBool isCheckCode = false.obs;

  RxBool isLoading = true.obs;
  RxBool isRefresh = false.obs;
  RxString url = "".obs;
  RxString title = "".obs;
  RxString type = "".obs;
  File? noObjectionCertificate;
  File? warishSanad;

  int count = 1;
  int totalPage = 1;
  @override
  void onInit() async {
    super.onInit();
    print(Get.arguments);
    type.value = Get.arguments.toString();
    if (Get.arguments == "approve") {
      url.value = ApiConfig.allApprovedList;
      title.value = "Approve Handover";
    } else if (Get.arguments == "direct") {
      url.value = ApiConfig.directHandoverList;
      title.value = "Direct Handover";
    } else if (Get.arguments == "warish-transfer-list") {
      url.value = ApiConfig.warishHandoverList;
      title.value = "Warish Transfer";
    } else {
      url.value = ApiConfig.oneToOneHandoverList;
      title.value = "One To One Handover";
    }
    scrollController = ScrollController();
    scrollController.addListener(_scrollListener);
    await getAllHandoverList(url.value);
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
    if (scrollController.offset > 10) {
      //isShowAppBar.value = true;
    } else {
      // isShowAppBar.value = false;
      SystemChrome.setEnabledSystemUIMode(
        SystemUiMode.edgeToEdge,
        // overlays: [
        //   SystemUiOverlay.bottom,
        //   // SystemUiOverlay.top,
        // ],
      );
    }

    if (scrollController.offset >= scrollController.position.maxScrollExtent && !scrollController.position.outOfRange) {
      var message = "reach the bottom";
      print(message);
      await getAllHandoverList(url.value);
    }
    if (scrollController.offset <= scrollController.position.minScrollExtent && !scrollController.position.outOfRange) {
      var message = "reach the top";
      print('$message');
    }
    print(scrollController.keepScrollOffset);
    print(scrollController.offset);
  }

  Future<void> getAllMarketData() async {
    isLoading(true);
    try {
      var getResponse = await AdminProvider().getAllMarketList(internet);
      if (getResponse != []) {
        _allMarketList.value = getResponse;
        print(allMarketList.length);
      } else {
        print('do not comming data');
      }
    } catch (e) {
      print(e.toString());
    }
    isLoading(false);
  }

  Future<void> getAllShopData(int id) async {
    try {
      var getResponse = await AdminProvider().getAllShopList(id);
      if (getResponse != []) {
        _allShopList.value = getResponse;
      } else {
        print('do not comming data');
      }
    } catch (e) {
      print(e.toString());
    }
  }


  Future<void> getAllHandoverList(url) async {
    if (totalPage >= count) {
      isRefresh(true);
      url = url + "?page=$count";
      count++;
    } else {
      return;
    }
    try {
      var getResponse = await HandoverShopProvider().getHandoverResponse(url);
      if (getResponse != null) {
        _allHandoverList.addAll(getResponse.data!);
        totalPage = getResponse.meta!.lastPage!;
        print(allHandoverList.length);
        isLoading(false);
        isRefresh(false);
      } else {
        isLoading(false);
        isRefresh(false);
        print('don not comming data');
      }
    } catch (e) {
      isLoading(false);
      isRefresh(false);
      print(e.toString());
    }
  }

  Future<void> selectImageFromGallery() async {
    final picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery, imageQuality: 40);
    if (pickedFile != null) {
      draftImage = File(pickedFile.path);
      isImageSelect(true);
    }
  }

  Future<void> getAllUser() async {
    try {
      var getResponse = await AdminProvider().getAllUser();
      if (getResponse != []) {
        _allUserList.value = getResponse;
        print(allUserList.length);
      } else {
        print('do not comming data');
      }
    } catch (e) {
      print(e.toString());
    }
  }

  Future<void> approveShopTransfer() async {
    Map<String, String> headers = {
      'Content-Type': 'multipart/form-data',
      'Authorization': 'Bearer ${pref.getString('user_token')}',
    };
    EasyLoading.show(dismissOnTap: false);
    try {
      final int startingIndex = listitems.indexOf(relation.value);
      // print(startingIndex);

      final request = http.MultipartRequest("POST", Uri.parse(ApiConfig.storeHandoverShop));
      request.headers.addAll(headers);

      request.fields["market_id"] = marketId.value;
      request.fields["shop_rent_detail_id"] = shopId.value;
      request.fields["warish_user"] = userId.value;
      request.fields["transfer_date"] = transfer_date.value == "Select date" ? "" : transfer_date.value; //"2002-02-24",
      request.fields["date_of_death"] = date_of_death.value == "Select date" ? "" : date_of_death.value;
      request.fields["total_brother"] = brotherController.text.isEmpty ? "0" : brotherController.text;
      request.fields["total_sister"] = sisterController.text.isEmpty ? "0" : sisterController.text;
      request.fields["relation"] = "${startingIndex + 1}"; //relation.value;
      request.fields["description"] = descriptionController.text.isEmpty ? "" : descriptionController.text;

      if (warishSanad != null) {
        var convertPhoto = await http.MultipartFile.fromPath("warish_sanad", warishSanad!.path);
        request.files.add(convertPhoto);
      }
      if (noObjectionCertificate != null) {
        var convertPhoto = await http.MultipartFile.fromPath("no_objection_certificate", noObjectionCertificate!.path);
        // //add multipart to request
        request.files.add(convertPhoto);
      }
      print(request.toString());
      final response = await request.send();
      var responseData = await response.stream.toBytes();
      var data = jsonDecode(String.fromCharCodes(responseData));
      print(data);
      if (response.statusCode == 200 && data["status"]) {
        EasyLoading.showSuccess("Warish Transfer Successfully", duration: const Duration(seconds: 3));
      } else {
        EasyLoading.showToast(data["message"], toastPosition: EasyLoadingToastPosition.bottom, duration: const Duration(seconds: 3));
      }
    } catch (error) {
      EasyLoading.showToast("Warish Transfer failed", toastPosition: EasyLoadingToastPosition.bottom, duration: const Duration(seconds: 3));
      print('Error: $error');
    }
  }
}
