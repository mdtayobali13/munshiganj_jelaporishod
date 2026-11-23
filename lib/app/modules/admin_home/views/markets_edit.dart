import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:market_app/app/data/models/market_model.dart';
import 'package:market_app/app/modules/admin_home/controllers/admin_home_controller.dart';
import '../../../data/helpers.dart';

class MarketsEdit extends StatelessWidget {
  const MarketsEdit({Key? key, required this.marketModel}) : super(key: key);
 final MarketModel marketModel;

  @override
  Widget build(BuildContext context) {
    final AdminHomeController controller = Get.put(AdminHomeController());
    print(marketModel.marketName.toString());
    controller.incrementYears.value = "${marketModel.rentIncrementYear ?? ""}";
    controller.isActive.value = marketModel.isActive == 1 ? "Yes" : "No";
    controller.isParking.value = "${marketModel.isParking}";
    controller.isAllotment.value = "${marketModel.isAllotment}";
    controller.founderYear.value = marketModel.founderYear ?? "";
    controller.marketType.value = marketModel.marketType ?? "Tin Shade";
    controller.isUnderGround.value = marketModel.isUnderGround ?? "";
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text('Edit Markets', style: TextStyle(fontSize:20, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
        centerTitle: true,
        leading: IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(
              Icons.arrow_back_ios,
              color: Colors.black,
            )),
      ),
      body: Obx(
        () =>
            // userController.isLoading.value
            //     ? const LinearProgressIndicator()
            //     :
            ListView(
          physics: const ClampingScrollPhysics(),
          padding: const EdgeInsets.all(20),
          shrinkWrap: true,
          children: [
            const SizedBox(
              height: 15.0,
            ),
            const Text("Market Name :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
            Container(
              height: 50,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.pink)
                  //
                  // boxShadow: [
                  //   BoxShadow(
                  //     color: const Color(0xffD4D5D6).withOpacity(0.7),
                  //     spreadRadius: 0,
                  //     blurStyle: BlurStyle.outer,
                  //     blurRadius: 20,
                  //     offset: Offset(0, 0),
                  //   ),
                  // ],
                  ),
              child: TextField(
                controller: controller.marketsNameController,
                textInputAction: TextInputAction.next,
                style: const TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: "${marketModel.marketName ?? ""}",
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
//hintStyle: const TextStyle(color: Colors.orangeAccent),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const Text("Market Address :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
            Container(
              height: 50,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.pink)),
              child: TextField(
                controller: controller.marketsAddressController,
                textInputAction: TextInputAction.none,
                style: const TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: "${marketModel.marketAddress ?? ""}",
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
                      const Text("Total Floor :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                      Container(
                        height: 45,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.pinkAccent)),
                        child: TextField(
                          controller: controller.totalFloorController,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                            border: const OutlineInputBorder(borderSide: BorderSide.none),
                            hintText: "${marketModel.howMuchFloor ?? ""}",
                            hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Total Shop :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                      Container(
                        height: 45,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.pinkAccent)),
                        child: TextField(
                          controller: controller.totalShopController,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                            border: const OutlineInputBorder(borderSide: BorderSide.none),
                            hintText: "${marketModel.howMuchShop ?? ""}",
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
                      const Text("Mouza :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                      Container(
                        height: 45,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.pinkAccent)),
                        child: TextField(
                          controller: controller.muzaController,
                          keyboardType: TextInputType.text,
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                            border: const OutlineInputBorder(borderSide: BorderSide.none),
                            hintText: marketModel.mouza.toString()=="null" ? "Enter mouza":marketModel.mouza,
                            hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Dag Number:", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                      Container(
                        height: 45,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.pinkAccent)),
                        child: TextField(
                          controller: controller.dagNumberController,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                            border: const OutlineInputBorder(borderSide: BorderSide.none),
                            hintText: marketModel.dagNumber.toString()=="null" ? "Enter dag number":marketModel.dagNumber,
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
                      const Text("Khatian:", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                      Container(
                        height: 45,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.pinkAccent)),
                        child: TextField(
                          controller: controller.khutianController,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                            border: const OutlineInputBorder(borderSide: BorderSide.none),
                            hintText: marketModel.khatian=="null"?"Enter khatian":marketModel.khatian,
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
                      const Text("Full Volume(ft2):", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                      Container(
                        height: 45,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.pink)),
                        child: TextField(
                          controller: controller.fullVolumeController,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                            border: const OutlineInputBorder(borderSide: BorderSide.none),
                            hintText: marketModel.fullVolume ?? "",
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
            const Text("Rent Increment Year(Optional) :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),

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
                    'Select rent increment years',
                    style: TextStyle(
                      fontSize: 14,
                      color: Theme.of(context).hintColor,
                    ),
                  ),
                  items: controller.listitems
                      .map((String item) => DropdownItem<String>(
                            value: item,
                            child: Text(
                              "$item Years",
                              style: const TextStyle(
                                fontSize: 14,
                              ),
                            ),
                          ))
                      .toList(),
                  valueListenable: ValueNotifier<String?>(
                    controller.incrementYears.value == "" ? null : controller.incrementYears.value,
                  ),

                  onChanged: (String? value) {
                    controller.incrementYears.value = value.toString();
                    print(controller.incrementYears.value);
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
            const SizedBox(
              height: 10,
            ),
            const Text("Rent Increment Percentage(Optional) :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
            Container(
              height: 45,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.pink)),
              child: TextField(
                controller: controller.rentIncrementYearPerController,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: "${marketModel.rentIncrementPercentage ?? ""}",
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            //await ;
            const Text('Founder Year :', style: TextStyle(fontFamily: 'muli', fontSize: 18, fontWeight: FontWeight.bold)),
            Container(
                height: 45,
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.only(left: 10, right: 10),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.pink)),
                child: InkWell(
                  onTap: () => controller.selectYear(context),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Founder Year : ${controller.founderYear.value}", style: const TextStyle(fontFamily: 'HindSiliguri', color: Colors.black, fontSize: 16)),
                      Icon(Icons.keyboard_arrow_down_rounded, color: Colors.grey.shade400),
                    ],
                  ),
                )),
            const SizedBox(
              height: 16,
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text('Select Market Type', style: TextStyle(fontFamily: 'muli', fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(
                  height: 5,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    InkWell(
                      onTap: () {
                        controller.marketType.value = "Tin Shade";
                      },
                      child: Container(
                        // width: 118,
                        width: Get.width * 0.333,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          border: Border.all(color: controller.marketType.value == "Tin Shade" ? Colors.red : Colors.black26.withOpacity(0.05)),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Row(
                          children: [
                            controller.marketType.value == "Tin Shade"
                                ? const Icon(Icons.radio_button_checked, color: Color(0xFFEC2029))
                                : const Icon(Icons.radio_button_off_rounded, color: Colors.black),
                            const Text("Tin Shade", style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 16, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        controller.marketType.value = "Building";
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        // width: 118.w,
                        width: Get.width * 0.333,
                        decoration: BoxDecoration(
                          border: Border.all(color: controller.marketType.value == "Building" ? Colors.red : Colors.black26.withOpacity(0.05)),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Row(
                          children: [
                            controller.marketType.value == "Building"
                                ? Icon(Icons.radio_button_checked, color: Color(0xFFEC2029))
                                : const Icon(Icons.radio_button_off_rounded, color: Colors.black),
                            const Text(
                              "Building",
                              style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(
              height: 16,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text('Is Underground', style: TextStyle(fontFamily: 'muli', fontSize: 18, fontWeight: FontWeight.bold)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Row(
                          children: [
                            Radio(
                              value: "Yes",
                              groupValue: controller.isUnderGround.value,
                              onChanged: (value) {
                                controller.isUnderGround.value = value.toString();
                              },
                            ),
                            Text('Yes')
                          ],
                        ),
                        Row(
                          children: [
                            Radio(
                              value: "No",
                              groupValue: controller.isUnderGround.value,
                              onChanged: (value) {
                                controller.isUnderGround.value = value.toString();
                              },
                            ),
                            Text('No')
                          ],
                        )
                      ],
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text('Is Allotment', style: TextStyle(fontFamily: 'muli', fontSize: 18, fontWeight: FontWeight.bold)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Row(
                          children: [
                            Radio(
                              value: "Yes",
                              groupValue: controller.isAllotment.value,
                              onChanged: (value) {
                                controller.isAllotment.value = value.toString();
                              },
                            ),
                            Text('Yes')
                          ],
                        ),
                        Row(
                          children: [
                            Radio(
                              value: "No",
                              groupValue: controller.isAllotment.value,
                              onChanged: (value) {
                                controller.isAllotment.value = value.toString();
                              },
                            ),
                            Text('No')
                          ],
                        )
                      ],
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text('Is Parking', style: TextStyle(fontFamily: 'muli', fontSize: 18, fontWeight: FontWeight.bold)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Row(
                          children: [
                            Radio(
                              value: "Yes",
                              groupValue: controller.isParking.value,
                              onChanged: (value) {
                                controller.isParking.value = value.toString();
                              },
                            ),
                            Text('Yes')
                          ],
                        ),
                        Row(
                          children: [
                            Radio(
                              value: "No",
                              groupValue: controller.isParking.value,
                              onChanged: (value) {
                                controller.isParking.value = value.toString();
                              },
                            ),
                            Text('No')
                          ],
                        )
                      ],
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text('Is Active', style: TextStyle(fontFamily: 'muli', fontSize: 18, fontWeight: FontWeight.bold)),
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
              ],
            ),

            const SizedBox(
              height: 10,
            ),
            const Text("Remark :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
            Container(
              height: 110,
              alignment: Alignment.topLeft,
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.pink)),
              child: TextField(
                controller: controller.marketsRemarkController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.none,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: marketModel.marketName ?? "update remark",
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const Text("Market Description :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
            Container(
              height: 120,
              alignment: Alignment.topLeft,
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.pink)),
              child: TextField(
                controller: controller.marketsDescriptionController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.none,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: marketModel.marketDescription ?? "update market description",
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                ),
              ),
            ),
            SizedBox(
              height: Get.height * 0.02777,
            ),
            Helpers.customButton(
              title: 'Update Markets',
              onPressed: () {
                controller.updateMarket(marketModel);
              },
            ),
            const SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    );
  }
}
