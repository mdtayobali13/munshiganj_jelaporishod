import 'package:get/get.dart';

import '../controllers/alluser_controller.dart';

class AlluserBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AllUserController>(
      () => AllUserController(),
    );
  }
}
