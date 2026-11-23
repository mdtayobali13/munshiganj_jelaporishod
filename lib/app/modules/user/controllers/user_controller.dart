import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:market_app/app/data/api_confiq.dart';
import 'package:market_app/app/data/models/district_model.dart';
import 'package:market_app/app/data/models/division_model.dart';
import 'package:market_app/app/data/models/subdistrict_model.dart';
import 'package:market_app/app/data/models/user_profile_model.dart';
import 'package:market_app/app/data/providers/common_provider.dart';
import 'package:market_app/app/data/providers/user_provider.dart';
import 'package:market_app/main.dart';
import 'package:http/http.dart' as http;
import '../../../data/helpers.dart';

class UserController extends GetxController with CommonProvider {
  // late SharedPreferences prefs;
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final fatherNameController = TextEditingController();
  final motherNameController = TextEditingController();
  final phoneController = TextEditingController();
  final nidNoController = TextEditingController();
  final birthIdPassController = TextEditingController();
  final presentAddressController = TextEditingController();
  final permanentAddressController = TextEditingController();
  RxBool isObscure = true.obs;
  RxBool isLoading = true.obs;
  RxString userGender = "".obs;
  RxString dateOfBirth = "".obs;
  File? profilePhoto;
  RxBool prImageSelect = false.obs;
  RxBool nidImageSelect = false.obs;
  File? nidPhoto;

  final _userProfile = UserProfile().obs;
  UserProfile get userProfile => _userProfile.value;

  final _divisionList = <DivisionModel>[].obs;
  List<DivisionModel> get divisionList => _divisionList;

  final _districtList = <DistrictModel>[].obs;
  List<DistrictModel> get districtList => _districtList;

  final _subDistrictList = <SubDistrictModel>[].obs;
  List<SubDistrictModel> get subDistrictList => _subDistrictList;

  RxInt presentDivisionId = 0.obs;
  RxInt presentDistrictId = 0.obs;
  RxInt presentSubDistrictId = 0.obs;

  RxInt permanentDivisionId = 0.obs;
  RxInt permanentDistrictId = 0.obs;
  RxInt permanentSubDistrictId = 0.obs;

  RxBool sameAsPresentAddress = false.obs;

  var isCheak = false.obs;

  @override
  void onInit() async {
    super.onInit();
    print('${pref.getString('user_token')}');
    await getUserProfileData();
    await getDivisionList();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    nameController.dispose();
    fatherNameController.dispose();
    emailController.dispose();
    presentAddressController.dispose();
    permanentAddressController.dispose();
    phoneController.dispose();
    nidNoController.dispose();
    birthIdPassController.dispose();
    motherNameController.dispose();
    dateOfBirth.value = "";
    super.onClose();
  }

  Future<void> getUserProfileData() async {
    isLoading(true);
    var getResponse = await UserProvider().getUserProfile();
    if (getResponse != null) {
      _userProfile.value = getResponse;
      userGender.value = userProfile.gender ?? "";
      phoneController.text = userProfile.phone ?? "";
      emailController.text = userProfile.emal ?? "";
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

  Future<void> getDivisionList() async {
    if (await Helpers.checkInternetConnectivity()) {
      var getResponse = await getAllDivisions();
      if (getResponse != []) {
        _divisionList.value = getResponse;
        print(divisionList.length);
      } else {
        print('dtata not comming');
      }
    } else {
      Get.snackbar('Error', 'No Internet');
    }
  }

  Future<void> getDistrictList(String districtId) async {
    var getResponse = await getAllDistricts(id: districtId);
    _districtList.value = getResponse;
  }

  Future<void> getSubDistrictList(String subDistrictId) async {
    var getResponse = await getAllSubDistricts(id: subDistrictId);
    _subDistrictList.value = getResponse;
  }

  String getDivisionName(int id) {
    String result = "";
    for (var division in divisionList) {
      if (division.id == id) return division.name.toString();
    }
    return result;
  }

  // void selectCancelOrUpdate() {
  //   showDialog(
  //       context: context,
  //       barrierDismissible: true,
  //       builder: (context) {
  //         dialogContext = context;
  //         return AlertDialog(
  //           title: Padding(
  //             padding: const EdgeInsets.all(8.0),
  //             child: Center(
  //                 child: Text(
  //                   "Do you want to update your image ?",
  //                   textAlign: TextAlign.center,
  //                   style: TextStyle(fontSize: 16, fontFamily: 'muli'),
  //                 )),
  //           ),
  //           titlePadding: EdgeInsets.only(top: 20.0),
  //           contentPadding: EdgeInsets.only(top: 0.0, bottom: 20.0),
  //           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
  //           elevation: 5,
  //           content: Container(
  //             width: 50,
  //             height: 50,
  //             child: Row(
  //               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //               children: [
  //                 GestureDetector(
  //                   onTap: () {
  //                     print('cancel');
  //                     Get
  //                       ..back()
  //                       ..back();
  //                     //  Get..back()..back();
  //                   },
  //                   child: Container(
  //                     alignment: Alignment.center,
  //                     height: Get.height * 0.04259,
  //                     width: Get.height * 0.1,
  //                     decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: Colors.transparent, border: Border.all(color: Color(0xffDCDBDB))),
  //                     child: Text(
  //                       "NO",
  //                       style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14, color: Colors.black, shadows: [
  //                         Shadow(
  //                           offset: Offset(0.1, 0.4),
  //                           blurRadius: 0.5,
  //                           color: Colors.white,
  //                         )
  //                       ]),
  //                       textAlign: TextAlign.center,
  //                     ),
  //                   ),
  //                 ),
  //                 GestureDetector(
  //                   onTap: () async {
  //                     print('YES');
  //                     EasyLoading.show();
  //                     final path = await asyncFileUpload(photo!.path);
  //                     Future.delayed(Duration(milliseconds: 1500), () {
  //                       setState(() {
  //                         Utils.avatar_original = path;
  //                       });
  //                     }).then((_) {
  //                       print(Utils.avatar_original);
  //                       EasyLoading.dismiss();
  //                       Get
  //                         ..back()
  //                         ..back();
  //                     });
  //                   },
  //                   child: Container(
  //                     alignment: Alignment.center,
  //                     height: Get.height * 0.04259,
  //                     width: Get.width * 0.2,
  //                     decoration: BoxDecoration(
  //                       borderRadius: BorderRadius.circular(10),
  //                       gradient: LinearGradient(
  //                         colors: [
  //                           Color(0xFFFC3434),
  //                           Color(0xFFC81E26),
  //                         ],
  //                       ),
  //                     ),
  //                     child: Text(
  //                       'YES',
  //                       style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14, color: Colors.white, shadows: [
  //                         Shadow(
  //                           offset: Offset(0.1, 0.4),
  //                           blurRadius: 0.5,
  //                           color: Colors.white,
  //                         )
  //                       ]),
  //                       textAlign: TextAlign.center,
  //                     ),
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ),
  //         );
  //       });
  // }

  Future<void> selectProfileImageFromGallery() async {
    //var path= await ImagePickerHelper().getImage();
    final picker = ImagePicker();
    //final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery, imageQuality: 40);
    if (pickedFile != null) {
      profilePhoto = File(pickedFile.path);
      prImageSelect(true);
    }
  }

  Future<void> selectNidImageFromGallery() async {
    //var path= await ImagePickerHelper().getImage();
    final picker = ImagePicker();
    //final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery, imageQuality: 40);
    if (pickedFile != null) {
      nidPhoto = File(pickedFile.path);
      nidImageSelect(true);
    }
  }

  Future<void> userProfileUpdate() async {
    Map<String, String> headers = {
      'Content-Type': 'multipart/form-data',
      'Authorization': 'Bearer ${pref.getString('user_token')}',
    };

    try {
      EasyLoading.show(dismissOnTap: true, status: "Loading...");
      var request = http.MultipartRequest("POST", Uri.parse(ApiConfig.userProfile));
      //add text fields
      request.fields["name"] = (nameController.text.isEmpty ? userProfile.name : nameController.text)!;
      request.fields["email"] = userProfile.emal ?? "";
      request.fields["phone"] = userProfile.phone ?? "";
      request.fields["nid_no"] = (nidNoController.text.isEmpty ? userProfile.name : nidNoController.text)!;
      request.fields["same_as_present"] = (sameAsPresentAddress.value == false ? 0 : 1)
          .toString(); //implement korte hobe
      request.fields["birth_certificate_no"] = (birthIdPassController.text.isEmpty
          ? userProfile.birthCertificateNo
          : birthIdPassController.text)!;
      request.fields["date_of_birth"] = (dateOfBirth.value == ''
          ? userProfile.dateOfBirth
          : dateOfBirth.value)!; //"2002-02-24",
      request.fields["father_name"] = (fatherNameController.text.isEmpty
          ? userProfile.fatherName
          : fatherNameController.text)!;
      request.fields["mother_name"] = (motherNameController.text.isEmpty
          ? userProfile.motherName
          : motherNameController.text)!;
      request.fields["gender"] = (userGender.value == userProfile.gender ? userProfile.gender : userGender.value)!;

      request.fields["present_division"] =
          (presentDivisionId.value == 0 ? userProfile.preDivision?.id : presentDivisionId.value).toString();
      request.fields["present_district"] =
          (presentDistrictId.value == 0 ? userProfile.preDistrict?.id : presentDistrictId.value).toString();
      request.fields["present_upazila"] =
          (presentSubDistrictId.value == 0 ? userProfile.preUpazila?.id : presentSubDistrictId.value).toString();
      request.fields["present_address"] = (presentAddressController.text.isEmpty
          ? userProfile.preAddress
          : presentAddressController.text)!;
      request.fields["permanent_division"] =
          (permanentDivisionId.value == 0 ? userProfile.perDivision?.id : permanentDivisionId.value).toString();
      request.fields["permanent_district"] =
          (permanentDistrictId.value == 0 ? userProfile.perDistrict?.id : permanentDistrictId.value).toString();
      request.fields["permanent_upazila"] =
          (permanentSubDistrictId.value == 0 ? userProfile.perUpazila?.id : permanentSubDistrictId.value).toString();
      request.fields["permanent_address"] = (permanentAddressController.text.isEmpty
          ? userProfile.perAddress
          : permanentAddressController.text)!;

      request.headers.addAll(headers);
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
      request.send().then((response) async {
        await getUserProfileData();
        print('Profile updated successfully');
        EasyLoading.dismiss();
        EasyLoading.showSuccess("Profile updated successfully");
      });
    } catch (ee) {
      EasyLoading.dismiss();
      print(ee.toString());
      EasyLoading.showError("Profile update fails");
    }
  }
}
