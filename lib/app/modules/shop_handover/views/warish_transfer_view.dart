import 'dart:io';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:market_app/app/data/models/market_model.dart';
import 'package:market_app/app/data/models/shop_model.dart';
import 'package:market_app/app/modules/shop_handover/controllers/shop_handover_controller.dart';
import '../../../data/helpers.dart';
import '../../../data/models/handover_info_model.dart';

class WarishTransferFrom extends StatelessWidget {
  const WarishTransferFrom({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ShopHandoverController());
    controller.getAllUser();
    controller.getAllMarketData();
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text('Warish Transfer From'),
        centerTitle: true,
        leading: IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(
              Icons.arrow_back_ios,
              color: Colors.black,
            )),
      ),
      //backgroundColor:const Color(0xfff637ec),
      body: Obx(
        () => ListView(
          physics: const ClampingScrollPhysics(),
          padding: const EdgeInsets.all(20),
          shrinkWrap: true,
          children: [
            const SizedBox(
              height: 15.0,
            ),
            const Text("Select Market :",
                style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
            Container(
              height: 45,
              padding: EdgeInsets.only(left: 6),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.pink)),
              child: DropdownSearch<MarketModel>(
                enabled: controller.allMarketList.isEmpty ? false : true,
                items: (filter, loadProps) => controller.allMarketList,
                decoratorProps: const DropDownDecoratorProps(
                  decoration:
                      InputDecoration(hintText: "Select Market", filled: false, enabledBorder: InputBorder.none),
                ),
                itemAsString: (MarketModel? item) => item!.marketName!.toString(),
                onSelected: (MarketModel? value) async {
                  print(value?.marketName.toString());
                  controller.marketId.value = value!.id.toString();
                  await controller.getAllShopData(value.id!);
                },
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const Text("Select Shop:",
                style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
            Container(
              height: 45,
              padding: EdgeInsets.only(left: 6),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.pink)),
              child: DropdownSearch<ShopModel>(
                popupProps: PopupProps.menu(
                  showSearchBox: true,
                  searchFieldProps: TextFieldProps(
                    decoration: InputDecoration(
                      hintText: "Search...", // Placeholder text
                      prefixIcon: Icon(Icons.search),
                      contentPadding: const EdgeInsets.symmetric(vertical: 10.0), // Search icon
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        // Adjust the border radius
                      ),
                    ),
                    style: TextStyle(fontSize: 16, color: Colors.black), // Text style
                  ),
                ),
                enabled: controller.allShopList.isEmpty ? false : true,
                items: (filter, loadProps) => controller.allShopList,
                decoratorProps: const DropDownDecoratorProps(
                  decoration: InputDecoration(hintText: "Select Shop", enabledBorder: InputBorder.none),
                ),
                itemAsString: (ShopModel? item) => item!.shopName!.toString(),
                onSelected: (ShopModel? value) {
                  print(value?.shopName.toString());
                  controller.shopId.value = value!.id.toString();
                },
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const Text("Select User :",
                style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
            Container(
              height: 45,
              alignment: Alignment.center,
              padding: const EdgeInsets.only(left: 6),
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.pink)),
              child: DropdownSearch<User>(
                popupProps: PopupProps.menu(
                  showSearchBox: true,
                  searchFieldProps: TextFieldProps(
                    decoration: InputDecoration(
                      hintText: "Search...", // Placeholder text
                      prefixIcon: const Icon(Icons.search),
                      contentPadding: const EdgeInsets.symmetric(vertical: 10.0), // Search icon
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        // Adjust the border radius
                      ),
                    ),
                    style: TextStyle(fontSize: 16, color: Colors.black), // Text style
                  ),
                ),
                enabled: controller.allUserList.isEmpty ? false : true,
                items: (filter, loadProps) => controller.allUserList,
                decoratorProps: const DropDownDecoratorProps(
                  decoration: InputDecoration(hintText: "Select Shop", enabledBorder: InputBorder.none),
                ),
                itemAsString: (User? item) => item!.name!.toString(),
                onSelected: (User? value) {
                  print(value?.name.toString());
                  controller.userId.value = value!.id.toString();
                },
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
                      const Text("Relation:",
                          style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                      Container(
                          height: 40,
                          alignment: Alignment.centerLeft,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton2<String>(
                              isExpanded: true,
                              hint: Text(
                                'Select one',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Theme.of(context).hintColor,
                                ),
                              ),
                              // UPDATE HERE: Change DropdownMenuItem to DropdownItem
                              items: controller.listitems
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
                              // REPLACED `value` WITH `valueListenable`
                              valueListenable: ValueNotifier<String?>(
                                controller.relation.value.isEmpty ? null : controller.relation.value,
                              ),
                              onChanged: (String? value) {
                                if (value != null) {
                                  controller.relation.value = value;
                                  print(controller.relation.value);
                                }
                              },
                              buttonStyleData: ButtonStyleData(
                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  border: Border.all(
                                    color: Colors.red,
                                  ),
                                  color: Colors.white,
                                ),
                                elevation: 20,
                              ),
                              iconStyleData: const IconStyleData(
                                icon: Icon(Icons.arrow_drop_down),
                                iconSize: 40,
                                iconDisabledColor: Colors.red,
                              ),
                              dropdownStyleData: DropdownStyleData(
                                maxHeight: Get.height * 0.40,
                                width: Get.width * 0.95,
                                padding: const EdgeInsets.symmetric(horizontal: 14),
                                decoration: const BoxDecoration(
                                  borderRadius: BorderRadius.all(Radius.circular(14)),
                                  color: Colors.white,
                                ),
                                elevation: 8,
                                offset: const Offset(0, 0),
                              ),
                            ),
                          )),
                    ],
                  ),
                ),
                const SizedBox(
                  width: 3,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Brother:",
                          style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                      Container(
                        height: 40,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(color: Colors.pink)),
                        child: TextField(
                          controller: controller.brotherController,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                            border: const OutlineInputBorder(borderSide: BorderSide.none),
                            hintText: 'Enter brother',
                            hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Sister :",
                          style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                      Container(
                        height: 40,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(color: Colors.pink)),
                        child: TextField(
                          controller: controller.sisterController,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                            border: const OutlineInputBorder(borderSide: BorderSide.none),
                            hintText: 'Enter Sister',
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
                      const Text('Transfer Date :',
                          style: TextStyle(fontFamily: 'muli', fontSize: 14, fontWeight: FontWeight.bold)),
                      Container(
                          height: 40,
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.only(left: 10, right: 10),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(color: Colors.pink)),
                          child: InkWell(
                            onTap: () async {
                              controller.transfer_date.value = await Helpers.selectDate(context);
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("${controller.transfer_date.value}",
                                    style:
                                        const TextStyle(fontFamily: 'HindSiliguri', color: Colors.black, fontSize: 16)),
                                Icon(Icons.keyboard_arrow_down_rounded, color: Colors.grey.shade400),
                              ],
                            ),
                          )),
                    ],
                  ),
                ),
                const SizedBox(
                  width: 3,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Date of death:',
                          style: TextStyle(fontFamily: 'muli', fontSize: 14, fontWeight: FontWeight.bold)),
                      Container(
                          height: 40,
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.only(left: 10, right: 10),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(color: Colors.pink)),
                          child: InkWell(
                            onTap: () async {
                              controller.date_of_death.value = await Helpers.selectDate(context);
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("${controller.date_of_death.value}",
                                    style:
                                        const TextStyle(fontFamily: 'HindSiliguri', color: Colors.black, fontSize: 16)),
                                Icon(Icons.keyboard_arrow_down_rounded, color: Colors.grey.shade400),
                              ],
                            ),
                          )),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 16,
            ),
            const Text("Description :",
                style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
            Container(
              height: 80,
              alignment: Alignment.topLeft,
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.pink)),
              child: TextField(
                controller: controller.descriptionController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.none,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: "Enter description",
                  hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            const Text('Warish Sanad *',
                style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(
              height: 5,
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
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  controller.warishSanadImageSelect.value && controller.warishSanad != null
                      ? ClipRRect(
                          borderRadius: const BorderRadius.all(Radius.circular(10)),
                          child: Image.file(
                            File(controller.warishSanad!.path),
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                          ),
                        )
                      : const Image(
                          image: AssetImage("assets/images/gallery_icon.png"),
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                        ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TextButton(
                        onPressed: () async {
                          controller.warishSanadImageSelect.value = false;
                          controller.warishSanad = await Helpers.selectImage(ImageSource.gallery);
                          print(controller..warishSanad?.path.toString());
                          controller.warishSanadImageSelect.value = true;
                        },
                        style: TextButton.styleFrom(
                            shape: const RoundedRectangleBorder(
                                side: BorderSide(color: Colors.pinkAccent),
                                borderRadius:
                                    BorderRadius.only(bottomLeft: Radius.circular(10), topRight: Radius.circular(10)))),
                        child: const Text('Gallery',
                            style: TextStyle(fontFamily: 'muli', fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                      TextButton(
                        onPressed: () async {
                          controller.warishSanadImageSelect.value = false;
                          controller.warishSanad = await Helpers.selectImage(ImageSource.camera);
                          print(controller..warishSanad?.path.toString());
                          controller.warishSanadImageSelect.value = true;
                        },
                        style: TextButton.styleFrom(
                            shape: const RoundedRectangleBorder(
                                side: BorderSide(color: Colors.pinkAccent),
                                borderRadius:
                                    BorderRadius.only(bottomLeft: Radius.circular(10), topRight: Radius.circular(10)))),
                        child: const Text('Camera',
                            style: TextStyle(fontFamily: 'muli', fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const Text('No objection certificate *',
                style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(
              height: 5,
            ),
            Container(
              padding: EdgeInsets.all(10),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xffD4D5D6).withOpacity(0.7),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                    blurRadius: 20,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  controller.noObjectionCertificateImageSelect.value && controller.noObjectionCertificate != null
                      ? ClipRRect(
                          borderRadius: const BorderRadius.all(Radius.circular(15)),
                          child: Image.file(
                            File(controller.noObjectionCertificate!.path),
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                          ),
                        )
                      : const Image(
                          image: AssetImage("assets/images/gallery_icon.png"),
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                        ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TextButton(
                        onPressed: () async {
                          controller.noObjectionCertificateImageSelect.value = false;
                          controller.noObjectionCertificate = await Helpers.selectImage(ImageSource.gallery);
                          print(controller.noObjectionCertificate?.path.toString());
                          controller.noObjectionCertificateImageSelect.value = true;
                        },
                        style: TextButton.styleFrom(
                            shape: const RoundedRectangleBorder(
                                side: BorderSide(color: Colors.pinkAccent),
                                borderRadius:
                                    BorderRadius.only(bottomLeft: Radius.circular(10), topRight: Radius.circular(10)))),
                        child: const Text('Gallery',
                            style: TextStyle(fontFamily: 'muli', fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                      TextButton(
                        onPressed: () async {
                          controller.noObjectionCertificateImageSelect.value = false;
                          controller.noObjectionCertificate = await Helpers.selectImage(ImageSource.camera);
                          print(controller.noObjectionCertificate?.path.toString());
                          controller.noObjectionCertificateImageSelect.value = true;
                        },
                        style: TextButton.styleFrom(
                            shape: const RoundedRectangleBorder(
                                side: BorderSide(color: Colors.pinkAccent),
                                borderRadius:
                                    BorderRadius.only(bottomLeft: Radius.circular(10), topRight: Radius.circular(10)))),
                        child: const Text('Camera',
                            style: TextStyle(fontFamily: 'muli', fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Helpers.customButton(
              title: 'Submit',
              onPressed: () {
                controller.approveShopTransfer();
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
