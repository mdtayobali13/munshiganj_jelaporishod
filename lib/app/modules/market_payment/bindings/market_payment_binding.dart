import 'package:get/get.dart';

import '../controllers/market_payment_controller.dart';

class MarketPaymentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MarketPaymentController>(
      () => MarketPaymentController(),
    );
  }
}
