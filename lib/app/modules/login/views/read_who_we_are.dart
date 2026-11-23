import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:market_app/app/modules/login/controllers/login_controller.dart';
import 'package:market_app/app/theme/app_colors.dart';

class WhoWeAre extends StatefulWidget {
  const WhoWeAre({Key? key}) : super(key: key);

  @override
  State<WhoWeAre> createState() => _WhoWeAreState();
}

class _WhoWeAreState extends State<WhoWeAre> {
  late final LoginController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.isRegistered<LoginController>() ? Get.find<LoginController>() : Get.put(LoginController());
    WidgetsBinding.instance.addPostFrameCallback((_) async => await controller.getABoutUs2());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          leading: IconButton.filled(
              style: IconButton.styleFrom(
                backgroundColor: Colors.black38,
                padding: const EdgeInsets.all(12),
              ),
              constraints: const BoxConstraints(),
              onPressed: () => Get.back(),
              icon: const Icon(Icons.arrow_back)),
          centerTitle: true,
        ),
        extendBodyBehindAppBar: true,
        body: Obx(
          () {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: controller.isLoading.value
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : SingleChildScrollView(
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            controller.aboutUs.title ?? "",
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            controller.aboutUs.text ?? "",
                            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                          )
                        ],
                      ),
                    ),
            );
          },
        ));
  }
}
