import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:market_app/app/data/services/app_config_service.dart';
import 'package:market_app/app/theme/app_colors.dart';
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
    controller = Get.isRegistered<LoginController>()
        ? Get.find<LoginController>()
        : Get.put(LoginController());
  }

  @override
  Widget build(BuildContext context) {
    final canPop = Navigator.of(context).canPop();
    final appConfig = AppConfigService.to;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: canPop
            ? AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                leading: IconButton(
                  onPressed: () => Get.back(),
                  icon: const Icon(
                    Icons.arrow_back_ios,
                    color: Colors.white,
                  ),
                ),
              )
            : null,
        body: Stack(
          fit: StackFit.expand,
          children: [
            // Full-screen Narayanganj City Corporation background
            Image.asset(
              'assets/images/office_building_full.jpg',
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
              alignment: Alignment.center,
            ),
            // Soft atmospheric gradient scrim for crisp readability
            IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.42),
                      Colors.black.withValues(alpha: 0.28),
                      const Color(0xFF002B1D).withValues(alpha: 0.58),
                    ],
                  ),
                ),
              ),
            ),
            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 20,
                  ),
                  child: Obx(
                    () => Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Dynamic Logo & Organization Name over the sky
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
                                color: Colors.black.withValues(alpha: 0.25),
                                blurRadius: 16,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: const ClipOval(
                            child: DynamicAppLogo(size: 78),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          appConfig.appName,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 22,
                            fontFamily: 'HindSiliguri',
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
                        const SizedBox(height: 18),

                        // Frosted glass Sign In card
                        ClipRRect(
                          borderRadius: BorderRadius.circular(22),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.fromLTRB(18, 20, 18, 22),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.92),
                                borderRadius: BorderRadius.circular(22),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.85),
                                  width: 1.4,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.22),
                                    blurRadius: 24,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Customer / Admin selector
                                  Row(
                                    children: [
                                      Expanded(
                                        child: InkWell(
                                          onTap: () => controller.userType.value = "customer",
                                          borderRadius: BorderRadius.circular(12),
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 10,
                                            ),
                                            decoration: BoxDecoration(
                                              color: controller.userType.value == "customer"
                                                  ? AppColors.sea.shade50
                                                  : Colors.white,
                                              border: Border.all(
                                                color: controller.userType.value == "customer"
                                                    ? AppColors.sea.shade600
                                                    : Colors.black12,
                                                width: controller.userType.value == "customer" ? 1.5 : 1,
                                              ),
                                              borderRadius: BorderRadius.circular(12),
                                            ),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  controller.userType.value == "customer"
                                                      ? Icons.radio_button_checked
                                                      : Icons.radio_button_off_rounded,
                                                  size: 20,
                                                  color: controller.userType.value == "customer"
                                                      ? AppColors.sea.shade600
                                                      : Colors.black54,
                                                ),
                                                const SizedBox(width: 6),
                                                const Text(
                                                  "Customer",
                                                  style: TextStyle(
                                                    fontFamily: 'HindSiliguri',
                                                    fontSize: 15.5,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: InkWell(
                                          onTap: () => controller.userType.value = "admin",
                                          borderRadius: BorderRadius.circular(12),
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 10,
                                            ),
                                            decoration: BoxDecoration(
                                              color: controller.userType.value == "admin"
                                                  ? AppColors.sea.shade50
                                                  : Colors.white,
                                              border: Border.all(
                                                color: controller.userType.value == "admin"
                                                    ? AppColors.sea.shade600
                                                    : Colors.black12,
                                                width: controller.userType.value == "admin" ? 1.5 : 1,
                                              ),
                                              borderRadius: BorderRadius.circular(12),
                                            ),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  controller.userType.value == "admin"
                                                      ? Icons.radio_button_checked
                                                      : Icons.radio_button_off_rounded,
                                                  size: 20,
                                                  color: controller.userType.value == "admin"
                                                      ? AppColors.sea.shade600
                                                      : Colors.black54,
                                                ),
                                                const SizedBox(width: 6),
                                                const Text(
                                                  "ADMIN",
                                                  style: TextStyle(
                                                    fontFamily: 'HindSiliguri',
                                                    fontSize: 15.5,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 18),
                                  const Text(
                                    "Mobile Number :",
                                    style: TextStyle(
                                      fontFamily: 'HindSiliguri',
                                      fontSize: 16.5,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF102A22),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    height: 52,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(color: const Color(0xFFD5E4DE)),
                                    ),
                                    child: TextField(
                                      controller: controller.nameController,
                                      keyboardType: TextInputType.text,
                                      textInputAction: TextInputAction.next,
                                      decoration: InputDecoration(
                                        contentPadding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 0,
                                        ),
                                        border: const OutlineInputBorder(
                                          borderSide: BorderSide.none,
                                        ),
                                        prefixIcon: Icon(
                                          Icons.phone_android_rounded,
                                          color: AppColors.sea.shade600,
                                          size: 20,
                                        ),
                                        hintText: "Enter your mobile number",
                                        hintStyle: TextStyle(
                                          color: Colors.grey.shade600,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  const Text(
                                    "Password :",
                                    style: TextStyle(
                                      fontFamily: 'HindSiliguri',
                                      fontSize: 16.5,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF102A22),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    height: 52,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(color: const Color(0xFFD5E4DE)),
                                    ),
                                    child: TextField(
                                      obscureText: controller.isObscure.value,
                                      controller: controller.passwordController,
                                      keyboardType: TextInputType.text,
                                      textInputAction: TextInputAction.done,
                                      decoration: InputDecoration(
                                        contentPadding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 0,
                                        ),
                                        border: const OutlineInputBorder(
                                          borderSide: BorderSide.none,
                                        ),
                                        prefixIcon: Icon(
                                          Icons.lock_outline_rounded,
                                          color: AppColors.sea.shade600,
                                          size: 20,
                                        ),
                                        hintText: "Enter your password",
                                        suffixIcon: IconButton(
                                          icon: Icon(
                                            controller.isObscure.value
                                                ? Icons.visibility_off
                                                : Icons.visibility,
                                            color: AppColors.sea.shade600,
                                          ),
                                          onPressed: () {
                                            controller.isObscure.value = !controller.isObscure.value;
                                          },
                                        ),
                                        hintStyle: TextStyle(
                                          color: Colors.grey.shade600,
                                          fontSize: 14,
                                        ),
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
                                        borderRadius: BorderRadius.circular(8),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 14,
                                            vertical: 7,
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius: const BorderRadius.only(
                                              topLeft: Radius.circular(10),
                                              bottomRight: Radius.circular(10),
                                            ),
                                            border: Border.all(color: Colors.redAccent),
                                          ),
                                          child: const Text(
                                            'Clear',
                                            style: TextStyle(
                                              fontWeight: FontWeight.w700,
                                              fontSize: 13.5,
                                              fontFamily: 'muli',
                                              color: Colors.black87,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Text(
                                            'Remember me?',
                                            style: TextStyle(
                                              fontFamily: 'HindSiliguri',
                                              fontSize: 15.5,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          Checkbox(
                                            value: controller.isRemember.value,
                                            onChanged: (v) {
                                              controller.isRemember(v);
                                            },
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 14),
                                  SizedBox(
                                    width: double.infinity,
                                    height: 52,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.sea.shade600,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                      ),
                                      onPressed: () => controller.userLogin(),
                                      child: const Text(
                                        "SIGN IN",
                                        style: TextStyle(
                                          fontSize: 19,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white,
                                          fontFamily: 'HindSiliguri',
                                          letterSpacing: 0.6,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
