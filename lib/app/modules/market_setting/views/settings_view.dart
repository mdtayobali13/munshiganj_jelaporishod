import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../../data/helpers.dart';
import '../controllers/market_setting_controller.dart';

class SettingView extends GetView {
  const SettingView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MarketSettingController());
    return Scaffold(
        appBar: AppBar(
          elevation: 0,
          title: const Text('Settings'),
          centerTitle: true,
          leading: IconButton(
              onPressed: () => Get.back(),
              icon: const Icon(
                Icons.arrow_back_ios,
                color: Colors.black,
              )),
        ),
        body: Obx(
          () => controller.isLoading.value
              ? Center(
                  child: LoadingAnimationWidget.hexagonDots(color: Colors.redAccent, size: 50),
                )
              : ListView(
                  physics: const ClampingScrollPhysics(),
                  padding: const EdgeInsets.all(20),
                  shrinkWrap: true,
                  children: [
                    const SizedBox(
                      height: 15.0,
                    ),
                    customRichText("Company Name", "*"),
                    Container(
                      height: 45,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                            color: Colors.grey.shade400,
                          )),
                      child: TextField(
                        controller: controller.companyNameController,
                        textInputAction: TextInputAction.next,
                        style: const TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                        keyboardType: TextInputType.name,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                          border: const OutlineInputBorder(borderSide: BorderSide.none),
                          hintText: controller.setting.name ?? "",
                          hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    customRichText("Slogan", "*"),
                    Container(
                      height: 45,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                            color: Colors.grey.shade400,
                          )),
                      child: TextField(
                        controller: controller.sloganController,
                        style: const TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                          border: const OutlineInputBorder(borderSide: BorderSide.none),
                          hintText: "${controller.setting.slogan ?? ""}",
                          hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    customRichText("Eshtablished", "*"),
                    Container(
                      height: 45,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: Colors.grey.shade400,
                          )),
                      child: TextField(
                        controller: controller.eshtablishedController,
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                          border: const OutlineInputBorder(borderSide: BorderSide.none),
                          hintText: controller.setting.eshtablished ?? "",
                          hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    customRichText("License Code", "*"),
                    Container(
                      height: 45,
                      alignment: Alignment.topLeft,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                            color: Colors.grey.shade400,
                          )),
                      child: TextField(
                        controller: controller.licensecodeController,
                        keyboardType: TextInputType.text,
                        textInputAction: TextInputAction.none,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                          border: const OutlineInputBorder(borderSide: BorderSide.none),
                          hintText: controller.setting.licensecode ?? "",
                          hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    customRichText("Header url", "*"),
                    Container(
                      height: 45,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                            color: Colors.grey.shade400,
                          )),
                      child: TextField(
                        controller: controller.headerurlController,
                        keyboardType: TextInputType.text,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                          border: const OutlineInputBorder(borderSide: BorderSide.none),
                          hintText: controller.setting.headerurl ?? "",
                          hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    customRichText("Phone", "*"),
                    Container(
                      height: 45,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                            color: Colors.grey.shade400,
                          )),
                      child: TextField(
                        controller: controller.phoneController,
                        textInputAction: TextInputAction.next,
                        style: const TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                        keyboardType: TextInputType.phone,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                          border: const OutlineInputBorder(borderSide: BorderSide.none),
                          hintText: controller.setting.phone ?? "",
                          hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    customRichText("Email", "*"),
                    Container(
                      height: 45,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                            color: Colors.grey.shade400,
                          )),
                      child: TextField(
                        controller: controller.emailController,
                        textInputAction: TextInputAction.next,
                        style: const TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                          border: const OutlineInputBorder(borderSide: BorderSide.none),
                          hintText: controller.setting.email ?? "",
                          hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    customRichText("Market Address", "*"),
                    Container(
                      height: 55,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                            color: const Color(0xffBDBDBD),
                          )),
                      child: TextField(
                        controller: controller.addressController,
                        textInputAction: TextInputAction.next,
                        style: const TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                          border: const OutlineInputBorder(borderSide: BorderSide.none),
                          hintText: controller.setting.address ?? "",
                          hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    customRichText("Meta Title", "*"),
                    Container(
                      height: 45,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                            color: const Color(0xffBDBDBD),
                          )),
                      child: TextField(
                        controller: controller.metaTitleController,
                        textInputAction: TextInputAction.next,
                        style: const TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                          border: const OutlineInputBorder(borderSide: BorderSide.none),
                          hintText: controller.setting.metaTitle ?? "",
                          hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    customRichText("Meta Description", "*"),
                    Container(
                      height: 45,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                            color: const Color(0xffBDBDBD),
                          )),
                      child: TextField(
                        controller: controller.metaDescriptionController,
                        textInputAction: TextInputAction.done,
                        style: const TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                          border: const OutlineInputBorder(borderSide: BorderSide.none),
                          hintText: controller.setting.metaDescription ?? "",
                          hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    customRichText("Meta Keywords", "*"),
                    Container(
                      height: 45,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                            color: const Color(0xffBDBDBD),
                          )),
                      child: TextField(
                        controller: controller.metaKeywordController,
                        textInputAction: TextInputAction.done,
                        style: const TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                          border: const OutlineInputBorder(borderSide: BorderSide.none),
                          hintText: controller.setting.metaKeywords ?? "",
                          hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    customRichText("Website", "*"),
                    Container(
                      height: 45,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                            color: const Color(0xffBDBDBD),
                          )),
                      child: TextField(
                        controller: controller.websiteController,
                        keyboardType: TextInputType.text,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                          border: const OutlineInputBorder(borderSide: BorderSide.none),
                          hintText: controller.setting.website ?? "",
                          hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    customRichText("Facebook Page url", "*"),
                    Container(
                      height: 45,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                            color: const Color(0xffBDBDBD),
                          )),
                      child: TextField(
                        controller: controller.facebookPageUrlController,
                        keyboardType: TextInputType.text,
                        textInputAction: TextInputAction.done,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                          border: const OutlineInputBorder(borderSide: BorderSide.none),
                          hintText: controller.setting.facebookPageUrl ?? "",
                          hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              customRichText("Road No", "*"),
                              Container(
                                height: 45,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(5),
                                    border: Border.all(
                                      color: const Color(0xffBDBDBD),
                                    )),
                                child: TextField(
                                  controller: controller.roadController,
                                  keyboardType: TextInputType.number,
                                  textInputAction: TextInputAction.done,
                                  decoration: InputDecoration(
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                                    border: const OutlineInputBorder(borderSide: BorderSide.none),
                                    hintText: controller.setting.road ?? "",
                                    hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 5,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              customRichText("Ward No", "*"),
                              Container(
                                height: 45,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(5),
                                    border: Border.all(
                                      color: const Color(0xffBDBDBD),
                                    )),
                                child: TextField(
                                  controller: controller.wardController,
                                  keyboardType: TextInputType.number,
                                  textInputAction: TextInputAction.done,
                                  decoration: InputDecoration(
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                                    border: const OutlineInputBorder(borderSide: BorderSide.none),
                                    hintText: controller.setting.wardNo ?? "",
                                    hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              customRichText("Post Office", "*"),
                              Container(
                                height: 45,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(5),
                                    border: Border.all(
                                      color: const Color(0xffBDBDBD),
                                    )),
                                child: TextField(
                                  controller: controller.postOfficeController,
                                  keyboardType: TextInputType.number,
                                  textInputAction: TextInputAction.done,
                                  decoration: InputDecoration(
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                                    border: const OutlineInputBorder(borderSide: BorderSide.none),
                                    hintText: controller.setting.postOffice ?? "",
                                    hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 5,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              customRichText("Upazilla", "*"),
                              Container(
                                height: 45,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(5),
                                    border: Border.all(
                                      color: const Color(0xffBDBDBD),
                                    )),
                                child: TextField(
                                  controller: controller.upazillaController,
                                  keyboardType: TextInputType.number,
                                  textInputAction: TextInputAction.done,
                                  decoration: InputDecoration(
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                                    border: const OutlineInputBorder(borderSide: BorderSide.none),
                                    hintText: controller.setting.upazilla ?? "",
                                    hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    customRichText("District", "*"),
                    Container(
                      height: 45,
                      alignment: Alignment.topLeft,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                            color: const Color(0xffBDBDBD),
                          )),
                      child: TextField(
                        controller: controller.districtController,
                        keyboardType: TextInputType.text,
                        textInputAction: TextInputAction.none,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                          border: const OutlineInputBorder(borderSide: BorderSide.none),
                          hintText: controller.setting.district ?? "",
                          hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: Get.height * 0.02777,
                    ),
                    Helpers.customButton(
                      title: 'Submit',
                      onPressed: () {
                        controller.updateSettings();
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                  ],
                ),
        ));
  }

  Column customRichText(String l1, String l2) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: "$l1 ",
            style: const TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', color: Colors.black, fontWeight: FontWeight.bold),
            children: <TextSpan>[
              TextSpan(
                text: l2,
                style: const TextStyle(fontFamily: 'HindSiliguri', fontSize: 16, fontWeight: FontWeight.w300, color: Colors.red),
              ),
            ],
          ),
        ),
        const SizedBox(
          height: 10,
        )
      ],
    );
  }
}
