import 'package:flutter/animation.dart';

import 'package:get/get.dart';

import '../modules/Shop/bindings/shop_binding.dart';
import '../modules/Shop/views/shop_view.dart';
import '../modules/admin_home/bindings/admin_home_binding.dart';
import '../modules/admin_home/views/admin_home_view.dart';
import '../modules/alluser/bindings/alluser_binding.dart';
import '../modules/alluser/views/alluser_view.dart';
import '../modules/customer_home/bindings/customer_home_binding.dart';
import '../modules/customer_home/views/customer_home_view.dart';
import '../modules/home_setting/bindings/home_setting_binding.dart';
import '../modules/home_setting/views/home_setting_view.dart';
import '../modules/login/bindings/login_binding.dart';
// import '../modules/login/views/common_view.dart'; // Uncomment if CommonView menu page is needed later
import '../modules/login/views/login_view.dart';
import '../modules/market_payment/bindings/market_payment_binding.dart';
import '../modules/market_payment/views/market_payment_view.dart';
import '../modules/market_rent/bindings/market_rent_binding.dart';
import '../modules/market_rent/views/market_rent_view.dart';
import '../modules/market_setting/bindings/market_setting_binding.dart';
import '../modules/market_setting/views/market_setting_view.dart';
import '../modules/payment/bindings/payment_binding.dart';
import '../modules/payment/views/payment_view.dart';
import '../modules/shop_handover/bindings/shop_handover_binding.dart';
import '../modules/shop_handover/views/shop_handover_view.dart';
import '../modules/splash/views/splash_view.dart';
import '../modules/user/bindings/user_binding.dart';
import '../modules/user/views/user_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const String INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashView(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: _Paths.CUSTOMERHOME,
      page: () => const CustomerHomeView(),
      binding: CustomerHomeBinding(),
      transition: Transition.fadeIn,
      // transitionDuration: const Duration(milliseconds: 350),
      curve: Curves.easeIn,
    ),
    GetPage(
      name: _Paths.LOGIN,
      // page: () => const CommonView(), // Uncomment if CommonView menu page is needed later
      page: () => const LoginView(),
      binding: LoginBinding(),
      transition: Transition.downToUp,
      transitionDuration: const Duration(milliseconds: 350),
      curve: Curves.easeIn,
    ),
    GetPage(
      name: _Paths.USER,
      page: () => const UserView(),
      transition: Transition.leftToRight,
      transitionDuration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
      binding: UserBinding(),
    ),
    GetPage(
      name: _Paths.ADMIN_HOME,
      page: () => const AdminHomeView(),
      binding: AdminHomeBinding(),
      transition: Transition.fadeIn,
      // transitionDuration: const Duration(milliseconds: 350),
      curve: Curves.easeIn,
    ),
    GetPage(
      name: _Paths.SHOP,
      page: () => const ShopView(),
      transition: Transition.leftToRight,
      transitionDuration: const Duration(milliseconds: 360),
      curve: Curves.easeInOut,
      binding: ShopBinding(),
    ),
    GetPage(
      name: _Paths.ALLUSER,
      page: () => const AllUserListView(),
      binding: AlluserBinding(),
    ),
    GetPage(
      name: _Paths.SHOP_HANDOVER,
      page: () => const ShopHandoverView(),
      binding: ShopHandoverBinding(),
    ),
    GetPage(
      name: _Paths.MARKET_SETTING,
      page: () => const MarketSettingView(),
      binding: MarketSettingBinding(),
    ),
    GetPage(
      name: _Paths.MARKET_RENT,
      page: () => const MarketRentView(),
      binding: MarketRentBinding(),
    ),
    GetPage(
      name: _Paths.PAYMENT,
      page: () => const PaymentView(),
      binding: PaymentBinding(),
      transition: Transition.downToUp,
      transitionDuration: const Duration(milliseconds: 350),
      curve: Curves.easeIn,
    ),
    GetPage(
      name: _Paths.MARKET_PAYMENT,
      page: () => const MarketPaymentView(),
      binding: MarketPaymentBinding(),
    ),
    GetPage(
      name: _Paths.HOME_SETTING,
      page: () => const HomeSettingView(),
      binding: HomeSettingBinding(),
    ),

  ];
}
