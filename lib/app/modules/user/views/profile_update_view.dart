import 'dart:io';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:market_app/app/data/models/district_model.dart';
import 'package:market_app/app/data/models/division_model.dart';
import 'package:market_app/app/data/models/subdistrict_model.dart';
import 'package:market_app/app/modules/user/controllers/user_controller.dart';

import '../../../data/helpers.dart';
import '../../../theme/app_colors.dart';

class ProfileUpdate extends StatelessWidget {
  const ProfileUpdate({super.key, required this.userController});
 final UserController userController;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text('Profile Update'),
        centerTitle: true,
        leading: IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(
              Icons.arrow_back_ios,
              color: Colors.black,
            )),
      ),
      body: Obx(
        () => ListView(
          physics: const ClampingScrollPhysics(),
          padding: const EdgeInsets.all(20),
          shrinkWrap: true,
          children: [
            const SizedBox(
              height: 15.0,
            ),

            Container(
              padding: const EdgeInsets.all(10),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xffD4D5D6).withValues(alpha: 0.7),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                    blurRadius: 20,
                    offset: const Offset(0, 0),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  userController.prImageSelect.value || userController.userProfile.photo != null
                      ? ClipRRect(
                          borderRadius: const BorderRadius.all(Radius.circular(10)),
                          child: !userController.prImageSelect.value
                              ? Image(
                                  image: NetworkImage(userController.userProfile.photo.toString()),
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                )
                              : Image.file(
                                  File(userController.profilePhoto!.path),
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                ),
                        )
                      : const Image(
                          image: AssetImage("assets/images/gallery_icon.png"),
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                        ),
                  TextButton(
                      onPressed: () => userController.selectProfileImageFromGallery(),
                      child: const Text('Select Profile Image'))
                ],
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              height: 55,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xffD4D5D6).withValues(alpha: 0.7),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                    blurRadius: 20,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              child: TextField(
                controller: userController.nameController,
                textInputAction: TextInputAction.next,
                style: const TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: userController.userProfile.name ?? "",
                  prefixIcon: Icon(
                    Icons.manage_accounts_outlined,
                    color: Colors.orange.shade500,
                  ),
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
//hintStyle: const TextStyle(color: Colors.orangeAccent),
                ),
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            Container(
              height: 55,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xffD4D5D6).withValues(alpha: 0.7),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                    blurRadius: 20,
                    offset: const Offset(0, 0),
                  ),
                ],
              ),
              child: TextField(
                controller: userController.emailController,
                enabled: false,
                textInputAction: TextInputAction.none,
                style: const TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  // hintText: "${userController.userProfile.emal}",
                  prefixIcon: Icon(
                    Icons.email,
                    color: Colors.orange.shade500,
                  ),
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            Container(
              height: 55,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xffD4D5D6).withValues(alpha: 0.7),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                    blurRadius: 20,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              child: TextField(
                controller: userController.phoneController,
                enabled: false,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.none,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  // hintText: "${userController.userProfile.phone}",
                  prefixIcon: Icon(
                    Icons.phone,
                    color: Colors.orange.shade500,
                  ),
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            Container(
              height: 55,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xffD4D5D6).withValues(alpha: 0.7),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                    blurRadius: 20,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              child: TextField(
                controller: userController.fatherNameController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: 'Father: ${userController.userProfile.fatherName ?? ""}',
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            Container(
              height: 55,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xffD4D5D6).withValues(alpha: 0.7),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                    blurRadius: 20,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              child: TextField(
                controller: userController.motherNameController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: 'Mother: ${userController.userProfile.motherName ?? ""}',
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            Container(
              height: 55,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xffD4D5D6).withValues(alpha: 0.7),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                    blurRadius: 20,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              child: TextField(
                controller: userController.nidNoController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: 'NID: ${userController.userProfile.nidNo ?? ""}',
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            Container(
              height: 55,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xffD4D5D6).withValues(alpha: 0.7),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                    blurRadius: 20,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              child: TextField(
                controller: userController.birthIdPassController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: 'Birth no: ${userController.userProfile.birthCertificateNo ?? ""}',
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            Container(
              height: 55,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xffD4D5D6).withValues(alpha: 0.7),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                    blurRadius: 20,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              child: Material(
                child: ListTile(
                  onTap: () async {
                    userController.dateOfBirth.value = await Helpers.selectDate(context);
                  },
                  title: Text(
                      "Date of Birth: ${userController.dateOfBirth.value == "" ? userController.userProfile.dateOfBirth ?? "Select Date" : userController.dateOfBirth.value}",
                      style: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16)),
                  trailing: Icon(Icons.keyboard_arrow_down_rounded, color: Colors.grey.shade400),
                ),
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            const Text('Select Gender',
                style: TextStyle(fontFamily: 'muli', fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                InkWell(
                  onTap: () {
                    userController.userGender.value = "Male";
                  },
                  child: Container(
                    // width: 118,
                    width: Get.width * 0.287,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: userController.userGender.value == "Male"
                              ? Colors.red
                              : Colors.black26.withValues(alpha: 0.05)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        userController.userGender.value == "Male"
                            ? const Icon(Icons.radio_button_checked, color: Color(0xFFEC2029))
                            : const Icon(Icons.radio_button_off_rounded, color: Colors.black),
                        const Text("Male",
                            style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    userController.userGender.value = "Female";
                  },
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    // width: 118.w,
                    width: Get.width * 0.287,
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: userController.userGender.value == "Female"
                              ? Colors.red
                              : Colors.black26.withValues(alpha: 0.05)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        userController.userGender.value == "Female"
                            ?  Icon(Icons.radio_button_checked, color: AppColors.sea.shade500,)
                            : const Icon(Icons.radio_button_off_rounded, color: Colors.black),
                        const Text(
                          "Female",
                          style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 16,
            ),
            Container(
              padding: EdgeInsets.all(10),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xffD4D5D6).withValues(alpha: 0.7),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                    blurRadius: 20,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  userController.nidImageSelect.value || userController.userProfile.photo != null
                      ? ClipRRect(
                          borderRadius: const BorderRadius.all(Radius.circular(15)),
                          child: !userController.nidImageSelect.value
                              ? Image(
                                  image: NetworkImage(userController.userProfile.nidImage.toString()),
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                )
                              : Image.file(
                                  File(userController.nidPhoto!.path),
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                ),
                        )
                      : const Image(
                          image: AssetImage("assets/images/gallery_icon.png"),
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                        ),
                  TextButton(
                      onPressed: () => userController.selectNidImageFromGallery(),
                      child: const Text('Select NID Image'))
                ],
              ),
            ),

            // customButton(
            //   title: 'Profile Update',
            //   onPress: () {},
            // ),
            SizedBox(
              height: 16,
            ),
            const Text(
              'Present Address',
              style:
                  TextStyle(fontFamily: 'HindSiliguri', color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
            ),
          /*  DropdownSearch<DivisionModel>(
              popupProps: const PopupProps.menu(
                showSearchBox: true,
              ),
              enabled: true,

              items: userController.divisionList,
              dropdownDecoratorProps: DropDownDecoratorProps(
                dropdownSearchDecoration: InputDecoration(
                    labelText: userController.userProfile.preDivision?.name ?? "Division",
                    hintText: "Select Division",
                    filled: true,
                    enabledBorder: OutlineInputBorder()),
              ),
              itemAsString: (DivisionModel? item) => item!.name!.toString(),
              onChanged: (DivisionModel? value) {
                print(value!.id.toString());
                userController.presentDivisionId.value = value.id!;
                userController.getDistrictList(value.id.toString());
              },
            ),*/
            DropdownSearch<DivisionModel>(
              popupProps: const PopupProps.menu(
                showSearchBox: true,
              ),
              enabled: true,
              items: (filter, infiniteScrollProps) => userController.divisionList,
              decoratorProps: DropDownDecoratorProps(
                decoration: InputDecoration(
                  labelText: userController.userProfile.preDivision?.name ?? "Division",
                  hintText: "Select Division",
                  filled: true,
                  enabledBorder: const OutlineInputBorder(),
                ),
              ),
              itemAsString: (DivisionModel? item) => item?.name ?? '',
              onSelected: (DivisionModel? value) {
                if (value != null) {
                  print(value.id.toString());
                  userController.presentDivisionId.value = value.id!;
                  userController.getDistrictList(value.id.toString());
                }
              },
            ),
            SizedBox(
              height: Get.height * 0.02083,
            ),

            DropdownSearch<DistrictModel>(
              popupProps: const PopupProps.menu(
                showSearchBox: true,
              ),
              enabled: userController.districtList.isEmpty ? false : true,
              items: (filter, loadProps) => userController.districtList,
              decoratorProps: DropDownDecoratorProps(
                decoration: InputDecoration(
                  labelText: userController.userProfile.preDistrict?.name ?? "District",
                  hintText: "Select District",
                  filled: true,
                  enabledBorder: const OutlineInputBorder(),
                ),
              ),

              itemAsString: (DistrictModel? item) => item!.name!.toString(),
              onSelected: (DistrictModel? value) {
                print(value!.id.toString());
                userController.presentDistrictId.value = value.id!;
                userController.getSubDistrictList(value.id.toString());
              },
            ),
            SizedBox(
              height: Get.height * 0.02083,
            ),
            DropdownSearch<SubDistrictModel>(
              popupProps: const PopupProps.menu(
                showSearchBox: true,
              ),
              enabled: userController.subDistrictList.isEmpty ? false : true,
              items: (filter, loadProps) => userController.subDistrictList,
              decoratorProps: DropDownDecoratorProps(
                decoration: InputDecoration(
                  labelText: userController.userProfile.preUpazila?.name ?? "Upazila",
                  hintText: "Select SubDistrict",
                  filled: true,
                  enabledBorder: const OutlineInputBorder(),
                ),
              ),
              itemAsString: (SubDistrictModel? item) => item!.name!.toString(),
              onSelected: (SubDistrictModel? value) {
                print(value!.id.toString());
                userController.presentSubDistrictId.value = value.id!;
                userController.getSubDistrictList(value.id.toString());
              },
            ),
            SizedBox(
              height: Get.height * 0.02083,
            ),
            Container(
              height: 120,
              alignment: Alignment.topLeft,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xffD4D5D6).withValues(alpha: 0.7),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                    blurRadius: 20,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              child: TextField(
                controller: userController.presentAddressController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: userController.userProfile.preAddress ?? "Write your address details",
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                ),
              ),
            ),
            SizedBox(
              height: Get.height * 0.02083,
            ),
            const Text(
              'Permanent Address',
              style:
                  TextStyle(fontFamily: 'HindSiliguri', color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: Get.height * 0.01,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Checkbox(
                    checkColor: Colors.red,
                    activeColor: Colors.white,
                    value: userController.sameAsPresentAddress.value,
                    onChanged: (bool? value) {
                      userController.sameAsPresentAddress.value = value!;
                    }),
                const Text(
                  ' Same as present address',
                  style: TextStyle(color: Color(0xFF757575), fontFamily: 'HindSiliguri', fontSize: 16),
                ),
                // TextButton(
                //     onPressed: () {
                //       setState(() {
                //         isCheckCode =!isCheckCode;
                //       });
                //     },
                //     child:  Text(
                //       'I have a privilege code',
                //       style: TextStyle(
                //         color: Color(0xFF757575),
                //         fontWeight: FontWeight.w800,
                //       ),
                //     ),),
              ],
            ),
            SizedBox(
              height: Get.height * 0.02083,
            ),
            DropdownSearch<DivisionModel>(
              popupProps: const PopupProps.menu(
                showSearchBox: true,
              ),
              enabled: true,
              items: (filter, loadProps) => userController.divisionList,
              decoratorProps: DropDownDecoratorProps(
                decoration: InputDecoration(
                    labelText: userController.userProfile.perDivision?.name ?? "Division",
                    hintText: "Select Division",
                    filled: true,
                    enabledBorder: const OutlineInputBorder()),
              ),
              itemAsString: (DivisionModel? item) => item!.name!.toString(),
              onSelected: (DivisionModel? value) {
                print(value!.id.toString());
                userController.permanentDivisionId.value = value.id!;
                userController.getDistrictList(value.id.toString());
              },
            ),
            SizedBox(
              height: Get.height * 0.02083,
            ),
            DropdownSearch<DistrictModel>(
              popupProps: const PopupProps.menu(
                showSearchBox: true,
              ),
              enabled: userController.districtList.isEmpty ? false : true,
              items:(filter, loadProps) =>  userController.districtList,
              decoratorProps: DropDownDecoratorProps(
                decoration: InputDecoration(
                    labelText: userController.userProfile.perDistrict?.name ?? "District",
                    hintText: "Select District",
                    filled: true,
                    enabledBorder: const OutlineInputBorder()),
              ),
              itemAsString: (DistrictModel? item) => item!.name!.toString(),
              onSelected: (DistrictModel? value) {
                print(value!.id.toString());
                userController.permanentDistrictId.value = value.id!;
                userController.getSubDistrictList(value.id.toString());
              },
            ),
            SizedBox(
              height: Get.height * 0.02083,
            ),
            DropdownSearch<SubDistrictModel>(
              popupProps: const PopupProps.menu(
                showSearchBox: true,
              ),
              enabled: userController.subDistrictList.isEmpty ? false : true,
              items:(filter, loadProps) =>  userController.subDistrictList,
              decoratorProps: DropDownDecoratorProps(
                decoration: InputDecoration(
                    labelText: userController.userProfile.perUpazila?.name ?? "Upazila",
                    hintText: "Select SubDistrict",
                    filled: true,
                    enabledBorder: const OutlineInputBorder()),
              ),
              itemAsString: (SubDistrictModel? item) => item!.name!.toString(),
              onSelected: (SubDistrictModel? value) {
                print(value!.id.toString());
                userController.permanentSubDistrictId.value = value.id!;
                userController.getSubDistrictList(value.id.toString());
              },
            ),
            SizedBox(
              height: Get.height * 0.02083,
            ),
            Container(
              height: 120,
              alignment: Alignment.topLeft,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xffD4D5D6).withValues(alpha: 0.7),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                    blurRadius: 20,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              child: TextField(
                controller: userController.permanentAddressController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: userController.userProfile.perAddress ?? "Write your address details",
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Helpers.customButton(
              title: 'Update Profile',
              onPressed: userController.userProfileUpdate,
            ),
          ],
        ),
      ),
    );
  }
}
