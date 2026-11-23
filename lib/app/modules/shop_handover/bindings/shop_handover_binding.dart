import 'package:get/get.dart';

import '../controllers/shop_handover_controller.dart';

class ShopHandoverBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ShopHandoverController>(
      () => ShopHandoverController(),
    );
  }
}
