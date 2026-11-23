import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

import '../../../data/helpers.dart';
import '../../../data/models/contract_model.dart';
import '../../../data/providers/home_setting_provider.dart';

class HomeSettingController extends GetxController {
  final designationController = TextEditingController();
  final addressController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final textController = TextEditingController();
  final urlController = TextEditingController();

  late HomeSettingsProvider homeSettingsProvider;

  RxString selectRadio = "Yes".obs;
  RxString title = "".obs;

  RxBool isContractLoading = true.obs;
  RxBool isMarqueLoading = true.obs;

  final _contractList = <ContractModel>[].obs;
  List<ContractModel> get contractList => _contractList;
  List<ContractModel> contracts = [];

  final _marqueList = <MarqueModel>[].obs;
  List<MarqueModel> get marqueList => _marqueList;
  List<MarqueModel> marques = [];

  @override
  void onInit() async {
    super.onInit();
    homeSettingsProvider = HomeSettingsProvider();
    print(Get.arguments);

    title.value = Get.arguments as String;
    if (title.value == "Contract info") {
      await getAllContractList();
    } else {
      await getAllMarqueList();
    }
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
    designationController.clear();
    emailController.clear();
    phoneController.clear();
    addressController.clear();
    descriptionController.clear();
    nameController.clear();
  }

  Future<void> getAllContractList() async {
    var getResponse = await homeSettingsProvider.getAllContract();
    if (getResponse != []) {
      _contractList.value = getResponse;
      print(contractList.length);
      for (var c in contractList) {
        if (c.status == 1) {
          contracts.add(c);
        }
      }
    } else {
      print('dtata not comming');
    }
    isContractLoading(false);
  }

  Future<void> getAllMarqueList() async {
    var getResponse = await homeSettingsProvider.getAllMarque();
    if (getResponse != []) {
      _marqueList.value = getResponse;
      for (var m in marqueList) {
        if (m.status == 1) {
          marques.add(m);
        }
      }
    } else {
      print('dtata not comming');
    }
    isMarqueLoading(false);
  }

  Future<void> createContract() async {
    EasyLoading.show(status: "creating..");
    final model = {
      "designation": designationController.text,
      "address": addressController.text,
      "phone": phoneController.text,
      "email": emailController.text,
      "status": selectRadio.value == "Yes" ? 1 : 0
    };
    var getResponse = await homeSettingsProvider.createContract(model);

    await getAllContractList();
    if (getResponse['status'] == true) {
      EasyLoading.dismiss();
      Get.back();
      Helpers.showSnackbar(
        title: "Message",
        message: getResponse['message'],
      );
      designationController.clear();
      emailController.clear();
      phoneController.clear();
      addressController.clear();
    } else {
      EasyLoading.dismiss();
    }
  }

  Future<void> updateContract(ContractModel model) async {
    EasyLoading.show(status: "updating..");
    final map = {
      "designation": designationController.text.isEmpty ? model.designation : designationController.text,
      "address": addressController.text.isEmpty ? model.address : addressController.text,
      "phone": phoneController.text.isEmpty ? model.phone : phoneController.text,
      "email": emailController.text.isEmpty ? model.email : emailController.text,
      "status": selectRadio.value == "Yes" ? 1 : 0
    };
    var getResponse = await homeSettingsProvider.updateContract(model.id!, map);

    if (getResponse['status'] == true) {
      await getAllContractList();
      EasyLoading.dismiss();
      Get.back();
      Helpers.showSnackbar(
        title: "Message",
        message: getResponse['message'],
      );
      designationController.clear();
      emailController.clear();
      phoneController.clear();
      addressController.clear();
    } else {
      EasyLoading.dismiss();
    }
  }

  Future<void> deleteContract(ContractModel model) async {
    EasyLoading.show(status: "Deleting..");
    final map = {
      "designation": model.designation,
      "address": model.address,
      "phone": model.phone,
      "email": model.email,
      "status": 0
    };
    await homeSettingsProvider.updateContract(model.id!, map);
    await getAllContractList();
    EasyLoading.dismiss();
  }

  Future<void> createMarque() async {
    EasyLoading.show(status: "Creating..", dismissOnTap: true);
    final model = {
      "name": nameController.text,
      "text": textController.text,
      "url": urlController.text,
      "status": selectRadio.value == "Yes" ? 1 : 0
    };
    await homeSettingsProvider.createMarque(model);
    await getAllMarqueList();
    textController.clear();
    nameController.clear();
    urlController.clear();
    EasyLoading.dismiss();
    Get.back();
  }

  Future<void> updateMarque(MarqueModel model) async {
    EasyLoading.show(status: "Updating..");

    final map = {
      "name": nameController.text.isEmpty ? model.name : nameController.text,
      "text": textController.text.isEmpty ? model.text : textController.text,
      "url": urlController.text.isEmpty ? model.url : urlController.text,
      "status": selectRadio.value == "Yes" ? 1 : 0
    };
    var getResponse = await homeSettingsProvider.updateMarque(model.id!, map);
    if (getResponse['status'] == true) {
      textController.clear();
      nameController.clear();
      urlController.clear();
    }
    await getAllMarqueList();
    EasyLoading.dismiss();
    Get.back();
    Helpers.showSnackbar(
      title: "Message",
      message: getResponse['message'],
    );
  }

  Future<void> deleteMarque(MarqueModel model) async {
    EasyLoading.show(status: "Deleting..");

    final map = {"name": model.name, "text": model.text, "url": model.url, "status": 0};
    var getResponse = await homeSettingsProvider.updateMarque(model.id!, map);
    if (getResponse['status'] == true) {
      await getAllMarqueList();
      EasyLoading.dismiss();
      Helpers.showSnackbar(
        title: "Message",
        message: getResponse['message'],
      );
    } else {
      EasyLoading.dismiss();
      Helpers.showSnackbar(
        title: "Message",
        message: "Not deleting",
      );
    }
  }
}
