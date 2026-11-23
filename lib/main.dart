import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:market_app/app/data/helpers.dart';
import 'package:market_app/app/data/services/app_config_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app/routes/app_pages.dart';
import 'app/theme/app_themes.dart';

late SharedPreferences pref;
late int? isInitScreen;
late String? userType;
bool internet = false;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  pref = await SharedPreferences.getInstance();
  isInitScreen = pref.getInt('initScreen');
  userType = pref.getString('user_type');
  internet = await Helpers.checkInternetConnectivity();
  await GetStorage.init();

  final appConfig = Get.put(AppConfigService(), permanent: true);
  unawaited(appConfig.refreshSettings());

  runApp(
    Obx(
      () => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: appConfig.appName,
        initialRoute: AppPages.INITIAL,
        getPages: AppPages.routes,
        builder: EasyLoading.init(),
        theme: AppThemes.light,
        darkTheme: AppThemes.light,
        themeMode: ThemeMode.system,
      ),
    ),
  );
}
