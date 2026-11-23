import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:market_app/app/modules/market_setting/views/settings_view.dart';
import 'package:market_app/main.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/helpers.dart';
import '../data/providers/user_provider.dart';
import '../modules/admin_home/views/all_markets_view.dart';
import '../modules/admin_home/views/list_of_content.dart';
import '../modules/home_setting/views/marque_info.dart';
import '../modules/market_payment/views/market_advance_payment_view.dart';
import '../modules/shop_handover/views/warish_transfer_view.dart';
import '../routes/app_pages.dart';

class AdminDrawer extends StatelessWidget {
  const AdminDrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Container(
        height: Get.height,
        width: Get.width,
        color: Colors.white,
        child: SafeArea(
          child: Stack(
            children: [
              Column(
                children: [
                  //header
                  const SizedBox(height: 20.0),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Material(
                            child: ListTile(
                              onTap: () {
                                Get.back();
                                Get.toNamed(Routes.USER);
                              },
                              leading: CircleAvatar(
                                radius: 30,
                                child: CachedNetworkImage(
                                  alignment: Alignment.center,
                                  imageUrl: pref.getString('user_photo') ?? "",
                                  imageBuilder: (context, imageProvider) => Container(
                                    alignment: AlignmentDirectional.center,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                      image: DecorationImage(
                                        image: NetworkImage(pref.getString('user_photo') ?? ""),
                                        fit: BoxFit.cover,
                                      ),
                                      boxShadow: const [
                                        BoxShadow(
                                          // color: Color(0xffD4D5D6).withOpacity(0.2),
                                          color: Colors.grey,
                                          spreadRadius: 0,
                                          blurStyle: BlurStyle.outer,
                                          blurRadius: 20,
                                          offset: Offset(0, 0),
                                        ),
                                      ],
                                    ),
                                  ),
                                  placeholder: (context, url) => CircularProgressIndicator(),
                                  errorWidget: (context, url, error) => Image.asset(
                                    'assets/images/profile1.png',
                                    height: Get.height * 0.0972,
                                    width: Get.width * 0.1944,
                                  ),
                                ),
                              ),
                              title: Text(
                                pref.getString('user_name') ?? "",
                                style: const TextStyle(
                                  fontFamily: "Poppins",
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF3E3E53),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              subtitle: Text(
                                pref.getString('user_phone') ?? "",
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontFamily: "muli",
                                  fontWeight: FontWeight.w200,
                                  color: Color(0xFF3E3E53),
                                ),
                              ),
                            ),
                          ),
                          Divider(color: Colors.grey[400]),
                          Material(
                            child: ExpansionTile(
                              childrenPadding: const EdgeInsets.only(left: 15.0),
                              tilePadding: const EdgeInsets.only(right: 20.0),
                              expandedCrossAxisAlignment: CrossAxisAlignment.center,
                              leading: const Icon(Icons.home_filled),
                              collapsedShape: const ContinuousRectangleBorder(
                                borderRadius: BorderRadius.all(Radius.circular(20)),
                              ),
                              shape: const ContinuousRectangleBorder(
                                borderRadius: BorderRadius.all(Radius.circular(20)),
                              ),
                              title: const Text("Dashboard"),
                              children: [
                                ListTile(
                                  leading: Image.asset('assets/images/color-swatcher-red.png', width: 16, height: 16),
                                  title: const Text("Default"),
                                  onTap: () => Get.back(),
                                ),
                              ],
                            ),
                          ),
                          Material(
                            child: ExpansionTile(
                              // backgroundColor: Colors.pink,
                              childrenPadding: const EdgeInsets.only(left: 15.0),
                              tilePadding: const EdgeInsets.only(right: 20.0),
                              expandedCrossAxisAlignment: CrossAxisAlignment.center,
                              leading: const Icon(Icons.area_chart),
                              collapsedShape: const ContinuousRectangleBorder(
                                borderRadius: BorderRadius.all(Radius.circular(20)),
                              ),
                              shape: const ContinuousRectangleBorder(
                                borderRadius: BorderRadius.all(Radius.circular(20)),
                              ),
                              title: const Text("Market Management"),
                              children: [
                                ListTile(
                                  leading: Image.asset('assets/images/color-swatcher-red.png', width: 16, height: 16),
                                  title: const Text("Market"),
                                  onTap: () {
                                    Get.to(
                                      () => const MarketsView(),
                                      transition: Transition.leftToRight,
                                      duration: const Duration(milliseconds: 360),
                                      curve: Curves.easeInOut,
                                    );
                                  },
                                ),
                                ListTile(
                                  leading: Image.asset('assets/images/color-swatcher-red.png', width: 16, height: 16),
                                  title: const Text("Market User"),
                                  onTap: () {
                                    Get.toNamed(Routes.ALLUSER);
                                  },
                                ),
                                ExpansionTile(
                                  childrenPadding: const EdgeInsets.only(left: 15.0),
                                  tilePadding: const EdgeInsets.only(right: 20.0),
                                  expandedCrossAxisAlignment: CrossAxisAlignment.center,
                                  collapsedShape: const ContinuousRectangleBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(20)),
                                  ),
                                  shape: const ContinuousRectangleBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(20)),
                                  ),
                                  leading: Image.asset('assets/images/no-product-found.png', width: 16, height: 16),
                                  title: const Text("Rent"),
                                  children: [
                                    ListTile(
                                      leading: Image.asset(
                                        'assets/images/color-swatcher-red.png',
                                        width: 16,
                                        height: 16,
                                      ),
                                      title: const Text("Shop Rent Monthly"),
                                      onTap: () async {
                                        Get.toNamed(Routes.MARKET_RENT, arguments: false);
                                      },
                                    ),
                                    ListTile(
                                      leading: Image.asset(
                                        'assets/images/color-swatcher-red.png',
                                        width: 16,
                                        height: 16,
                                      ),
                                      title: const Text("Payment Request"),
                                      onTap: () async {
                                        Get.toNamed(Routes.MARKET_RENT, arguments: true);
                                      },
                                    ),
                                    ListTile(
                                      leading: Image.asset(
                                        'assets/images/color-swatcher-red.png',
                                        width: 16,
                                        height: 16,
                                      ),
                                      title: const Text("Make Payment"),
                                      onTap: () async {
                                        Get.toNamed(Routes.MARKET_PAYMENT, arguments: true);
                                      },
                                    ),
                                    ListTile(
                                      leading: Image.asset(
                                        'assets/images/color-swatcher-red.png',
                                        width: 16,
                                        height: 16,
                                      ),
                                      title: const Text("Advance Payment"),
                                      onTap: () async {
                                        Get.to(() => const MarketAdvancePaymentView(), arguments: false);
                                      },
                                    ),
                                  ],
                                ),
                                ExpansionTile(
                                  childrenPadding: const EdgeInsets.only(left: 15.0),
                                  tilePadding: const EdgeInsets.only(right: 20.0),
                                  expandedCrossAxisAlignment: CrossAxisAlignment.center,
                                  collapsedShape: const ContinuousRectangleBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(20)),
                                  ),
                                  shape: const ContinuousRectangleBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(20)),
                                  ),
                                  leading: Image.asset('assets/images/color-swatcher-green.png', width: 20, height: 20),
                                  title: const Text("Handover Shop"),
                                  children: [
                                    ListTile(
                                      leading: Image.asset(
                                        'assets/images/color-swatcher-red.png',
                                        width: 16,
                                        height: 16,
                                      ),
                                      title: const Text("Direct List"),
                                      onTap: () async {
                                        Get.toNamed(Routes.SHOP_HANDOVER, arguments: "direct");
                                      },
                                    ),
                                    ListTile(
                                      leading: Image.asset(
                                        'assets/images/color-swatcher-red.png',
                                        width: 16,
                                        height: 16,
                                      ),
                                      title: const Text("One to One List"),
                                      onTap: () async {
                                        Get.toNamed(Routes.SHOP_HANDOVER, arguments: "one_to_one");
                                      },
                                    ),
                                    ListTile(
                                      leading: Image.asset(
                                        'assets/images/color-swatcher-red.png',
                                        width: 16,
                                        height: 16,
                                      ),
                                      title: const Text("List Of Handover"),
                                      onTap: () async {
                                        Get.toNamed(Routes.SHOP_HANDOVER, arguments: "approve");
                                      },
                                    ),
                                    ListTile(
                                      leading: Image.asset(
                                        'assets/images/color-swatcher-red.png',
                                        width: 16,
                                        height: 16,
                                      ),
                                      title: const Text("Warish Transfer"),
                                      onTap: () async {
                                        Get.toNamed(Routes.SHOP_HANDOVER, arguments: "warish-transfer-list");
                                      },
                                    ),
                                    ListTile(
                                      leading: Image.asset(
                                        'assets/images/color-swatcher-red.png',
                                        width: 16,
                                        height: 16,
                                      ),
                                      title: const Text("Warish Transfer From"),
                                      onTap: () async {
                                        Get.to(
                                          () => const WarishTransferFrom(),
                                          transition: Transition.leftToRight,
                                          duration: const Duration(milliseconds: 350),
                                          curve: Curves.easeInOut,
                                        );
                                      },
                                    ),
                                  ],
                                ),
                                // ExpansionTile(
                                //   childrenPadding: const EdgeInsets.only(left: 15.0),
                                //   tilePadding: const EdgeInsets.only(right: 20.0),
                                //   expandedCrossAxisAlignment: CrossAxisAlignment.center,
                                //   leading: const Icon(Icons.circle_outlined),
                                //   title: const Text("Reports"),
                                //   children: [
                                //     ListTile(
                                //       leading: const Icon(Icons.circle_outlined),
                                //       title: const Text("All Markets Reports"),
                                //       onTap: () async {
                                //         Get.back();
                                //       },
                                //     ),
                                //   ],
                                // ),
                                ListTile(
                                  leading: Image.asset('assets/images/color-swatcher-red.png', width: 16, height: 16),
                                  title: const Text("All Markets Reports"),
                                  onTap: () async {
                                    Helpers.showComingEmoji();
                                  },
                                ),
                                ListTile(
                                  leading: Image.asset('assets/images/color-swatcher-red.png', width: 16, height: 16),
                                  title: const Text("Market setting"),
                                  onTap: () {
                                    Get.toNamed(Routes.MARKET_SETTING);
                                  },
                                ),
                              ],
                            ),
                          ),
                          Material(
                            child: ExpansionTile(
                              childrenPadding: const EdgeInsets.only(left: 15.0),
                              tilePadding: const EdgeInsets.only(right: 20.0),
                              expandedCrossAxisAlignment: CrossAxisAlignment.center,
                              leading: const Icon(Icons.settings),
                              collapsedShape: const ContinuousRectangleBorder(
                                borderRadius: BorderRadius.all(Radius.circular(20)),
                              ),
                              shape: const ContinuousRectangleBorder(
                                borderRadius: BorderRadius.all(Radius.circular(20)),
                              ),
                              title: const Text("Home Settings"),
                              children: [
                                ListTile(
                                  horizontalTitleGap: 5.0,
                                  leading: const Icon(Icons.label_important_outline),
                                  title: const Text("List Of Content"),
                                  onTap: () {
                                    Get.to(() => const ListOfContent(), transition: Transition.leftToRight);
                                  },
                                ),
                                ListTile(
                                  leading: Image.asset('assets/images/color-swatcher-red.png', width: 16, height: 16),
                                  title: const Text("Contract info"),
                                  onTap: () async {
                                    Get.toNamed(Routes.HOME_SETTING, arguments: "Contract info");
                                  },
                                ),
                                ListTile(
                                  leading: Image.asset('assets/images/color-swatcher-red.png', width: 16, height: 16),
                                  title: const Text("Marquee info"),
                                  onTap: () async {
                                    Get.to(() => const MarqueeInfoView(), arguments: "Marquee info");
                                  },
                                ),
                                ListTile(
                                  leading: Image.asset('assets/images/color-swatcher-red.png', width: 16, height: 16),
                                  title: const Text("About us page"),
                                  onTap: () async {
                                    Helpers.showComingEmoji();
                                  },
                                ),
                                ListTile(
                                  leading: Image.asset('assets/images/color-swatcher-red.png', width: 16, height: 16),
                                  title: const Text("Contract list"),
                                  onTap: () async {
                                    Helpers.showComingEmoji();
                                  },
                                ),
                              ],
                            ),
                          ),
                          Material(
                            child: ListTile(
                              horizontalTitleGap: 5.0,
                              leading: const Icon(Icons.settings),
                              title: const Text("Settings"),
                              onTap: () {
                                Get.back();
                                Get.to(
                                  () => const SettingView(),
                                  transition: Transition.leftToRight,
                                  duration: const Duration(milliseconds: 360),
                                  curve: Curves.easeInOut,
                                );
                              },
                            ),
                          ),
                          Material(
                            child: ListTile(
                              horizontalTitleGap: 2.0,
                              contentPadding: const EdgeInsets.only(left: 20),
                              leading: const Icon(Icons.person_outline_rounded),
                              title: const Text("All Admin List"),
                              onTap: () {
                                Helpers.showComingEmoji();
                              },
                            ),
                          ),
                          Material(
                            child: ListTile(
                              horizontalTitleGap: 5.0,
                              title: const Text("All User List"),
                              leading: const Icon(Icons.people_alt_outlined),
                              onTap: () => Get.toNamed(Routes.ALLUSER),
                            ),
                          ),
                          Material(
                            child: ListTile(
                              horizontalTitleGap: 5.0,
                              title: const Text("Market At a Glance"),
                              leading: const Icon(Icons.collections_bookmark),
                              onTap: () {
                                Helpers.showComingEmoji();
                              },
                            ),
                          ),
                          Material(
                            child: ListTile(
                              horizontalTitleGap: 5.0,
                              title: const Text("Feedback List"),
                              leading: const Icon(Icons.feedback_outlined),
                              onTap: () {
                                Helpers.showComingEmoji();
                              },
                            ),
                          ),
                          Material(
                            child: ListTile(
                              horizontalTitleGap: 5.0,
                              title: const Text("Logout"),
                              leading: const Icon(Icons.logout_sharp),
                              onTap: () async {
                                EasyLoading.show(dismissOnTap: true, status: "Loading...");
                                await UserProvider().logout();
                                await Future.wait([
                                  pref.remove('initScreen'),
                                  pref.remove('user_token'),
                                  pref.remove('user_name'),
                                  pref.remove('user_email'),
                                  pref.remove('user_phone'),
                                  pref.remove('user_photo'),
                                  pref.remove('user_type'),
                                ]);

                                await Future.delayed(const Duration(milliseconds: 800));
                                EasyLoading.dismiss();
                                Get.offAllNamed(Routes.LOGIN);
                              },
                            ),
                          ),
                          SizedBox(height: Get.height * 0.07),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 45),
                ],
              ),
              const Positioned(left: 0, bottom: 0, child: _DrawerFooterWidget()),
            ],
          ),
        ),
      ),
    );
  }
}

class _DrawerFooterWidget extends StatelessWidget {
  const _DrawerFooterWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width,
      color: Colors.white,
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.only(left: Get.width * 0.148),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          //crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 10),
            InkWell(
              onTap: () async => await launchUrl(Uri(scheme: "tel", path: "+8801712162658")),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.0),
                  gradient: const LinearGradient(colors: [Color(0xffFAA64B), Color(0xffF5244F)]),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.phone, size: 24, color: Colors.white),
                    SizedBox(width: 10),
                    Text('Call Now', style: TextStyle(fontSize: 18, color: Colors.white)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            const Text('Version: 1.0.0', style: TextStyle(fontSize: 14)),
            // const SizedBox(
            //   height: 10,
            // ),
          ],
        ),
      ),
    );
  }
}
