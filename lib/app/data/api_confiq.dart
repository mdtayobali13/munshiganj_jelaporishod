class ApiConfig {
  ApiConfig._();

  static const String baseUrl = "https://munshiganjzpm.flitbd.com/api/";
  static const String imageBaseUrl = "https://munshiganjzpm.flitbd.com";
  static const String userLogin = '${baseUrl}user/login';
  static const String userProfile = '${baseUrl}user/my_profile';
  static const String userShop = '${baseUrl}user/myshop';
  static const String rentPay = '${baseUrl}rent_pay_final_submit';

  static const String adminLogin = '${baseUrl}admin/login';
  static const String adminDashboard = '${baseUrl}admin/dashboard';
  static const String allMarket = '${baseUrl}admin/market';
  static const String advancePayment = '${baseUrl}admin/advance-payment';
  static const String make_payment_store = '${baseUrl}admin/make-payment/store';
  static const String advance_payment_store = '${baseUrl}admin/advance-payment/store';
  static const String makePayment = '${baseUrl}admin/make-payment';
  static const String addMarkets = '${baseUrl}admin/market/store';
  static const String addShop = '${baseUrl}admin/shop/';
  static const String updateShopRent = '${baseUrl}admin/update-rent-amount';
  static const String addNewUser = '${baseUrl}admin/market-user/add';
  static const String allMarketUsers = '${baseUrl}admin/market-user/index';

  static const String allApprovedList = '${baseUrl}admin/handover/all-approved-list';
  static const String directHandoverList = '${baseUrl}admin/handover/direct';
  static const String oneToOneHandoverList = '${baseUrl}admin/handover/one-to-one';
  static const String warishHandoverList = '${baseUrl}admin/handover/warish-transfer-list';
  static const String warishHandoverPdf = '${baseUrl}admin/handover/warish-transfer/';
  static const String storeHandoverShop = '${baseUrl}admin/handover/warish-transfer-store'; //get

  static const String getMarketSetting = '${baseUrl}admin/market-setting';
  static const String postMarketSettingUpdate = '${baseUrl}admin/market-setting-update';
  static const String getSetting = '${baseUrl}admin/setting';
  static const String postSettingUpdate = '${baseUrl}admin/setting-update';

  static const String getMonthlyShopRent = '${baseUrl}admin/monthly-shop-rent/all';
  static const String getMonthlyPaymentRequest = '${baseUrl}admin/monthly-shop-rent/payment-request';
  static const String getRentShopListByUser = '${baseUrl}admin/shop/';
  static const String postPaymentStore = '${baseUrl}admin/shop/make-payment-store';
  static const String getShopRentDetailsByMarket = '${baseUrl}admin/2/get-shop-rent-details-by-market';
  static const String updateRentStatus = '${baseUrl}admin/monthly-shop-rent/update-rent-status?';
  static const String shopRentDetailsUser = '${baseUrl}admin/get-rent-details-by-user-and-shop?';
  static const String frontContact = '${baseUrl}admin/front-contact';
  static const String frontMarque = '${baseUrl}admin/front-marquee';
  static const String contactPage = '${baseUrl}admin/contact-page';
  static const String aboutUs = '${baseUrl}admin/about-us';

  /// app common api section
  static const String division = '${baseUrl}common/get-division';
  static const String district = '${baseUrl}common/get-district?division_id=';
  static const String subDistrict = '${baseUrl}common/get-sub-district?district_id=';
  static const String allMarketDashboard = '${baseUrl}common/aknojor-market';
  static const String dashboardMenue = '${baseUrl}common/v-dashboard';
  static const String marketSettings = '${baseUrl}common/setting';
  static const String commonMarketSettings = '${baseUrl}common/market-setting';
  static const String commonAboutUs = '${baseUrl}common/about-us';
  static const String commonContact = '${baseUrl}common/contact';
  static const String feedbackStore = '${baseUrl}common/feedback-store';
  static const String commonMarquee = '${baseUrl}common/front-marquee';
  // Live Officers API endpoint (switch to '${baseUrl}common/officers' once deployed on munshiganjzpm.flitbd.com)
  static const String commonOfficers = 'https://mccmarket.flitbd.com/api/common/officers';

  static const String logout = '${baseUrl}api-logout';
}
