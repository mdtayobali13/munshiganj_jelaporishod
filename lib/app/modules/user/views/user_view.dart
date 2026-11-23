import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:market_app/app/modules/user/views/profile_update_view.dart';
import '../../../data/helpers.dart';
import '../controllers/user_controller.dart';

class UserView extends GetView<UserController> {
  const UserView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () => Get.back(), icon: const Icon(Icons.arrow_back_ios)),
        title: const Text(
          'Your Profile',
          style: TextStyle(fontSize: 18, fontFamily: 'muli', fontWeight: FontWeight.w800),
        ),
        centerTitle: true,
        actions: [
          Helpers.TopRightButton(
              title: " Edit  ",
              onClick: () => Get.to(() => ProfileUpdate(userController: controller),
                  duration: const Duration(milliseconds: 350), curve: Curves.easeInOut, transition: Transition.leftToRightWithFade)),
          const Text('  ')
        ],
      ),
      //backgroundColor:const Color(0xfff637ec),
      body: Obx(
        () => controller.isLoading.value
            ? Center(child: LoadingAnimationWidget.staggeredDotsWave(color: const Color(0xff19633B), size: 50))
            : RefreshIndicator(
                onRefresh: () async {
                  await controller.getUserProfileData();
                },
                child: ListView(
                  physics: const ClampingScrollPhysics(),
                  padding: const EdgeInsets.all(20),
                  shrinkWrap: true,
                  children: [
                    CachedNetworkImage(
                        imageUrl: controller.userProfile.photo.toString(),
                        height: 150,
                        width: 150,
                        imageBuilder: (context, imageProvider) => Container(
                              alignment: Alignment.center,
                              height: 150,
                              width: 150,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                boxShadow: [BoxShadow(blurRadius: 5, color: Colors.blueGrey, spreadRadius: 1)],
                              ),
                              child: CircleAvatar(
                                backgroundImage: NetworkImage(controller.userProfile.photo ?? ""),
                                radius: 75,
                                backgroundColor: Colors.grey,
                              ),
                            ),
                        placeholder: (context, url) => Image.asset(
                              'assets/images/profile1.png',
                            ),
                        errorWidget: (context, url, error) => Image.asset(
                              'assets/images/profile1.png',
                            )),
                    const SizedBox(
                      height: 15,
                    ),
                    Container(
                      padding: const EdgeInsets.all(10),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xffD4D5D6).withOpacity(0.7),
                            spreadRadius: 0,
                            blurStyle: BlurStyle.outer,
                            blurRadius: 20,
                            offset: Offset(0, 0),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const SizedBox(
                            height: 8,
                          ),
                          Row(
                            children: [
                              const Text(
                                'Name : ',
                                style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                              ),
                              Text(
                                controller.userProfile.name ?? "",
                                style: const TextStyle(fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w300, color: Colors.black38),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 8,
                          ),
                          Row(
                            children: [
                              const Text(
                                'Email : ',
                                style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                              ),
                              Text(
                                controller.userProfile.emal ?? "",
                                style: const TextStyle(fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w300, color: Colors.black38),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 8,
                          ),
                          Row(
                            children: [
                              const Text(
                                'Number : ',
                                style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                              ),
                              Text(
                                controller.userProfile.phone ?? "",
                                style: const TextStyle(fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w300, color: Colors.black38),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 8,
                          ),
                          Row(
                            children: [
                              const Text(
                                'Father name : ',
                                style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                              ),
                              Text(
                                controller.userProfile.fatherName ?? "",
                                style: const TextStyle(fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w300, color: Colors.black38),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 8,
                          ),
                          Row(
                            children: [
                              const Text(
                                'Mother Name : ',
                                style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                              ),
                              Text(
                                controller.userProfile.motherName ?? "",
                                style: const TextStyle(fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w300, color: Colors.black38),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 8,
                          ),
                          Row(
                            children: [
                              const Text(
                                'Birth date : ',
                                style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                              ),
                              Text(
                                controller.userProfile.dateOfBirth ?? "",
                                style: const TextStyle(fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w300, color: Colors.black38),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 8,
                          ),
                          Row(
                            children: [
                              const Text(
                                'Gender : ',
                                style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                              ),
                              Text(
                                controller.userProfile.gender ?? "",
                                style: const TextStyle(fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w300, color: Colors.black38),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 8,
                          ),
                          Row(
                            children: [
                              const Text(
                                'NID : ',
                                style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                              ),
                              Text(
                                controller.userProfile.nidNo == null ? "" : controller.userProfile.nidNo.toString(),
                                style: const TextStyle(fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w300, color: Colors.black38),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              const Text(
                                'Birth Certificate No : ',
                                style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                              ),
                              Text(
                                ' ${controller.userProfile.birthCertificateNo ?? ""}',
                                style: const TextStyle(fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w300, color: Colors.black38),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              const Text(
                                'Present address : ',
                                style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                              ),
                              Text(
                                '${controller.userProfile.preUpazila?.name ?? ""},${controller.userProfile.preDistrict?.name ?? ""},${controller.userProfile.preDivision?.name ?? ""}, ${controller.userProfile.preAddress ?? ""}',
                                style: const TextStyle(fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w300, color: Colors.black38),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              const Text(
                                'Permanent address : ',
                                style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                              ),
                              Text(
                                '${controller.userProfile.perUpazila?.name ?? ""},${controller.userProfile.perDistrict?.name ?? ""},${controller.userProfile.perDivision?.name ?? ""}, ${controller.userProfile.perAddress ?? ""}',
                                style: const TextStyle(fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w300, color: Colors.black38),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: Get.height * 0.1059,
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
