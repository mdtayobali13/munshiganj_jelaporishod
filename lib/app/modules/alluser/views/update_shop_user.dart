import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:market_app/app/data/models/user_profile_model.dart';
import 'package:market_app/app/modules/alluser/controllers/alluser_controller.dart';
import '../../../data/helpers.dart';

class UpdateShopUser extends StatelessWidget {
  const UpdateShopUser({super.key, required this.userProfile});
  final UserProfile userProfile;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AllUserController());
    controller.phoneController.text = userProfile.phone ?? "";
    controller.emailController.text = userProfile.emal ?? "";
    controller.nameController.text = userProfile.name ?? "";
    controller.userGender.value = userProfile.gender ?? "Male";
    controller.dateOfBirth.value = userProfile.dateOfBirth ?? "";
    controller.isActive.value = userProfile.isActive == 1 ? "Yes" : "No";
    controller.isCheckCode.value = userProfile.fatherOrHusband == 1 ? true : false;
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text('Update User', style: TextStyle(fontSize: 20, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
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
            const Text("User Name :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
            const SizedBox(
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
                controller: controller.nameController,
                textInputAction: TextInputAction.next,
                style: const TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: userProfile.name ?? "",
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
              height: 10,
            ),
            const Text("User Email :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
            const SizedBox(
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
                controller: controller.emailController,
                textInputAction: TextInputAction.none,
                style: const TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: userProfile.emal ?? "",
                  prefixIcon: Icon(
                    Icons.email,
                    color: Colors.orange.shade500,
                  ),
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const Text("User Phone Number :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
            const SizedBox(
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
                    color: Color(0xffD4D5D6).withValues(alpha: 0.7),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                    blurRadius: 20,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              child: TextField(
                controller: controller.phoneController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.none,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: userProfile.phone ?? "",
                  prefixIcon: Icon(
                    Icons.phone,
                    color: Colors.orange.shade500,
                  ),
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const Text("User Password :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
            const SizedBox(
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
                    color: Color(0xffD4D5D6).withValues(alpha: 0.7),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                    blurRadius: 20,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              child: TextField(
                controller: controller.passwordController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: 'Enter user password',
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const Text("User Confirm Password :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
            const SizedBox(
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
                    color: Color(0xffD4D5D6).withValues(alpha: 0.7),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                    blurRadius: 20,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              child: TextField(
                controller: controller.confirmPassController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: 'Enter user confirm password',
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const Text("User Passport Number :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
            const SizedBox(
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
                    color: Color(0xffD4D5D6).withValues(alpha: 0.7),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                    blurRadius: 20,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              child: TextField(
                controller: controller.passportNumberController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: userProfile.passportNo ?? "",
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Checkbox(
                    checkColor: Colors.red,
                    activeColor: Colors.white,
                    value: controller.isCheckCode.value,
                    onChanged: (bool? value) {
                      controller.isCheckCode.value = value!;
                    }),
                const Text(
                  'Select husband',
                  style: TextStyle(
                    color: Color(0xFF757575),
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            const Text("User Father/Husband Name :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
            const SizedBox(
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
                    color: Color(0xffD4D5D6).withValues(alpha: 0.7),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                    blurRadius: 20,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              child: TextField(
                controller: controller.fatherNameController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: userProfile.fatherName ?? "",
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const Text("User Mother Name :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
            const SizedBox(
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
                    color: Color(0xffD4D5D6).withValues(alpha: 0.7),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                    blurRadius: 20,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              child: TextField(
                controller: controller.motherNameController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: userProfile.motherName ?? "",
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const Text("User NID Number :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
            const SizedBox(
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
                    color: Color(0xffD4D5D6).withValues(alpha: 0.7),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                    blurRadius: 20,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              child: TextField(
                controller: controller.nidNoController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: userProfile.nidNo ?? "",
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const Text("User Religion :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
            const SizedBox(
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
                    color: Color(0xffD4D5D6).withValues(alpha: 0.7),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                    blurRadius: 20,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              child: TextField(
                controller: controller.religionController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: userProfile.religion ?? "",
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const Text("User Birth certificate Number :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
            const SizedBox(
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
                    color: Color(0xffD4D5D6).withValues(alpha: 0.7),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                    blurRadius: 20,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              child: TextField(
                controller: controller.birthIdPassController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: userProfile.birthCertificateNo ?? "",
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const Text("User Birth Date :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
            const SizedBox(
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
                    color: Color(0xffD4D5D6).withValues(alpha: 0.7),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                    blurRadius: 20,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              child: ListTile(
                onTap: () async {
                  controller.dateOfBirth.value = await Helpers.selectDate(context);
                },
                title: Text("Date of Birth: ${controller.dateOfBirth.value == "" ? "Select Date" : controller.dateOfBirth.value}",
                    style: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16)),
                trailing: Icon(Icons.keyboard_arrow_down_rounded, color: Colors.grey.shade400),
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            const Text('Select Gender :', style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () {
                    controller.userGender.value = "Male";
                  },
                  child: Container(
                    // width: 118,
                    width: Get.width * 0.333,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      border: Border.all(color: controller.userGender.value == "Male" ? Colors.red : Colors.black26.withValues(alpha: 0.05)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        controller.userGender.value == "Male"
                            ? const Icon(Icons.radio_button_checked, color: Color(0xFFEC2029))
                            : const Icon(Icons.radio_button_off_rounded, color: Colors.black),
                        const Text("Male", style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    controller.userGender.value = "Female";
                  },
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    // width: 118.w,
                    width: Get.width * 0.333,
                    decoration: BoxDecoration(
                      border: Border.all(color: controller.userGender.value == "Female" ? Colors.red : Colors.black26.withValues(alpha: 0.05)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        controller.userGender.value == "Female"
                            ? const Icon(Icons.radio_button_checked, color: Color(0xFFEC2029))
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
            const Text('Is Active :', style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () {
                    controller.isActive.value = "Yes";
                  },
                  child: Container(
                    // width: 118,
                    width: Get.width * 0.333,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      border: Border.all(color: controller.isActive.value == "Yes" ? Colors.red : Colors.black26.withValues(alpha: 0.05)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        controller.isActive.value == "Yes"
                            ? const Icon(Icons.radio_button_checked, color: Color(0xFFEC2029))
                            : const Icon(Icons.radio_button_off_rounded, color: Colors.black),
                        const Text("Yes", style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    controller.isActive.value = "No";
                  },
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    // width: 118.w,
                    width: Get.width * 0.333,
                    decoration: BoxDecoration(
                      border: Border.all(color: controller.isActive.value == "No" ? Colors.red : Colors.black26.withValues(alpha: 0.05)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        controller.isActive.value == "No"
                            ? Icon(Icons.radio_button_checked, color: Color(0xFFEC2029))
                            : const Icon(Icons.radio_button_off_rounded, color: Colors.black),
                        const Text(
                          "No",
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
            const Text('Select Profile Image :', style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(
              height: 5,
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
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  (controller.prImageSelect.value && controller.profilePhoto != null) || userProfile.photo != null
                      ? ClipRRect(
                          borderRadius: const BorderRadius.all(Radius.circular(10)),
                          child: !controller.prImageSelect.value
                              ? Image(
                                  image: NetworkImage(userProfile.photo.toString()),
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                )
                              : Image.file(
                                  File(controller.profilePhoto!.path),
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TextButton(
                        onPressed: () async {
                          controller.prImageSelect.value = false;
                          controller.profilePhoto = await Helpers.selectImage(ImageSource.gallery);
                          controller.prImageSelect.value = true;
                        },
                        style: TextButton.styleFrom(
                            shape: const RoundedRectangleBorder(
                                side: BorderSide(color: Colors.pinkAccent),
                                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(10), topRight: Radius.circular(10)))),
                        child: const Text('Gallery', style: TextStyle(fontFamily: 'muli', fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                      TextButton(
                        onPressed: () async {
                          controller.prImageSelect.value = false;
                          controller.profilePhoto = await Helpers.selectImage(ImageSource.camera);
                          // print(userController.profilePhoto?.path.toString());
                          controller.prImageSelect.value = true;
                        },
                        style: TextButton.styleFrom(
                            shape: const RoundedRectangleBorder(
                                side: BorderSide(color: Colors.pinkAccent),
                                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(10), topRight: Radius.circular(10)))),
                        child: const Text('Camera', style: TextStyle(fontFamily: 'muli', fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            const Text('Select NID Image :', style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(
              height: 5,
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
                  (controller.nidImageSelect.value && controller.nidPhoto != null) || userProfile.nidImage != null
                      ? ClipRRect(
                          borderRadius: const BorderRadius.all(Radius.circular(15)),
                          child: !controller.nidImageSelect.value
                              ? Image(
                                  image: NetworkImage(userProfile.nidImage.toString()),
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                )
                              : Image.file(
                                  File(controller.nidPhoto!.path),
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TextButton(
                        onPressed: () async {
                          controller.nidImageSelect.value = false;
                          controller.nidPhoto = await Helpers.selectImage(ImageSource.gallery);
                          // print(userController.profilePhoto?.path.toString());
                          controller.nidImageSelect.value = true;
                        },
                        style: TextButton.styleFrom(
                            shape: const RoundedRectangleBorder(
                                side: BorderSide(color: Colors.pinkAccent),
                                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(10), topRight: Radius.circular(10)))),
                        child: const Text('Gallery', style: TextStyle(fontFamily: 'muli', fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                      TextButton(
                        onPressed: () async {
                          controller.nidImageSelect.value = false;
                          controller.nidPhoto = await Helpers.selectImage(ImageSource.camera);
                          // print(userController.profilePhoto?.path.toString());
                          controller.nidImageSelect.value = true;
                        },
                        style: TextButton.styleFrom(
                            shape: const RoundedRectangleBorder(
                                side: BorderSide(color: Colors.pinkAccent),
                                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(10), topRight: Radius.circular(10)))),
                        child: const Text('Camera', style: TextStyle(fontFamily: 'muli', fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Helpers.customButton(
              title: 'Update User',
              onPressed: () async {
                await controller.updateMarketUser(userProfile);
              },
            ),
            const SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    );
  }
}
