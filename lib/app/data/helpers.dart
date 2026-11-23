import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class Helpers {
  Helpers._();

  static bool isUpdateCheck=false;


  static void showSnackbar({String title = '', String message = '', Color colorText = Colors.white, Color backgroundColor = Colors.black54, int seconds = 3}) {
    Get.snackbar(title, message, colorText: colorText, backgroundColor: backgroundColor, snackPosition: SnackPosition.BOTTOM, duration: Duration(seconds: seconds));
  }

  static Future<String> selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2015, 8), lastDate: DateTime(2101));
    if (picked != null) {
      return DateFormat('yyyy-MM-dd').format(picked);
    }
    return DateFormat('yyyy-MM-dd').format(DateTime.now());
  }



  static int differenceBetweenTowDate({required String start, required String end}) => (DateTime.parse(end).difference(DateTime.parse(start)).inDays);



  static Future<File?> selectImage(ImageSource imageSource) async {
    final picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: imageSource, imageQuality: 40);
    if (pickedFile != null) {
      return  File(pickedFile.path);
    }
    return null;
  }

  static String stringToDoubleFixed({required String price, int fixed = 0}) {
    return double.parse(price).toStringAsFixed(fixed);
  }

  static String replaceBanglaNumber(String input) {
    const english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    const bangla = ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];
    for (int i = 0; i < english.length; i++) {
      input = input.replaceAll(english[i], bangla[i]);
    }

    return input;
  }

  static void showMessage({required String title, required String message, required int duration, Color bgColor = Colors.white}) {
    Get.snackbar(title, message, snackPosition: SnackPosition.TOP, backgroundColor: title=="Error"?Colors.red:bgColor, duration: Duration(seconds: duration));
  }

  static Future<void> showComingEmoji() {
    return showGeneralDialog(
        context: Get.context!,
        barrierDismissible: true,
        barrierLabel: MaterialLocalizations.of(Get.context!).modalBarrierDismissLabel,
        barrierColor: Colors.black45,
        transitionDuration: const Duration(milliseconds: 200),
        pageBuilder: (BuildContext buildContext, Animation animation, Animation secondaryAnimation) {
          return Center(
            child: Container(
              width: Get.width - 10,
              height: 400,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.white,
              ),
              child: Column(
                children: [
                  const SizedBox(
                    height: 28,
                  ),
                  Container(
                    color: Colors.white,
                    child: Image.asset(
                      'assets/images/coming_soon.png',
                      fit: BoxFit.cover,
                      height: Get.width / 2.27,
                      width: Get.width / 1.887,
                      filterQuality: FilterQuality.high,
                    ),
                  ),
                  const SizedBox(
                    height: 3,
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      'ফিচারটি শীঘ্রই Market এপে যুক্ত হবে। সাথে থাকার জন্য ধন্যবাদ ।',
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        decoration: TextDecoration.none,
                        color: Color(0xffE6A760),
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                        fontFamily: 'HindSiliguri',
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Center(
                    child: GestureDetector(
                      onTap: () => Get.back(),
                      child: Container(
                        width: 90,
                        height: 40,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(
                            color: Color(0xffE6A760),
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'OK',
                          style: TextStyle(
                            decoration: TextDecoration.none,
                            fontSize: 20,
                            color: Color(0xffE6A760),
                            fontWeight: FontWeight.normal,
                            fontFamily: 'HindSiliguri',
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }

  static InkWell customButton({required String title, required VoidCallback onPressed}) {
    return InkWell(
      splashColor: Colors.deepPurple,
      onTap: onPressed,
      child: Ink(
        padding: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment(0.8, 1),
              colors: <Color>[
                Color(0xff19633B),
                Color(0xff20BF55),
              ],
              tileMode: TileMode.mirror,
            ),
            borderRadius: BorderRadius.circular(8),
            boxShadow: const <BoxShadow>[
              BoxShadow(
                  color: Color.fromRGBO(0, 0, 0, 0.57), //shadow for button
                  blurRadius: 5) //blur radius of shadow
            ]),
        height: 50,
        width: double.maxFinite,
        child: Center(
          child: Text(
            title,
            style: const TextStyle(fontFamily: 'HindSiliguri', color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
  static BoxShadow customBoxShadow() {
    return BoxShadow(
        color: Colors.grey.withValues(alpha: 0.3),
        spreadRadius: 1.0,
        blurRadius: 6,
        offset: const Offset(0, 0));
  }
  static GestureDetector TopRightButton(
      {required VoidCallback onClick,
      required String title,
      LinearGradient btnGradient = const LinearGradient(colors: [
        Color(0xff662D8C),
        Color(0xFFED1E79),
      ])}) {
    return GestureDetector(
      onTap: onClick,
      child: Container(
        height: 40,
        alignment: Alignment.center,
        padding: const EdgeInsets.only(left: 8,right: 8),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(5.0), gradient: btnGradient),
        child: Text(
          title,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white, fontFamily: 'HindSiliguri'),
        ),
      ),
    );
  }

  static Future<void> showDetailsBottomSheet({required String image, required String title, String description = '', required String subTitle}) async {
    return Get.bottomSheet(
      StatefulBuilder(
        builder: (context, setState) {
          return Container(
            height: Get.height * 0.87,
            width: double.maxFinite,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    CircleAvatar(
                      backgroundImage: AssetImage(
                        image,
                      ),
                      radius: 80,
                    ),
                    Text(
                      title,
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          //color: txtColor,
                          fontFamily: 'HindSiliguri'),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Text(
                      description,
                      style: const TextStyle(
                          fontSize: 14,
                          // fontWeight: FontWeight.w700,
                          //color: txtColor,
                          fontFamily: 'HindSiliguri'),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  static Future<bool> checkInternetConnectivity() async {
    final connectivityResult = await Connectivity().checkConnectivity();
    return connectivityResult.first == ConnectivityResult.mobile || connectivityResult.first == ConnectivityResult.wifi;
  }
}
