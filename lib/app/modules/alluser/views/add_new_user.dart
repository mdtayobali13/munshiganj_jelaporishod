import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:market_app/app/modules/alluser/controllers/alluser_controller.dart';
import '../../../data/helpers.dart';

class AddNewUser extends StatelessWidget {
  const AddNewUser({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final userController = Get.put(AllUserController());
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text('Add New User'),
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
                controller: userController.nameController,
                textInputAction: TextInputAction.next,
                style: const TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: "Enter user name",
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
                controller: userController.emailController,
                textInputAction: TextInputAction.none,
                style: const TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: "Enter user email",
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
                    color: const Color(0xffD4D5D6).withValues(alpha: 0.7),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                    blurRadius: 20,
                    offset: const Offset(0, 0),
                  ),
                ],
              ),
              child: TextField(
                controller: userController.phoneController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.none,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: "Enter user phone number",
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
                controller: userController.passwordController,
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
                controller: userController.confirmPassController,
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
                controller: userController.passportNumberController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: 'User passport number',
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
                    value: userController.isCheckCode.value,
                    onChanged: (bool? value) {
                      userController.isCheckCode.value = value!;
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
                controller: userController.fatherNameController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: 'Enter user father/Husband name',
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
                controller: userController.motherNameController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: 'Enter user mother name',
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
                controller: userController.nidNoController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: 'User NID number',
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
                controller: userController.religionController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: 'User religion',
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
                controller: userController.birthIdPassController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: 'User birth certificate no ',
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
                  userController.dateOfBirth.value = await Helpers.selectDate(context);
                },
                title: Text("Date of Birth: ${userController.dateOfBirth.value == "" ? "Select Date" : userController.dateOfBirth.value}",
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
                    userController.userGender.value = "Male";
                  },
                  child: Container(
                    // width: 118,
                    width: Get.width * 0.333,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      border: Border.all(color: userController.userGender.value == "Male" ? Colors.red : Colors.black26.withValues(alpha: 0.05)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        userController.userGender.value == "Male"
                            ? const Icon(Icons.radio_button_checked, color: Color(0xFFEC2029))
                            : const Icon(Icons.radio_button_off_rounded, color: Colors.black),
                        const Text("Male", style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 16, fontWeight: FontWeight.bold)),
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
                    width: Get.width * 0.333,
                    decoration: BoxDecoration(
                      border: Border.all(color: userController.userGender.value == "Female" ? Colors.red : Colors.black26.withValues(alpha: 0.05)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        userController.userGender.value == "Female"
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
                    userController.isActive.value = "Yes";
                  },
                  child: Container(
                    // width: 118,
                    width: Get.width * 0.333,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      border: Border.all(color: userController.isActive.value == "Yes" ? Colors.red : Colors.black26.withValues(alpha: 0.05)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        userController.isActive.value == "Yes"
                            ? const Icon(Icons.radio_button_checked, color: Color(0xFFEC2029))
                            : const Icon(Icons.radio_button_off_rounded, color: Colors.black),
                        const Text("Yes", style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    userController.isActive.value = "No";
                  },
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    // width: 118.w,
                    width: Get.width * 0.333,
                    decoration: BoxDecoration(
                      border: Border.all(color: userController.isActive.value == "No" ? Colors.red : Colors.black26.withValues(alpha: 0.05)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        userController.isActive.value == "No"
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
                  userController.prImageSelect.value && userController.profilePhoto != null
                      ? ClipRRect(
                          borderRadius: const BorderRadius.all(Radius.circular(10)),
                          child: Image.file(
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // TextButton(onPressed: () => userController.selectProfileImageFromGallery(),
                      //     child: const Text('Select Profile Image')),
                      TextButton(
                        onPressed: () async {
                          userController.prImageSelect.value = false;
                          userController.profilePhoto = await Helpers.selectImage(ImageSource.gallery);
                          print(userController.profilePhoto?.path.toString());
                          userController.prImageSelect.value = true;
                        },
                        style: TextButton.styleFrom(
                            shape: const RoundedRectangleBorder(
                                side: BorderSide(color: Colors.pinkAccent),
                                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(10), topRight: Radius.circular(10)))),
                        child: const Text('Gallery', style: TextStyle(fontFamily: 'muli', fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                      TextButton(
                        onPressed: () async {
                          userController.prImageSelect.value = false;
                          userController.profilePhoto = await Helpers.selectImage(ImageSource.camera);
                          print(userController.profilePhoto?.path.toString());
                          userController.prImageSelect.value = true;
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
              height: 10,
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
                  userController.nidImageSelect.value && userController.nidPhoto != null
                      ? ClipRRect(
                          borderRadius: const BorderRadius.all(Radius.circular(15)),
                          child: Image.file(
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TextButton(
                        onPressed: () async {
                          userController.nidImageSelect.value = false;
                          userController.nidPhoto = await Helpers.selectImage(ImageSource.gallery);
                          userController.nidImageSelect.value = true;
                        },
                        style: TextButton.styleFrom(
                            shape: const RoundedRectangleBorder(
                                side: BorderSide(color: Colors.pinkAccent),
                                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(10), topRight: Radius.circular(10)))),
                        child: const Text('Gallery', style: TextStyle(fontFamily: 'muli', fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                      TextButton(
                        onPressed: () async {
                          userController.nidImageSelect.value = false;
                          userController.nidPhoto = await Helpers.selectImage(ImageSource.camera);
                          userController.nidImageSelect.value = true;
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
              title: 'New Market User',
              onPressed: () async {
                print("sdkfddfkjvd   kjlfdkgvdf jnbkjd vdjs cnkd viuj iofev d,j  jf dffmg djg gm  s gmfsd f  ");
                await userController.newMarketUserAdded();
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
