import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:market_app/app/modules/login/controllers/login_controller.dart';
import 'package:market_app/app/modules/login/views/login_view.dart';
import '../../../global_widget/custom_point.dart';
import '../../admin_home/views/admin_home_view.dart';

class OurDashBoard extends StatefulWidget {
  const OurDashBoard({Key? key}) : super(key: key);

  @override
  State<OurDashBoard> createState() => _OurDashBoardState();
}

class _OurDashBoardState extends State<OurDashBoard> {
  late final LoginController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.isRegistered<LoginController>() ? Get.find<LoginController>() : Get.put(LoginController());
    WidgetsBinding.instance.addPostFrameCallback((_) async => await controller.getDashboardData2());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(Icons.arrow_back_ios),
          ),
          title: const Text(
            "ড্যাশবোর্ড",
            style:
                TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white, fontFamily: 'HindSiliguri'),
          ),
          centerTitle: true,
        ),
        body: Obx(
          () => controller.isLoading.value
              ? Center(child: LoadingAnimationWidget.staggeredDotsWave(color: const Color(0xff19633B), size: 50))
              : controller.dashBoardMenu.status == null
                  ? const Center(
                      child: Text(
                      "No Data Found! ",
                      style: TextStyle(
                          fontSize: 20, fontWeight: FontWeight.w700, color: Colors.black, fontFamily: 'HindSiliguri'),
                    ))
                  : Column(
                      children: [
                        const SizedBox(
                          height: 15,
                        ),
                        CustomPoint(
                          title: 'Total Market',
                          count: '${controller.dashBoardMenu.totalMarket ?? 0}',
                          onClick: () {
                            print('tapped');
                          },
                          icon: Icons.shopping_cart,
                          gradient: const LinearGradient(
                            begin: Alignment.topRight,
                            end: Alignment.bottomLeft,
                            colors: [
                              Color(0xff4E65FF),
                              Color(0xff92EFFD),
                            ],
                          ),
                          cardGradient: const LinearGradient(
                            begin: Alignment.topRight,
                            end: Alignment.bottomLeft,
                            colors: [
                              Color(0xff4E65FF),
                              Color(0xff92EFFD),
                            ],
                          ),
                        ),
                        CustomPoint(
                          title: 'Total Shop',
                          count: '${controller.dashBoardMenu.totalShop ?? 0}',
                          onClick: () {
                            print('total shop');
                          },
                          icon: Icons.wallet_outlined,
                        ),
                        CustomPoint(
                            title: 'Total User',
                            count: '${controller.dashBoardMenu.totalUser ?? 0}',
                            icon: Icons.group,
                            gradient: const LinearGradient(
                              begin: Alignment.topRight,
                              end: Alignment.bottomLeft,
                              colors: [
                                Color(0xff11998E),
                                Color(0xff38EF7D),
                              ],
                            ),
                            cardGradient: const LinearGradient(
                              begin: Alignment.topRight,
                              end: Alignment.bottomLeft,
                              colors: [
                                Color(0xff11998E),
                                Color(0xff38EF7D),
                              ],
                            )),
                        const SizedBox(
                          height: 20,
                        ),
                        ElevatedButton(
                            onPressed: () => Get.back(),
                            style: ButtonStyle(
                              shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                              ),
                              minimumSize: WidgetStateProperty.all(const Size(150, 50)),
                              elevation: WidgetStateProperty.all(3),
                              shadowColor: WidgetStateProperty.all(Colors.transparent),
                            ),
                            child: const Text(
                              "Go to Login",
                              style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  fontFamily: 'HindSiliguri'),
                            )),
                        const Spacer(),
                        const payment_options(),
                      ],
                    ),
        ));
  }
}
