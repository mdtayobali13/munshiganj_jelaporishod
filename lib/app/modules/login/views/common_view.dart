import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:market_app/app/modules/login/views/all_markets_view.dart';
import 'package:market_app/app/modules/login/views/dashboard_view.dart';
import 'package:market_app/app/modules/login/views/login_view.dart';
import 'package:market_app/app/modules/login/views/read_who_we_are.dart';

import '../../../data/custom_button.dart';
import '../../../data/services/app_config_service.dart';
import '../../../theme/app_colors.dart';
import '../controllers/login_controller.dart';
import 'contract_us.dart';

class CommonView extends GetView<LoginController> {
  const CommonView({super.key});

  @override
  Widget build(BuildContext context) {
    final w = Get.width * 0.583941;
    final appConfig = AppConfigService.to;
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/office_building_full.jpg',
            height: double.maxFinite,
            width: double.maxFinite,
            fit: BoxFit.cover,
          ),
          IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.35),
                    Colors.black.withValues(alpha: 0.15),
                    Colors.black.withValues(alpha: 0.35),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 24),
                Obx(
                  () => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            border: Border.all(
                              color: AppColors.gold.shade400,
                              width: 2.2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.22),
                                blurRadius: 14,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: const ClipOval(
                            child: DynamicAppLogo(size: 86),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          appConfig.appName,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontFamily: 'HindSiliguri',
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            shadows: [
                              Shadow(
                                color: Colors.black54,
                                blurRadius: 8,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RoundedButtonWidget(
                          width: w,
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
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
