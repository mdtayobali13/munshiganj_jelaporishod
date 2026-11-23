import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:market_app/app/data/providers/user_provider.dart';
import 'package:market_app/app/modules/customer_home/views/shop_list_view.dart';
import 'package:market_app/main.dart';
import 'package:url_launcher/url_launcher.dart';
import '../modules/login/views/contract_us.dart';
import '../routes/app_pages.dart';

class CustomerDrawer extends StatelessWidget {
  const CustomerDrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Container(
        height: Get.height,
        width: Get.width,
        color: Colors.white,
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            // mainAxisSize: MainAxisSize.max,
            // mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const SizedBox(height: 20.0),
              Material(
                child: ListTile(
                  onTap: () => Get.toNamed(Routes.USER),
                  leading: CachedNetworkImage(
                    alignment: Alignment.center,
                    imageUrl: pref.getString('user_photo') ?? "",
                    imageBuilder: (context, imageProvider) => Container(
                      height: 60,
                      width: 60,
                      alignment: AlignmentDirectional.center,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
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
                      child: CircleAvatar(
                        backgroundImage: NetworkImage(pref.getString('user_photo') ?? ""),
                        radius: 30,
                        //backgroundColor: Colors.grey,
                      ),
                    ),
                    placeholder: (context, url) => const CircularProgressIndicator(),
                    errorWidget: (context, url, error) =>
                        Image.asset('assets/images/profile1.png', height: 50, width: 50),
                  ),
                  title: Text(
                    pref.getString('user_name') ?? "",
                    style: const TextStyle(
                      fontFamily: "muli",
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF3E3E53),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  subtitle: Text(
                    pref.getString('user_phone') ?? "",
                    style: const TextStyle(
                      fontSize: 14,
                      fontFamily: "muli",
                      fontWeight: FontWeight.w200,
                      color: Color(0xFF3E3E53),
                    ),
                  ),
                ),
              ),
              Divider(color: Colors.grey[400]),
              Material(
                child: ListTile(
                  horizontalTitleGap: 5.0,
                  leading: const Icon(Icons.person_outline),
                  title: const Text(
                    "My Profile",
                    style: TextStyle(
                      fontFamily: "Poppins",
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF3E3E53),
                    ),
                  ),
                  onTap: () => Get.toNamed(Routes.USER),
                ),
              ),
              Material(
                child: ListTile(
                  horizontalTitleGap: 5.0,
                  leading: const Icon(Icons.wallet_outlined),
                  title: const Text(
                    "My Shop",
                    style: TextStyle(
                      fontFamily: "Poppins",
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF3E3E53),
                    ),
                  ),
                  onTap: () {
                    Get.to(
                      () => const MyShopListView(),
                      transition: Transition.leftToRight,
                      curve: Curves.fastOutSlowIn,
                      duration: const Duration(milliseconds: 360),
                    );
                  },
                ),
              ),
              Material(
                child: ListTile(
                  horizontalTitleGap: 5.0,
                  leading: const Icon(Icons.wallet_outlined),
                  title: const Text(
                    "Contact Details",
                    style: TextStyle(
                      fontFamily: "Poppins",
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF3E3E53),
                    ),
                  ),
                  onTap: () {
                    Get.to(
                      () => const ContactPage(),
                      transition: Transition.leftToRight,
                      curve: Curves.fastOutSlowIn,
                      duration: const Duration(milliseconds: 360),
                    );
                  },
                ),
              ),
              Material(
                child: ListTile(
                  horizontalTitleGap: 5.0,
                  title: const Text(
                    "Log out",
                    style: TextStyle(
                      fontFamily: "Poppins",
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF3E3E53),
                    ),
                  ),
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
              const Spacer(),
              const Align(alignment: Alignment.bottomCenter, child: _DrawerFooterWidget()),
              SizedBox(height: Get.height * 0.0277),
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
            const Text('Version: 8.9.0', style: TextStyle(fontSize: 14)),
            // const SizedBox(
            //   height: 10,
            // ),
          ],
        ),
      ),
    );
  }
}
