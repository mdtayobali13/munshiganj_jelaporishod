import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:market_app/app/data/providers/mixin_test.dart';
import 'package:market_app/main.dart';
import '../../../data/api_confiq.dart';
import '../../../data/models/user_profile_model.dart';
import 'package:http/http.dart' as http;

class AllUserController extends GetxController with MixinTest {
  RxBool isLoading = true.obs;
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final fatherNameController = TextEditingController();
  final motherNameController = TextEditingController();
  final phoneController = TextEditingController();
  final nidNoController = TextEditingController();
  final birthIdPassController = TextEditingController();
  final passportNumberController = TextEditingController();
  final permanentAddressController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPassController = TextEditingController();
  final religionController = TextEditingController();

  RxString userGender = "Male".obs;
  RxString dateOfBirth = "".obs;
  RxString isActive = "Yes".obs;
  File? profilePhoto;
  RxBool prImageSelect = false.obs;
  RxBool nidImageSelect = false.obs;
  RxBool isCheckCode = false.obs;
  File? nidPhoto;

  final _allUserList = <UserProfile>[].obs;
  List<UserProfile> get allUserList => _allUserList;
  @override
  void onInit() async {
    super.onInit();
    await getAllMarketUser();
    printdata();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();

    nameController.dispose();
    emailController.dispose();
    fatherNameController.dispose();
    motherNameController.dispose();
    phoneController.dispose();
    nidNoController.dispose();
    birthIdPassController.dispose();
    passportNumberController.dispose();
    permanentAddressController.dispose();
    passwordController.dispose();
    confirmPassController.dispose();
    religionController.dispose();
  }

  Future<void> getAllMarketUser() async {
    try {
      // var getResponse = await AdminProvider().getAllUserList();
      var getResponse = await getAllUserList();
      if (getResponse != []) {
        _allUserList.value = getResponse;
        pref.setString("all_user", allUserList.length.toString());
        print(allUserList.length);
        isLoading.value = false;
      } else {
        print('do not comming data');
      }
    } catch (e) {
      print(e.toString());
    }
    isLoading.value = false;
  }

  Future<void> newMarketUserAdded() async {
    Map<String, String> headers = {
      'Content-Type': 'multipart/form-data',
      'Authorization': 'Bearer ${pref.getString('user_token')}',
    };

    try {
      EasyLoading.show(dismissOnTap: true, status: "Loading...");
      final request = http.MultipartRequest("POST", Uri.parse(ApiConfig.addNewUser));
      // request.headers['Authorization'] = 'Bearer ${pref.getString('user_token')}';
      request.headers.addAll(headers);
      //add text fields
      request.fields["name"] = nameController.text;
      request.fields["email"] = emailController.text;
      request.fields["phone"] = phoneController.text;
      request.fields["nid_no"] = nidNoController.text.isEmpty ? "" : nidNoController.text;
      request.fields["birth_certificate_no"] = birthIdPassController.text.isEmpty ? "" : birthIdPassController.text;
      request.fields["date_of_birth"] = dateOfBirth.value; //"2002-02-24",
      request.fields["father_name"] = fatherNameController.text.isEmpty ? "" : fatherNameController.text;
      request.fields["mother_name"] = motherNameController.text.isEmpty ? "" : motherNameController.text;
      request.fields["father_or_husband"] = (isCheckCode.value == true ? 1 : 0).toString();
      request.fields["gender"] = userGender.value;
      request.fields["religion"] = religionController.text;
      request.fields["is_active"] = (isActive.value == "Yes" ? 1 : 0).toString();
      request.fields["password"] = passwordController.text;
      request.fields["password_confirmation"] = confirmPassController.text;
      request.fields["passport_no"] = passportNumberController.text;

      if (profilePhoto != null) {
        var convertPhoto = await http.MultipartFile.fromPath("photo", profilePhoto!.path);
        // //add multipart to request
        request.files.add(convertPhoto);
      }
      if (nidPhoto != null) {
        var convertPhoto = await http.MultipartFile.fromPath("nid_image", nidPhoto!.path);
        // //add multipart to request
        request.files.add(convertPhoto);
      }
      final response = await request.send();
      // var responseData = await response.stream.toBytes();
      // print(String.fromCharCodes(responseData));
      EasyLoading.dismiss();
      if (response.statusCode == 200) {
        print('New user added successfully');
        EasyLoading.showSuccess("New user added", duration: const Duration(seconds: 3));
      } else {
        EasyLoading.showToast(
          "User add failed",
          toastPosition: EasyLoadingToastPosition.bottom,
          duration: const Duration(seconds: 3),
        );
      }
    } catch (error) {
      EasyLoading.showToast(
        "User add failed",
        toastPosition: EasyLoadingToastPosition.bottom,
        duration: const Duration(seconds: 3),
      );
      print('Error: $error');
    }
  }

  Future<void> updateMarketUser(UserProfile model) async {
    Map<String, String> headers = {
      'Content-Type': 'multipart/form-data',
      'Authorization': 'Bearer ${pref.getString('user_token')}',
    };
    print("${ApiConfig.baseUrl}admin/market-user/${model.id}/edit");
    EasyLoading.show(status: "Loading...", dismissOnTap: false);
    try {
      final request = http.MultipartRequest(
        "POST",
        Uri.parse("${ApiConfig.baseUrl}admin/market-user/${model.id}/edit"),
      );
      // request.headers['Authorization'] = 'Bearer ${pref.getString('user_token')}';
      request.headers.addAll(headers);
      //add text fields
      request.fields["name"] = (nameController.text.isEmpty ? model.name : nameController.text)!;
      request.fields["email"] = emailController.text;
      request.fields["phone"] = phoneController.text;
      request.fields["nid_no"] = (nidNoController.text.isEmpty ? model.nidNo : nidNoController.text)!;
      request.fields["birth_certificate_no"] = (birthIdPassController.text.isEmpty
          ? model.birthCertificateNo
          : birthIdPassController.text)!;
      request.fields["date_of_birth"] = dateOfBirth.value; //"2002-02-24",
      request.fields["father_name"] = (fatherNameController.text.isEmpty
          ? model.fatherName
          : fatherNameController.text)!;
      request.fields["mother_name"] = (motherNameController.text.isEmpty
          ? model.motherName
          : motherNameController.text)!;
      request.fields["father_or_husband"] = (isCheckCode.value == true ? 1 : 0).toString();
      request.fields["gender"] = userGender.value;
      request.fields["religion"] = (religionController.text.isEmpty ? model.religion : religionController.text)!;
      request.fields["is_active"] = (isActive.value == "Yes" ? 1 : 0).toString();
      request.fields["password"] = passwordController.text;
      request.fields["password_confirmation"] = confirmPassController.text;
      request.fields["passport_no"] = (passportNumberController.text.isEmpty
          ? model.passportNo
          : passportNumberController.text)!;

      if (profilePhoto != null) {
        var convertPhoto = await http.MultipartFile.fromPath("photo", profilePhoto!.path);
        // //add multipart to request
        request.files.add(convertPhoto);
      }
      if (nidPhoto != null) {
        var convertPhoto = await http.MultipartFile.fromPath("nid_image", nidPhoto!.path);
        // //add multipart to request
        request.files.add(convertPhoto);
      }
      final response = await request.send();
      var responseData = await response.stream.toBytes();
      print(String.fromCharCodes(responseData));
      if (response.statusCode == 200) {
        EasyLoading.showSuccess("User Updated Successfully", duration: const Duration(seconds: 3));
        EasyLoading.dismiss();
      } else {
        EasyLoading.showError("User Update Failed", duration: const Duration(seconds: 5));
        EasyLoading.showToast(
          "User Update Failed",
          toastPosition: EasyLoadingToastPosition.bottom,
          duration: const Duration(seconds: 3),
        );
        EasyLoading.dismiss();
      }
    } catch (error) {
      EasyLoading.showToast(
        "User add failed",
        toastPosition: EasyLoadingToastPosition.bottom,
        duration: const Duration(seconds: 3),
      );
      EasyLoading.dismiss();
      print('Error: $error');
    }
  }
}
