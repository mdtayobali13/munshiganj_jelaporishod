import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:market_app/app/data/helpers.dart';
import 'package:market_app/app/modules/Shop/controllers/shop_controller.dart';

class NewShopView extends StatelessWidget {
  const NewShopView({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ShopController controller = Get.put(ShopController());
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text('Add New Shop'),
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

        ListView(
          physics: const ClampingScrollPhysics(),
          padding: const EdgeInsets.all(20),
          shrinkWrap: true,
          children: [
            const SizedBox(
              height: 15.0,
            ),
            const Text("Shop Name :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
            Container(
              height: 50,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(color: Colors.pink)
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
                controller: controller.shopNameController,
                textInputAction: TextInputAction.next,
                style: const TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: "Enter your shop name",
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
//hintStyle: const TextStyle(color: Colors.orangeAccent),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const Text("Shop Number :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
            Container(
              height: 50,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(color: Colors.pink)
              ),
              child: TextField(
                controller: controller.shopNumberController,
                style: const TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: "Enter your shop address",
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
                      const Text("Shop Floor :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                      Container(
                        height: 45,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.pinkAccent)
                        ),
                        child: TextField(
                          controller: controller.shopFloorController,
                          keyboardType: TextInputType.text,
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                            border: const OutlineInputBorder(borderSide: BorderSide.none),
                            hintText: 'Shop floor',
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
                      const Text("Total Volume :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                      Container(
                        height: 45,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.pinkAccent)),
                        child: TextField(
                          controller: controller.totalVolumeController,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                            border: const OutlineInputBorder(borderSide: BorderSide.none),
                            hintText: 'Total volume',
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
                      const Text("Shop width :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                      Container(
                        height: 45,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.pinkAccent)),
                        child: TextField(
                          controller: controller.shopWidthController,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                            border: const OutlineInputBorder(borderSide: BorderSide.none),
                            hintText: 'Enter shop width',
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
                      const Text("Shop length:", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                      Container(
                        height: 45,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.pinkAccent)),
                        child: TextField(
                          controller: controller.shopLengthController,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                            border: const OutlineInputBorder(borderSide: BorderSide.none),
                            hintText: 'Enter shop length',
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
                      const Text("Rent Amount:", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                      Container(
                        height: 45,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.pinkAccent)),
                        child: TextField(
                          controller: controller.rentAmountController,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                            border: const OutlineInputBorder(borderSide: BorderSide.none),
                            hintText: 'Enter rent amount',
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
                      const Text("Shop Advance:", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                      Container(
                        height: 45,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.pink)),
                        child: TextField(
                          controller: controller.shopAdvanceController,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                            border: const OutlineInputBorder(borderSide: BorderSide.none),
                            hintText: 'Enter shop advance',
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
                      const Text("Shop Tax:", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                      Container(
                        height: 45,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.pinkAccent)),
                        child: TextField(
                          controller: controller.shopTaxController,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                            border: const OutlineInputBorder(borderSide: BorderSide.none),
                            hintText: 'Enter shop tax',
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
                      const Text("Shop Vat:", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                      Container(
                        height: 45,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.pink)),
                        child: TextField(
                          controller: controller.shopVatController,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                            border: const OutlineInputBorder(borderSide: BorderSide.none),
                            hintText: 'Enter shop vat',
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
            //await ;
            const Text('Allotment Start :', style: TextStyle(fontFamily: 'muli', fontSize: 18, fontWeight: FontWeight.bold)),
            Container(
                height: 45,
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.only(left: 10,right: 10),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(color: Colors.pink)
                ),
                child: InkWell(
                  onTap: () async{

                    controller.allowtmentStart.value = await Helpers.selectDate(context);
                  },
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Allotment Start : ${controller.allowtmentStart.value}",
                          style: const TextStyle(fontFamily: 'HindSiliguri',
                              color: Colors.black, fontSize: 16)),
                      Icon(Icons.keyboard_arrow_down_rounded, color: Colors.grey.shade400),
                    ],
                  ),
                )
            ),
            const SizedBox(
              height: 10,
            ),
            //await ;
            const Text('Allotment End :', style: TextStyle(fontFamily: 'muli', fontSize: 18, fontWeight: FontWeight.bold)),
            Container(
                height: 45,
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.only(left: 10,right: 10),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(color: Colors.pink)
                ),
                child: InkWell(
                  onTap: () async{
                    controller.allowtmentEnd.value = await Helpers.selectDate(context);
                  },
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Allotment End : ${controller.allowtmentEnd.value}",
                          style: const TextStyle(fontFamily: 'HindSiliguri',
                              color: Colors.black, fontSize: 16)),
                      Icon(Icons.keyboard_arrow_down_rounded, color: Colors.grey.shade400),
                    ],
                  ),
                )
            ),
            const SizedBox(
              height: 16,
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text('Rent Type', style: TextStyle(fontFamily: 'muli', fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(
                  height: 5,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    InkWell(
                      onTap: () {
                        controller.rentType.value = "Monthly";
                      },
                      child: Container(
                        // width: 118,
                        width: Get.width * 0.333,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          border: Border.all(color: controller.rentType.value == "Monthly" ? Colors.red : Colors.black26.withOpacity(0.05)),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Row(
                          children: [
                            controller.rentType.value == "Monthly"
                                ? const Icon(Icons.radio_button_checked, color: Color(0xFFEC2029))
                                : const Icon(Icons.radio_button_off_rounded, color: Colors.black),
                            const Text("Monthly", style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 16, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        controller.rentType.value = "Yearly";
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        // width: 118.w,
                        width: Get.width * 0.333,
                        decoration: BoxDecoration(
                          border: Border.all(color: controller.rentType.value == "Yearly" ? Colors.red : Colors.black26.withOpacity(0.05)),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Row(
                          children: [
                            controller.rentType.value == "Yearly"
                                ? const Icon(Icons.radio_button_checked, color: Color(0xFFEC2029))
                                : const Icon(Icons.radio_button_off_rounded, color: Colors.black),
                            const Text(
                              "Yearly",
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
            const Text("Remark :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
            Container(
              height: 110,
              alignment: Alignment.topLeft,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(color: Colors.pink)
              ),
              child: TextField(
                controller: controller.shopRemarkController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.none,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: "Enter remark",
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const Text("Shop Description :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
            Container(
              height: 120,
              alignment: Alignment.topLeft,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(color: Colors.pink)
              ),
              child: TextField(
                controller: controller.shopDescriptionController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.none,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: "Enter market description",
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                ),
              ),
            ),
            SizedBox(
              height: Get.height * 0.02777,
            ),
            Helpers.customButton(
              title: 'Add Shop',
              onPressed: () {controller.storeNewShop();},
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
