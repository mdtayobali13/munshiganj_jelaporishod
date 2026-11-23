import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ContentList extends StatelessWidget {
  const ContentList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () => Get.back(), icon: const Icon(Icons.arrow_back_ios)),
        title: const Text('কনটেন্ট লিস্ট'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/topbanner.jpeg',
                height: 150,
                width: Get.width,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      showDetailsBottomSheet(
                          image: 'assets/images/1ceo.jpg',
                          title: 'বীরমুক্তিযোদ্ধা আল মামুন সরকার',
                          subTitle: 'Chairman, Zila Parishad, Brahmanbaria ',
                          description:
                              'যার মাঝে আছে অনেক কিছু। হ্যাঁ, এই লেখার মাঝেই আছে অনেক কিছু। যদি তুমি মনে করো, এটা তোমার কাজে লাগবে, তাহলে তা লাগবে কাজে। নিজের ভাষায় লেখা দেখতে অভ্যস্ত হও। মনে রাখবে লেখা অর্থহীন হয়, যখন তুমি তাকে অর্থহীন মনে করো; আর লেখা অর্থবোধকতা তৈরি করে, যখন তুমি তাতে অর্থ ঢালো। যার মাঝে আছে অনেক কিছু। হ্যাঁ, এই লেখার মাঝেই আছে অনেক কিছু। যদি তুমি মনে করো, এটা তোমার কাজে লাগবে, তাহলে তা লাগবে কাজে।? বিস্তারিত ');
                    },
                    child: Container(
                      height: Get.height * 0.127118,
                      width: Get.width,
                      padding: EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xffD4D5D6).withOpacity(0.7),
                            spreadRadius: 0,
                            blurStyle: BlurStyle.outer,
                            blurRadius: 20,
                            offset: Offset(0, 0),
                          ),
                        ],
                      ),
                      child: const Column(
                        children: [
                          Text(
                            'বীরমুক্তিযোদ্ধা আল মামুন সরকার',
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                // color: txtColor,
                                fontFamily: 'HindSiliguri'),
                          ),
                          SizedBox(
                            height: 8,
                          ),
                          Text(
                            'Chairman, Zila Parishad, Brahmanbaria',
                            style: TextStyle(
                                fontSize: 14,
                                // fontWeight: FontWeight.w700,
                                // color: txtColor,
                                fontFamily: 'HindSiliguri'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  GestureDetector(
                    onTap: () {
                      showDetailsBottomSheet(
                          image: 'assets/images/2ceo.jpeg',
                          title: 'M. M. Mahamudur Rahman',
                          subTitle: 'Chief Executive Officer, Zila Parishad, Brahmanbaria',
                          description:
                              'যার মাঝে আছে অনেক কিছু। হ্যাঁ, এই লেখার মাঝেই আছে অনেক কিছু। যদি তুমি মনে করো, এটা তোমার কাজে লাগবে, তাহলে তা লাগবে কাজে। নিজের ভাষায় লেখা দেখতে অভ্যস্ত হও। মনে রাখবে লেখা অর্থহীন হয়, যখন তুমি তাকে অর্থহীন মনে করো; আর লেখা অর্থবোধকতা তৈরি করে, যখন তুমি তাতে অর্থ ঢালো। যার মাঝে আছে অনেক কিছু। হ্যাঁ, এই লেখার মাঝেই আছে অনেক কিছু। যদি তুমি মনে করো, এটা তোমার কাজে লাগবে, তাহলে তা লাগবে কাজে।? বিস্তারিত ');
                    },
                    child: Container(
                      height: Get.height * 0.127118,
                      width: Get.width,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xffD4D5D6).withOpacity(0.7),
                            spreadRadius: 0,
                            blurStyle: BlurStyle.outer,
                            blurRadius: 20,
                            offset: const Offset(0, 0),
                          ),
                        ],
                      ),
                      child: const Column(
                        children: [
                          Text(
                            'M. M. Mahamudur Rahman',
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                //color: txtColor,
                                fontFamily: 'HindSiliguri'),
                          ),
                          SizedBox(
                            height: 8,
                          ),
                          Text(
                            'Chief Executive Officer, Zila Parishad, Brahmanbaria',
                            style: TextStyle(
                                fontSize: 14,
                                // fontWeight: FontWeight.w700,
                                //color: txtColor,
                                fontFamily: 'HindSiliguri'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Future<void> showDetailsBottomSheet({required String image, required String title, String description = '', required String subTitle}) async {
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
                      backgroundImage:AssetImage(image,),
                     radius: 80,
                    ),
                    Text(
                      title,
                      style: const TextStyle(
                          fontSize: 16,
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
}
