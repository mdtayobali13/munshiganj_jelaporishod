import 'package:get/get.dart';

import '../controllers/market_setting_controller.dart';

class MarketSettingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MarketSettingController>(
      () => MarketSettingController(),
    );
  }
}
