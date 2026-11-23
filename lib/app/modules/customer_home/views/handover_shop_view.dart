import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:market_app/app/modules/customer_home/controllers/customer_home_controller.dart';
import '../../../data/helpers.dart';

class HandoverShopView extends StatefulWidget {
  const HandoverShopView({Key? key, required this.shopModelId}) : super(key: key);
  final int shopModelId;

  @override
  State<HandoverShopView> createState() => _HandoverShopViewState();
}

class _HandoverShopViewState extends State<HandoverShopView> {
  late final CustomerHomeController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.isRegistered<CustomerHomeController>()
        ? Get.find<CustomerHomeController>()
        : Get.put(CustomerHomeController());
    WidgetsBinding.instance.addPostFrameCallback(
      (_) async => await Future.wait([
        controller.getHandOverData(widget.shopModelId),
        controller.getShopDetailsData(widget.shopModelId),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Handover Shop'),
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
      ),
      body: SafeArea(
        child: Obx(
          () => controller.isShopDetailsLoading.value
              ? Center(child: LoadingAnimationWidget.staggeredDotsWave(color: const Color(0xff19633B), size: 50))
              : SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  padding: const EdgeInsets.only(left: 12, right: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      const Text(
                        "Select Transfer Type:",
                        style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 3),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            onTap: () {
                              controller.transferType.value = 1;
                            },
                            child: Container(
                              width: Get.width * 0.36496,
                              // width: 150.w,
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: controller.transferType.value == 1
                                      ? Colors.red
                                      : Colors.black26.withOpacity(0.05),
                                ),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Row(
                                children: [
                                  controller.transferType.value == 1
                                      ? const Icon(Icons.radio_button_checked, color: Color(0xFFEC2029))
                                      : const Icon(Icons.radio_button_off_rounded, color: Colors.black),
                                  Text(
                                    "Direct Transfer",
                                    style: TextStyle(
                                      fontFamily: 'HindSiliguri',
                                      fontSize: 14 * Get.textScaleFactor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              controller.transferType.value = 2;
                            },
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              // width: 150.w,
                              width: Get.width * 0.36496,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: controller.transferType.value == 2
                                      ? Colors.red
                                      : Colors.black26.withOpacity(0.05),
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                children: [
                                  controller.transferType.value == 2
                                      ? const Icon(Icons.radio_button_checked, color: Color(0xFFEC2029))
                                      : const Icon(Icons.radio_button_off_rounded, color: Colors.black),
                                  Text(
                                    "One to One",
                                    style: TextStyle(
                                      fontFamily: 'HindSiliguri',
                                      fontSize: 14 * Get.textScaleFactor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      Visibility(
                        visible: controller.transferType.value == 2,
                        maintainAnimation: true,
                        maintainState: true,
                        child: AnimatedOpacity(
                          duration: const Duration(milliseconds: 1200),
                          curve: Curves.fastOutSlowIn,
                          opacity: controller.transferType.value == 2 ? 1 : 0,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 10),
                              const Text(
                                "Transfer To:",
                                style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 3),
                              CreateCatDropdownList(catCon: controller),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        "Select Date:",
                        style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 3),
                      Container(
                        height: 55,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(color: Colors.red, width: 0.5),
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: ListTile(
                            onTap: () async {
                              controller.transferDate.value = await Helpers.selectDate(context);
                            },
                            title: Text(
                              " Date :  ${controller.transferDate.value}",
                              style: const TextStyle(fontFamily: 'HindSiliguri', color: Colors.black, fontSize: 16),
                            ),
                            trailing: const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.black38),
                          ),
                        ),
                      ),
                      SizedBox(height: Get.height * 0.02083),
                      Container(
                        height: Get.height * 0.12711,
                        alignment: Alignment.topLeft,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(color: Colors.red, width: 0.5),
                        ),
                        child: TextField(
                          controller: controller.reasonController,
                          keyboardType: TextInputType.text,
                          textInputAction: TextInputAction.done,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                            border: const OutlineInputBorder(borderSide: BorderSide.none),
                            hintText: "Write Reason why transfer your shop",
                            hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 14),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          if (controller.transferType.value == 2 && controller.selectUser.value == "0") {
                            Helpers.showMessage(
                              title: "Select user",
                              message: "Select next owner",
                              duration: 3,
                              bgColor: Colors.red,
                            );
                            return;
                          }
                          controller.postHandOverShop(shopId: widget.shopModelId);
                        },
                        child: Container(
                          height: 55,
                          width: double.maxFinite,
                          alignment: Alignment.center,
                          padding: const EdgeInsets.all(10),
                          child: const Text(
                            "Transfer Shop",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                              fontFamily: 'HindSiliguri',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}

class CreateCatDropdownList extends StatelessWidget {
  const CreateCatDropdownList({Key? key, required this.catCon}) : super(key: key);
  final CustomerHomeController catCon;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => DropdownButtonHideUnderline(
        child: DropdownButton2(
          hint: const Text("Select User"),
          buttonStyleData: ButtonStyleData(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              border: Border.all(color: Colors.red),
              color: Colors.white,
            ),
            padding: const EdgeInsets.only(left: 8, right: 8),
          ),
          dropdownStyleData: DropdownStyleData(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(14), color: Colors.white),
            elevation: 8,
            offset: const Offset(0, 0),
            padding: const EdgeInsets.only(left: 14, right: 14),
            maxHeight: Get.height * 0.40,
            width: Get.width * 0.95,
          ),
          isExpanded: true,
          iconStyleData: const IconStyleData(
            icon: Icon(Icons.arrow_drop_down),
            iconSize: 14,
            iconEnabledColor: Colors.yellow,
            iconDisabledColor: Colors.grey,
          ),
          items: catCon.catUserItem.value,
          valueListenable: ValueNotifier<String?>(catCon.selectUser.value),

          onChanged: (value) {
            print(value);
            print('====selected person id$value');
            catCon.selectUser.value = value as String;
            // userCon.changeCat(id: value);
          },
        ),
      ),
    );
  }
}
