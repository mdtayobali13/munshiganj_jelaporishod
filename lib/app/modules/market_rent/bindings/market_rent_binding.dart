import 'package:get/get.dart';

import '../controllers/market_rent_controller.dart';

class MarketRentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MarketRentController>(
      () => MarketRentController(),
    );
  }
}
