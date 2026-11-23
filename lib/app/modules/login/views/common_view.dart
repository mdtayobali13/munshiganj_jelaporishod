import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:market_app/app/modules/login/views/all_markets_view.dart';
import 'package:market_app/app/modules/login/views/dashboard_view.dart';
import 'package:market_app/app/modules/login/views/login_view.dart';
import 'package:market_app/app/modules/login/views/read_who_we_are.dart';
import '../../../data/custom_button.dart';
import '../controllers/login_controller.dart';
import 'contract_us.dart';

class CommonView extends GetView<LoginController> {
  const CommonView({super.key});

  @override
  Widget build(BuildContext context) {
    final w = Get.width * 0.583941;
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            'assets/images/full_image.png',
            height: double.maxFinite,
            width: double.maxFinite,
            fit: BoxFit.cover,
          ),
          Align(
            alignment: Alignment.center,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                RoundedButtonWidget(
                  width: Get.width * 0.583941,
                  buttonText: 'আমাদের সম্পর্কে',
                  onPressed: () {
                    Get.to(
                      () => const WhoWeAre(),
                      transition: Transition.leftToRight,
                      curve: Curves.fastOutSlowIn,
                      duration: const Duration(milliseconds: 360),
                    );
                  },
                  bgColors: const Color(0xff16e319),
                  txtColor: Colors.white,
                ),
                const SizedBox(height: 10),
                RoundedButtonWidget(
                  width: w,
                  buttonText: 'ড্যাশবোর্ড',
                  bgColors: const Color(0xff80800f),
                  onPressed: () {
                    Get.to(
                      () => const OurDashBoard(),
                      transition: Transition.leftToRight,
                      curve: Curves.fastOutSlowIn,
                      duration: const Duration(milliseconds: 360),
                    );
                  },
                  txtColor: Colors.white,
                ),
                const SizedBox(height: 10),
                RoundedButtonWidget(
                  width: w,
                  buttonText: 'একনজরে মার্কেট',
                  bgColors: const Color(0xff80800f),
                  onPressed: () async {
                    Get.to(
                      () => const AllMarketsView(),
                      transition: Transition.leftToRight,
                      curve: Curves.fastOutSlowIn,
                      duration: const Duration(milliseconds: 360),
                    );
                  },
                  txtColor: Colors.white,
                ),
                const SizedBox(height: 10),
                RoundedButtonWidget(
                  width: w,
                  buttonText: 'ইউজার লগইন',
                  bgColors: const Color(0xffff33aa),
                  onPressed: () {
                    Get.to(
                      () => const LoginView(),
                      transition: Transition.leftToRight,
                      curve: Curves.fastOutSlowIn,
                      duration: const Duration(milliseconds: 360),
                    );
                  },
                  txtColor: Colors.white,
                ),
                const SizedBox(height: 10),
                RoundedButtonWidget(
                  width: w,
                  buttonText: 'যোগাযোগ',
                  bgColors: const Color(0xff00cc99),
                  onPressed: () {
                    Get.to(
                      () => const ContactPage(),
                      transition: Transition.leftToRight,
                      curve: Curves.fastOutSlowIn,
                      duration: const Duration(milliseconds: 360),
                    );
                  },
                  txtColor: Colors.white,
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
