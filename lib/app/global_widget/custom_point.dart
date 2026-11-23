import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomPoint extends StatelessWidget {
  final String title;
  final String count;
  final IconData icon;
  final LinearGradient gradient;
  final LinearGradient cardGradient;
  final VoidCallback? onClick;
  const CustomPoint({
    super.key,
    required this.title,
    required this.count,
    required this.icon,
    this.onClick,
    this.gradient = const LinearGradient(
      begin: Alignment.topRight,
      end: Alignment.bottomLeft,
      colors: [
        Color(0xffE5BDA6),
        Color(0xffF96320),
      ],
    ),
    this.cardGradient = const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xffE5BDA6),
        Color(0xffF96320),
      ],
    ),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: onClick,
        child: Stack(
          children: [
            Container(
              // height: 100,
              height: Get.height * 0.10593,
              width: Get.width,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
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
              child: Padding(
                padding: EdgeInsets.only(left: Get.width * 0.073, right: Get.width * 0.0243),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                              fontSize: 18,
                              // fontWeight: FontWeight.w700,
                              color: Colors.black,
                              fontFamily: 'HindSiliguri'),
                        ),
                        Text(
                          count,
                          style: const TextStyle(
                              fontSize: 18,
                              // fontWeight: FontWeight.w700,
                              color: Colors.black,
                              fontFamily: 'HindSiliguri'),
                        )
                      ],
                    ),
                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(shape: BoxShape.circle, gradient: gradient),
                      child: Icon(
                        icon,
                        color: Colors.white,
                      ),
                    )
                  ],
                ),
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              bottom: 0,
              child: Container(
                // height: 120.h,
                height:Get.height * 0.127118,
                width: 15,
                alignment: Alignment.center,
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.red,
                  gradient: cardGradient,
                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(15), bottomLeft: Radius.circular(15)),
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
              ),
            ),
          ],
        ),
      ),
    );
  }
}
