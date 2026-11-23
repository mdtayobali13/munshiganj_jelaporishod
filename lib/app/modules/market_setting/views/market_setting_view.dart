import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../../data/helpers.dart';
import '../../../global_widget/custom_textFeild.dart';
import '../controllers/market_setting_controller.dart';

class MarketSettingView extends GetView<MarketSettingController> {
  const MarketSettingView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          elevation: 0,
          title: const Text('Market Setting Form'),
          centerTitle: true,
          leading: IconButton(
              onPressed: () => Get.back(),
              icon: const Icon(
                Icons.arrow_back_ios,
                color: Colors.white,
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
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: customTextField(
                            hintText: "${controller.marketSettingViewModel.vatRate ?? ""}",
                            label1Text: "Vat Rate(%)",
                            textController: controller.vatRateController,
                            textInputType: TextInputType.number,
                            textInputAction: TextInputAction.done,
                            onchange: (v) {
                              print(v);
                            },
                          ),
                        ),
                        const SizedBox(
                          width: 3,
                        ),
                        Expanded(
                          child: customTextField(
                            hintText: "${controller.marketSettingViewModel.itCharge ?? ""}",
                            label1Text: "IT Charge(%)",
                            textController: controller.itChargeController,
                            textInputType: TextInputType.number,
                            textInputAction: TextInputAction.done,
                            onchange: (v) {
                              print(v);
                            },
                          ),
                        ),
                      ],
                    ),
                    /*const SizedBox(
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
                              RichText(
                                text: const TextSpan(
                                  text: "Fine Type ",
                                  style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', color: Colors.black, fontWeight: FontWeight.bold),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: "*",
                                      style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 16, fontWeight: FontWeight.w300, color: Colors.red),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Container(
                                height: 45,
                                alignment: Alignment.centerLeft,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton2<String>(
                                    isExpanded: true,
                                    hint: Text(
                                      controller.marketSettingViewModel.fineType ?? "",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Theme.of(context).hintColor,
                                      ),
                                    ),
                                    items: controller.listitems
                                        .map((String item) => DropdownMenuItem<String>(
                                      value: item,
                                      child: Text(
                                        item,
                                        style: const TextStyle(
                                          fontSize: 14,
                                        ),
                                      ),
                                    ))
                                        .toList(),
                                    // value: controller.relation.value,
                                    value: controller.fineType.value == "" ? null : controller.fineType.value,
                                    onChanged: (String? value) {
                                      controller.fineType.value = value.toString();
                                      print(
                                        controller.fineType.value,
                                      );
                                    },
                                    iconDisabledColor: Colors.red,
                                    iconSize: 40,
                                    buttonElevation: 20,
                                    icon: const Icon(Icons.arrow_drop_down),
                                    buttonPadding: const EdgeInsets.only(left: 8, right: 8),
                                    itemHeight: 60,
                                    itemPadding: const EdgeInsets.only(left: 14, right: 14),
                                    dropdownMaxHeight: Get.height * 0.40,
                                    dropdownWidth: Get.width * 0.95,
                                    dropdownPadding: null,
                                    buttonDecoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      border: Border.all(
                                        color: const Color(0xffBDBDBD),
                                      ),
                                      color: Colors.white,
                                      // boxShadow: [Helpers.customBoxShadow()]
                                    ),
                                    dropdownDecoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14),
                                      color: Colors.white,
                                    ),
                                    dropdownElevation: 8,
                                    scrollbarRadius: const Radius.circular(40),
                                    scrollbarThickness: 6,
                                    scrollbarAlwaysShow: true,
                                    offset: const Offset(0, 0),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 3,
                        ),
                        Expanded(
                            child: customTextField(
                              hintText: "${controller.marketSettingViewModel.fineRate ?? ""}",
                              label1Text: "Fine Rate",
                              textController: controller.fineRateController,
                              textInputType: TextInputType.number,
                              onchange: (v) {
                                print(v);
                              },
                            )),
                      ],
                    ),*/
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                            child: customTextField(
                          hintText: controller.marketSettingViewModel.bankName ?? "",
                          label1Text: "Bank Name",
                          textController: controller.bankNameController,
                          textInputType: TextInputType.text,
                          textInputAction: TextInputAction.done,
                          onchange: (v) {
                            print(v);
                          },
                        )),
                        const SizedBox(
                          width: 5,
                        ),
                        // Expanded(
                        //     child: customTextField(
                        //   hintText: "${controller.marketSettingViewModel.bankRate ?? ""}",
                        //   label1Text: "Bank Rate",
                        //   textController: controller.bankRateController,
                        //   textInputType: TextInputType.number,
                        //   textInputAction: TextInputAction.done,
                        //   onchange: (v) {
                        //     print(v);
                        //   },
                        // )),
                        // Expanded(
                        //   child: Column(
                        //     crossAxisAlignment: CrossAxisAlignment.start,
                        //     children: [
                        //       RichText(
                        //         text: const TextSpan(
                        //           text: "Bank Active ",
                        //           style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', color: Colors.black, fontWeight: FontWeight.bold),
                        //           children: <TextSpan>[
                        //             TextSpan(
                        //               text: "*",
                        //               style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 16, fontWeight: FontWeight.w300, color: Colors.red),
                        //             ),
                        //           ],
                        //         ),
                        //       ),
                        //       const SizedBox(
                        //         height: 10,
                        //       ),
                        //       Container(
                        //         height: 45,
                        //         alignment: Alignment.centerLeft,
                        //         decoration: BoxDecoration(
                        //           color: Colors.white,
                        //           borderRadius: BorderRadius.circular(5),
                        //         ),
                        //         child: DropdownButtonHideUnderline(
                        //           child: DropdownButton2<String>(
                        //             isExpanded: true,
                        //             hint: Text(
                        //               controller.marketSettingViewModel.bankActive != null
                        //                   ? controller.marketSettingViewModel.bankActive == 1
                        //                   ? "Yes"
                        //                   : "No"
                        //                   : "Select One",
                        //               style: TextStyle(
                        //                 fontSize: 14,
                        //                 color: Theme.of(context).hintColor,
                        //               ),
                        //             ),
                        //             items: controller.bank
                        //                 .map((String item) => DropdownMenuItem<String>(
                        //               value: item,
                        //               child: Text(
                        //                 item,
                        //                 style: const TextStyle(
                        //                   fontSize: 14,
                        //                 ),
                        //               ),
                        //             ))
                        //                 .toList(),
                        //             // value: controller.relation.value,
                        //             value: controller.isBankActive.value == "" ? null : controller.isBankActive.value,
                        //             onChanged: (String? value) {
                        //               controller.isBankActive.value = value.toString();
                        //               print(
                        //                 controller.isBankActive.value,
                        //               );
                        //             },
                        //             iconDisabledColor: Colors.red,
                        //             iconSize: 40,
                        //             buttonElevation: 20,
                        //             icon: const Icon(Icons.arrow_drop_down),
                        //             buttonPadding: const EdgeInsets.only(left: 8, right: 8),
                        //             itemHeight: 60,
                        //             itemPadding: const EdgeInsets.only(left: 14, right: 14),
                        //             dropdownMaxHeight: Get.height * 0.40,
                        //             dropdownWidth: Get.width * 0.95,
                        //             dropdownPadding: null,
                        //             buttonDecoration: BoxDecoration(
                        //               borderRadius: BorderRadius.circular(5),
                        //               border: Border.all(
                        //                 color: const Color(0xffBDBDBD),
                        //               ),
                        //               color: Colors.white,
                        //               // boxShadow: [Helpers.customBoxShadow()]
                        //             ),
                        //             dropdownDecoration: BoxDecoration(
                        //               borderRadius: BorderRadius.circular(14),
                        //               color: Colors.white,
                        //             ),
                        //             dropdownElevation: 8,
                        //             scrollbarRadius: const Radius.circular(40),
                        //             scrollbarThickness: 6,
                        //             scrollbarAlwaysShow: true,
                        //             offset: const Offset(0, 0),
                        //           ),
                        //         ),
                        //       ),
                        //     ],
                        //   ),
                        // ),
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
                              RichText(
                                text: const TextSpan(
                                  text: "Bank Active ",
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontFamily: 'HindSiliguri',
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: "*",
                                      style: TextStyle(
                                          fontFamily: 'HindSiliguri',
                                          fontSize: 16,
                                          fontWeight: FontWeight.w300,
                                          color: Colors.red),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Container(
                                height: 45,
                                alignment: Alignment.centerLeft,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton2<String>(
                                    isExpanded: true,
                                    hint: Text(
                                      controller.marketSettingViewModel.bankActive != null
                                          ? controller.marketSettingViewModel.bankActive == 1
                                              ? "Yes"
                                              : "No"
                                          : "Select One",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Theme.of(context).hintColor,
                                      ),
                                    ),
                                    items: controller.bank
                                        .map((String item) => DropdownItem<String>(
                                              value: item,
                                              child: Text(
                                                item,
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ))
                                        .toList(),
                                    // value: controller.relation.value,
                                    valueListenable: ValueNotifier<String?>(
                                      controller.isBankActive.value == "" ? null : controller.isBankActive.value,
                                    ),
                                    onChanged: (String? value) {
                                      controller.isBankActive.value = value.toString();
                                      print(
                                        controller.isBankActive.value,
                                      );
                                    },
                                    dropdownStyleData: DropdownStyleData(
                                      padding: const EdgeInsets.only(left: 14, right: 14),
                                      decoration: const BoxDecoration(
                                        borderRadius: BorderRadius.all(Radius.circular(14)),
                                        color: Colors.white,
                                      ),
                                      elevation: 8,
                                      direction: DropdownDirection.left,
                                      scrollPadding: null,
                                      maxHeight: Get.height * 0.40,
                                      width: Get.width * 0.95,
                                      offset: const Offset(0, 0),
                                    ),
                                    iconStyleData: const IconStyleData(
                                      icon: Icon(Icons.arrow_drop_down),
                                      iconSize: 40,
                                      iconDisabledColor: Colors.red,
                                    ),
                                    buttonStyleData: ButtonStyleData(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        border: Border.all(
                                          color: Colors.red,
                                        ),
                                        color: Colors.white,
                                        // boxShadow: [Helpers.customBoxShadow()]
                                      ),
                                      elevation: 20,
                                      padding: const EdgeInsets.only(left: 8, right: 8),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 3,
                        ),
                        Expanded(
                            child: customTextField(
                          hintText: controller.marketSettingViewModel.bankDraftNo ?? "",
                          label1Text: "Bank Account No ",
                          textController: controller.bankDraftNoController,
                          textInputType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                          onchange: (v) {
                            print(v);
                          },
                        )),
                      ],
                    ),
                    /* const SizedBox(
                      height: 10,
                    ),
                    customTextField(
                      hintText: controller.marketSettingViewModel.bkashNo ?? "",
                      label1Text: "bkash No",
                      textController: controller.bkashNumberController,
                      textInputType: TextInputType.number,
                      textInputAction: TextInputAction.done,
                      onchange: (v) {
                        print(v);
                      },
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
                              RichText(
                                text: const TextSpan(
                                  text: "bkash Active ",
                                  style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', color: Colors.black, fontWeight: FontWeight.bold),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: "*",
                                      style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 16, fontWeight: FontWeight.w300, color: Colors.red),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Container(
                                height: 45,
                                alignment: Alignment.centerLeft,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton2<String>(
                                    isExpanded: true,
                                    hint: Text(
                                      controller.marketSettingViewModel.bankActive != null
                                          ? controller.marketSettingViewModel.bkashActive == 1
                                              ? "Yes"
                                              : "No"
                                          : "Select One",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Theme.of(context).hintColor,
                                      ),
                                    ),
                                    items: controller.bank
                                        .map((String item) => DropdownMenuItem<String>(
                                              value: item,
                                              child: Text(
                                                item,
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ))
                                        .toList(),
                                    // value: controller.relation.value,
                                    value: controller.isbKashActive.value == "" ? null : controller.isbKashActive.value,
                                    onChanged: (String? value) {
                                      controller.isbKashActive.value = value.toString();
                                      print(
                                        controller.isbKashActive.value,
                                      );
                                    },
                                    iconDisabledColor: Colors.red,
                                    iconSize: 40,
                                    buttonElevation: 20,
                                    icon: const Icon(Icons.arrow_drop_down),
                                    buttonPadding: const EdgeInsets.only(left: 8, right: 8),
                                    itemHeight: 60,
                                    itemPadding: const EdgeInsets.only(left: 14, right: 14),
                                    dropdownMaxHeight: Get.height * 0.40,
                                    dropdownWidth: Get.width * 0.95,
                                    dropdownPadding: null,
                                    buttonDecoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      border: Border.all(
                                        color: const Color(0xffBDBDBD),
                                      ),
                                      color: Colors.white,
                                      // boxShadow: [Helpers.customBoxShadow()]
                                    ),
                                    dropdownDecoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14),
                                      color: Colors.white,
                                    ),
                                    dropdownElevation: 8,
                                    scrollbarRadius: const Radius.circular(40),
                                    scrollbarThickness: 6,
                                    scrollbarAlwaysShow: true,
                                    offset: const Offset(0, 0),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 3,
                        ),
                        Expanded(
                          child: customTextField(
                            hintText: "${controller.marketSettingViewModel.bkashRate ?? ""}",
                            label1Text: "bKash Rate",
                            textController: controller.bkashRateController,
                            textInputType: TextInputType.number,
                            textInputAction: TextInputAction.done,
                            onchange: (v) {
                              print(v);
                            },
                          ),
                        )
                      ],
                    ),*/

                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: customTextField(
                            hintText: controller.marketSettingViewModel.nagadNo ?? "",
                            label1Text: "Nagad No",
                            textController: controller.nagadNumberController,
                            textInputAction: TextInputAction.done,
                            textInputType: TextInputType.number,
                            onchange: (v) {
                              print(v);
                            },
                          ),
                        ),
                        const SizedBox(
                          width: 3,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: const TextSpan(
                                  text: "Nagad Active ",
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontFamily: 'HindSiliguri',
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: "*",
                                      style: TextStyle(
                                          fontFamily: 'HindSiliguri',
                                          fontSize: 16,
                                          fontWeight: FontWeight.w300,
                                          color: Colors.red),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Container(
                                height: 45,
                                alignment: Alignment.centerLeft,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton2<String>(
                                    isExpanded: true,
                                    hint: Text(
                                      controller.marketSettingViewModel.nagadActive != null
                                          ? controller.marketSettingViewModel.nagadActive == 1
                                              ? "Yes"
                                              : "No"
                                          : "Select One",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Theme.of(context).hintColor,
                                      ),
                                    ),
                                    items: controller.bank
                                        .map((String item) => DropdownItem<String>(
                                              value: item,
                                              child: Text(
                                                item,
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ))
                                        .toList(),
                                    // value: controller.relation.value,
                                    // value: controller.relation.value,
                                    valueListenable: ValueNotifier<String?>(
                                      controller.isNagadActive.value == "" ? null : controller.isNagadActive.value,
                                    ),

                                    onChanged: (String? value) {
                                      controller.isNagadActive.value = value.toString();
                                      print(
                                        controller.isNagadActive.value,
                                      );
                                    },
                                    dropdownStyleData: DropdownStyleData(
                                      padding: const EdgeInsets.only(left: 14, right: 14),
                                      decoration: const BoxDecoration(
                                        borderRadius: BorderRadius.all(Radius.circular(14)),
                                        color: Colors.white,
                                      ),
                                      elevation: 8,
                                      direction: DropdownDirection.left,
                                      scrollPadding: null,
                                      maxHeight: Get.height * 0.40,
                                      width: Get.width * 0.95,
                                      offset: const Offset(0, 0),
                                    ),
                                    iconStyleData: const IconStyleData(
                                      icon: Icon(Icons.arrow_drop_down),
                                      iconSize: 40,
                                      iconDisabledColor: Colors.red,
                                    ),
                                    buttonStyleData: ButtonStyleData(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        border: Border.all(
                                          color: Colors.red,
                                        ),
                                        color: Colors.white,
                                        // boxShadow: [Helpers.customBoxShadow()]
                                      ),
                                      elevation: 20,
                                      padding: const EdgeInsets.only(left: 8, right: 8),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Expanded(
                        //   child: customTextField(
                        //     hintText: "${controller.marketSettingViewModel.nagadRate ?? ""}",
                        //     label1Text: "Nagad Rate",
                        //     textController: controller.nagadRateController,
                        //     textInputType: TextInputType.number,
                        //     textInputAction: TextInputAction.done,
                        //     onchange: (v) {
                        //       print(v);
                        //     },
                        //   ),
                        // )
                      ],
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: const TextSpan(
                                  text: "First Fine month",
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontFamily: 'HindSiliguri',
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: "",
                                      style: TextStyle(
                                          fontFamily: 'HindSiliguri',
                                          fontSize: 16,
                                          fontWeight: FontWeight.w300,
                                          color: Colors.red),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Container(
                                height: 45,
                                alignment: Alignment.centerLeft,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton2<int>(
                                    isExpanded: true,
                                    hint: Text(
                                      '${controller.marketSettingViewModel.firstFineMonth} Years',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Theme.of(context).hintColor,
                                      ),
                                    ),
                                    items: controller.numerList
                                        .map((int item) => DropdownItem<int>(
                                              value: item,
                                              child: Text(
                                                "${item}th Month ",
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ))
                                        .toList(),
                                    // REPLACED `value` WITH `valueListenable`
                                    valueListenable: ValueNotifier<int?>(
                                      controller.firstFineMonth.value == 0 ? null : controller.firstFineMonth.value,
                                    ),

                                    onChanged: (int? value) {
                                      controller.firstFineMonth.value = value!;
                                      print(controller.firstFineMonth.value);
                                    },
                                    dropdownStyleData: DropdownStyleData(
                                      padding: const EdgeInsets.only(left: 14, right: 14),
                                      decoration: const BoxDecoration(
                                        borderRadius: BorderRadius.all(Radius.circular(14)),
                                        color: Colors.white,
                                      ),
                                      elevation: 8,
                                      direction: DropdownDirection.left,
                                      scrollPadding: null,
                                      maxHeight: Get.height * 0.40,
                                      width: Get.width * 0.95,
                                      offset: const Offset(0, 0),
                                    ),
                                    iconStyleData: const IconStyleData(
                                      icon: Icon(Icons.arrow_drop_down),
                                      iconSize: 40,
                                      iconDisabledColor: Colors.red,
                                    ),
                                    buttonStyleData: ButtonStyleData(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        border: Border.all(
                                          color: Colors.red,
                                        ),
                                        color: Colors.white,
                                        // boxShadow: [Helpers.customBoxShadow()]
                                      ),
                                      elevation: 20,
                                      padding: const EdgeInsets.only(left: 8, right: 8),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 3,
                        ),
                        Expanded(
                          child: customTextField(
                            hintText: "${controller.marketSettingViewModel.firstFinePercentage ?? "0"}%",
                            label1Text: "Fine Percentage(%)",
                            label2Text: "",
                            textController: controller.firstFinePercentageController,
                            textInputType: TextInputType.number,
                            textInputAction: TextInputAction.done,
                            onchange: (v) {
                              print(v);
                            },
                          ),
                        )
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
                              RichText(
                                text: const TextSpan(
                                  text: "Second Fine month",
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontFamily: 'HindSiliguri',
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: "",
                                      style: TextStyle(
                                          fontFamily: 'HindSiliguri',
                                          fontSize: 16,
                                          fontWeight: FontWeight.w300,
                                          color: Colors.red),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Container(
                                height: 45,
                                alignment: Alignment.centerLeft,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton2<int>(
                                    isExpanded: true,
                                    hint: Text(
                                      '${controller.marketSettingViewModel.secondFineMonth ?? "0"} Years',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Theme.of(context).hintColor,
                                      ),
                                    ),
                                    items: controller.numerList
                                        .map((int item) => DropdownItem<int>(
                                              value: item,
                                              child: Text(
                                                "${item}th Month ",
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ))
                                        .toList(),
                                    valueListenable: ValueNotifier<int?>(
                                      controller.secondFineMonth.value == 0 ? null : controller.secondFineMonth.value,
                                    ),
                                    onChanged: (int? value) {
                                      controller.secondFineMonth.value = value!;
                                    },
                                    dropdownStyleData: DropdownStyleData(
                                      padding: const EdgeInsets.only(left: 14, right: 14),
                                      decoration: const BoxDecoration(
                                        borderRadius: BorderRadius.all(Radius.circular(14)),
                                        color: Colors.white,
                                      ),
                                      elevation: 8,
                                      direction: DropdownDirection.left,
                                      scrollPadding: null,
                                      maxHeight: Get.height * 0.40,
                                      width: Get.width * 0.95,
                                      offset: const Offset(0, 0),
                                    ),
                                    iconStyleData: const IconStyleData(
                                      icon: Icon(Icons.arrow_drop_down),
                                      iconSize: 40,
                                      iconDisabledColor: Colors.red,
                                    ),
                                    buttonStyleData: ButtonStyleData(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        border: Border.all(
                                          color: Colors.red,
                                        ),
                                        color: Colors.white,
                                        // boxShadow: [Helpers.customBoxShadow()]
                                      ),
                                      elevation: 20,
                                      padding: const EdgeInsets.only(left: 8, right: 8),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 3,
                        ),
                        Expanded(
                          child: customTextField(
                            hintText: "${controller.marketSettingViewModel.secondFinePercentage ?? "0"}%",
                            label1Text: "Fine Percentage(%)",
                            label2Text: "",
                            textController: controller.secondFinePercentageController,
                            textInputType: TextInputType.number,
                            textInputAction: TextInputAction.done,
                            onchange: (v) {
                              print(v);
                            },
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
                              RichText(
                                text: const TextSpan(
                                  text: "Third Fine month",
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontFamily: 'HindSiliguri',
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: "",
                                      style: TextStyle(
                                          fontFamily: 'HindSiliguri',
                                          fontSize: 16,
                                          fontWeight: FontWeight.w300,
                                          color: Colors.red),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Container(
                                height: 45,
                                alignment: Alignment.centerLeft,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton2<int>(
                                    isExpanded: true,
                                    hint: Text(
                                      '${controller.marketSettingViewModel.thirdFineMonth ?? "0"} Years',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Theme.of(context).hintColor,
                                      ),
                                    ),
                                    items: controller.numerList
                                        .map((int item) => DropdownItem<int>(
                                              value: item,
                                              child: Text(
                                                "${item}th Month ",
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ))
                                        .toList(),
                                    valueListenable: ValueNotifier<int?>(
                                        controller.thirdFineMonth.value == 0 ? null : controller.thirdFineMonth.value),
                                    onChanged: (int? value) {
                                      controller.thirdFineMonth.value = value!;
                                    },
                                    dropdownStyleData: DropdownStyleData(
                                      padding: const EdgeInsets.only(left: 14, right: 14),
                                      decoration: const BoxDecoration(
                                        borderRadius: BorderRadius.all(Radius.circular(14)),
                                        color: Colors.white,
                                      ),
                                      elevation: 8,
                                      direction: DropdownDirection.left,
                                      scrollPadding: null,
                                      maxHeight: Get.height * 0.40,
                                      width: Get.width * 0.95,
                                      offset: const Offset(0, 0),
                                    ),
                                    iconStyleData: const IconStyleData(
                                      icon: Icon(Icons.arrow_drop_down),
                                      iconSize: 40,
                                      iconDisabledColor: Colors.red,
                                    ),
                                    buttonStyleData: ButtonStyleData(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        border: Border.all(
                                          color: Colors.red,
                                        ),
                                        color: Colors.white,
                                        // boxShadow: [Helpers.customBoxShadow()]
                                      ),
                                      elevation: 20,
                                      padding: const EdgeInsets.only(left: 8, right: 8),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 3,
                        ),
                        Expanded(
                          child: customTextField(
                            hintText: "${controller.marketSettingViewModel.thirdFinePercentage ?? "0"}%",
                            label1Text: "Fine Percentage(%)",
                            label2Text: "",
                            textController: controller.thirdFinePercentageController,
                            textInputType: TextInputType.number,
                            textInputAction: TextInputAction.done,
                            onchange: (v) {
                              print(v);
                            },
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
                              RichText(
                                text: const TextSpan(
                                  text: "Last day of rent payment ",
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontFamily: 'HindSiliguri',
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: "*",
                                      style: TextStyle(
                                          fontFamily: 'HindSiliguri',
                                          fontSize: 16,
                                          fontWeight: FontWeight.w300,
                                          color: Colors.red),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Container(
                                height: 45,
                                alignment: Alignment.centerLeft,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton2<String>(
                                    isExpanded: true,
                                    hint: Text(
                                      '${controller.marketSettingViewModel.lastDayOfPayment ?? "Select one"}',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Theme.of(context).hintColor,
                                      ),
                                    ),
                                    items: controller.dayList
                                        .map((String item) => DropdownItem<String>(
                                              value: item,
                                              child: Text(
                                                "$item ",
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ))
                                        .toList(),
                                    valueListenable: ValueNotifier<String?>(controller.lastDayOfPayment.value),
                                    onChanged: (String? value) {
                                      controller.lastDayOfPayment.value = value.toString();
                                      print(controller.lastDayOfPayment.value);
                                    },
                                    dropdownStyleData: DropdownStyleData(
                                      padding: const EdgeInsets.only(left: 14, right: 14),
                                      decoration: const BoxDecoration(
                                        borderRadius: BorderRadius.all(Radius.circular(14)),
                                        color: Colors.white,
                                      ),
                                      elevation: 8,
                                      direction: DropdownDirection.left,
                                      scrollPadding: null,
                                      maxHeight: Get.height * 0.40,
                                      width: Get.width * 0.95,
                                      offset: const Offset(0, 0),
                                    ),
                                    iconStyleData: const IconStyleData(
                                      icon: Icon(Icons.arrow_drop_down),
                                      iconSize: 40,
                                      iconDisabledColor: Colors.red,
                                    ),
                                    buttonStyleData: ButtonStyleData(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        border: Border.all(
                                          color: Colors.red,
                                        ),
                                        color: Colors.white,
                                        // boxShadow: [Helpers.customBoxShadow()]
                                      ),
                                      elevation: 20,
                                      padding: const EdgeInsets.only(left: 8, right: 8),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 3,
                        ),
                        Expanded(
                          child: customTextField(
                            hintText: "${controller.marketSettingViewModel.transferAmount ?? ""}",
                            label1Text: "Transfer Amount ",
                            label2Text: "*",
                            textController: controller.transferAmountController,
                            textInputType: TextInputType.number,
                            textInputAction: TextInputAction.done,
                            onchange: (v) {
                              print(v);
                            },
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Text('Is Active',
                            style: TextStyle(fontFamily: 'muli', fontSize: 18, fontWeight: FontWeight.bold)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Row(
                              children: [
                                Radio(
                                  value: "Yes",
                                  groupValue: controller.isActive.value,
                                  onChanged: (value) {
                                    controller.isActive.value = value.toString();
                                  },
                                ),
                                Text('Yes')
                              ],
                            ),
                            Row(
                              children: [
                                Radio(
                                  value: "No",
                                  groupValue: controller.isActive.value,
                                  onChanged: (value) {
                                    controller.isActive.value = value.toString();
                                  },
                                ),
                                Text('No')
                              ],
                            )
                          ],
                        ),
                      ],
                    ),
                    SizedBox(
                      height: Get.height * 0.02777,
                    ),
                    Helpers.customButton(
                      title: 'Submit',
                      onPressed: () {
                        controller.updateMarketSettings();
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                  ],
                ),
        ));
  }
}
