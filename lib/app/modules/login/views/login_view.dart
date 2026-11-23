import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:market_app/app/data/services/app_config_service.dart';
import 'package:market_app/main.dart';
import '../controllers/login_controller.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  late final LoginController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.isRegistered<LoginController>() ? Get.find<LoginController>() : Get.put(LoginController());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
            )),
      ),
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Obx(() => SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),
                  const Center(
                    child: ClipOval(
                      child: DynamicAppLogo(size: 76),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Center(
                    child: Text(
                      'Welcome To ${AppConfigService.to.appName}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 22, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                    ),
                  ),

                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      InkWell(
                        onTap: () => controller.userType.value = "customer",
                        child: Container(
                          width: Get.width * 0.3333,
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: controller.userType.value == "customer"
                                    ? Colors.red
                                    : Colors.black26.withValues(alpha: 0.05)),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              controller.userType.value == "customer"
                                  ? const Icon(Icons.radio_button_checked, color: Color(0xFFEC2029))
                                  : const Icon(Icons.radio_button_off_rounded, color: Colors.black),
                              const Text("Customer",
                                  style:
                                      TextStyle(fontFamily: 'HindSiliguri', fontSize: 16, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          controller.userType.value = "admin";
                        },
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          // width: 118.w,
                          width: Get.width * 0.3333,
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: controller.userType.value == "admin"
                                    ? Colors.red
                                    : Colors.black26.withValues(alpha: 0.05)),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              controller.userType.value == "admin"
                                  ? const Icon(Icons.radio_button_checked, color: Color(0xFFEC2029))
                                  : const Icon(Icons.radio_button_off_rounded, color: Colors.black),
                              const Text(
                                "  ADMIN",
                                style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  const Text(
                    "Mobile Number :",
                    style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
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
                      controller: controller.nameController,
                      keyboardType: TextInputType.text,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                        border: const OutlineInputBorder(borderSide: BorderSide.none),
                        hintText: "Enter your mobile number",
                        hintStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Password : ",
                    style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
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
                      obscureText: controller.isObscure.value,
                      controller: controller.passwordController,
                      keyboardType: TextInputType.text,
                      textInputAction: TextInputAction.done,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                        border: const OutlineInputBorder(borderSide: BorderSide.none),
                        hintText: "Enter your password",
                        suffixIcon: IconButton(
                          icon: Icon(
                            controller.isObscure.value ? Icons.visibility_off : Icons.visibility,
                            color: const Color(0xFFFF4891),
                          ),
                          onPressed: () {
                            controller.isObscure.value = !controller.isObscure.value;
                          },
                        ),
                        hintStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                      ),
                      onChanged: (value) {
                        controller.pass.value = value;
                      },
                    ),
                  ),
                  const SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          pref.remove("user");
                          pref.remove("password");
                          controller.nameController.clear();
                          controller.passwordController.clear();
                        },
                        splashColor: Colors.pinkAccent,
                        child: Ink(
                          height: Get.height * 0.045,
                          width: Get.width * 0.18,
                          decoration: BoxDecoration(
                              borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(10), bottomRight: Radius.circular(10)),
                              border: Border.all(color: Colors.redAccent)),
                          child: const Center(
                            child: Text(
                              'Clear',
                              style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                  fontFamily: 'muli',
                                  color: Colors.black,
                                  shadows: [
                                    Shadow(
                                      offset: Offset(0.1, 0.4),
                                      blurRadius: 0.5,
                                      color: Colors.white,
                                    )
                                  ]),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          const Text(
                            'Remember me?',
                            style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 18, fontWeight: FontWeight.w300),
                          ),
                          Checkbox(
                              value: controller.isRemember.value,
                              onChanged: (v) {
                                controller.isRemember(v);
                              })
                        ],
                      ),
                    ],
                  ),
                  // Spacer(),
                  const SizedBox(
                    height: 10,
                  ),
                  ElevatedButton(
                    onPressed: () => controller.userLogin(),
                    child: Container(
                      height: 50,
                      width: double.maxFinite,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.all(10),
                      child: const Text(
                        "SIGN IN",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.w500, color: Colors.white, fontFamily: 'HindSiliguri'),
                      ),
                    ),
                  ),
                ],
              ),
            )),
      )),
    );
  }
}
