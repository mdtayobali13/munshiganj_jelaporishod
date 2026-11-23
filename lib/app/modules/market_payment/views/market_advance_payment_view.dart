import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:market_app/app/data/models/advance_payment_data.dart';
import '../../../data/helpers.dart';
import '../../../data/models/shop_model.dart';
import '../controllers/market_payment_controller.dart';

class MarketAdvancePaymentView extends StatelessWidget {
  const MarketAdvancePaymentView({super.key});
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MarketPaymentController());
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              controller.totalAmount(0.0);
              controller.changeTax(0.0);
              controller.changeVat(0.0);
              Get.back();
            },
            icon: const Icon(Icons.arrow_back_ios)),
        title: const Text(
          'Advance Payment',
          style: TextStyle(fontFamily: 'muli', fontSize: 18, color: Colors.white, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: Obx(
        () => controller.isLoad.value
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : Stack(
                children: [
                  SingleChildScrollView(
                    physics: const ClampingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(left: 5, right: 5, top: 15, bottom: 0),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: const Color(0xffF5E4C6),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xffD4D5D6).withValues(alpha: 0.7),
                                spreadRadius: 0,
                                blurStyle: BlurStyle.outer,
                                blurRadius: 20,
                                offset: const Offset(0, 0),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: const Color(0xff333333),
                                height: 40,
                                alignment: Alignment.centerLeft,
                                padding: const EdgeInsets.only(left: 10),
                                width: Get.width,
                                child: const Text(
                                  'Payment Information',
                                  style: TextStyle(
                                      fontFamily: 'muli',
                                      fontSize: 16,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 8, right: 8),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Bank Name: ${controller.advancePaymentData.setting?.bankName ?? ""}',
                                          style: TextStyle(
                                              fontFamily: 'HindSiliguri', fontSize: 12, fontWeight: FontWeight.w300),
                                        ),
                                        Text(
                                          'Account No:${controller.advancePaymentData.setting?.bankDraftNo ?? ""}',
                                          style: const TextStyle(
                                              fontFamily: 'HindSiliguri', fontSize: 12, fontWeight: FontWeight.w300),
                                        ),
                                      ],
                                    ),
                                    Container(
                                      margin: const EdgeInsets.only(top: 8, bottom: 8),
                                      height: 60,
                                      width: 2,
                                      color: Colors.black54,
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'bKash No: ${controller.advancePaymentData.setting?.bkashNo ?? ""}',
                                          style: const TextStyle(
                                              fontFamily: 'HindSiliguri', fontSize: 12, fontWeight: FontWeight.w300),
                                        ),
                                        Text(
                                          'Nagad No: ${controller.advancePaymentData.setting?.nagadNo ?? ""}',
                                          style: const TextStyle(
                                              fontFamily: 'HindSiliguri', fontSize: 12, fontWeight: FontWeight.w300),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 8,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      height: Get.height * 0.02083,
                                    ),
                                    RichText(
                                      text: const TextSpan(
                                        text: "Market User ",
                                        style: TextStyle(
                                            fontSize: 16,
                                            fontFamily: 'HindSiliguri',
                                            color: Color(0xFF404144),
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
                                      height: 5,
                                    ),
                                    DropdownSearch<UserM>(
                                      popupProps: PopupProps.menu(
                                        showSearchBox: true,
                                        searchFieldProps: TextFieldProps(
                                          autofocus: false,
                                          decoration: InputDecoration(
                                              hintText: "Search",
                                              filled: true,
                                              border: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(10),
                                                borderSide: const BorderSide(
                                                  color: Colors.black26,
                                                  width: 1,
                                                ),
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(10),
                                              )),
                                        ),
                                      ),
                                      enabled: controller.advancePaymentData.users.isNotEmpty ? true : false,
                                      items: (filter, loadProps) => controller.advancePaymentData.users != []
                                          ? controller.advancePaymentData.users
                                          : [],
                                      decoratorProps: const DropDownDecoratorProps(
                                        decoration: InputDecoration(
                                            hintText: "Select user",
                                            filled: true,
                                            isDense: true,
                                            constraints: BoxConstraints(minHeight: 40, maxHeight: 50),
                                            enabledBorder: OutlineInputBorder()),
                                      ),
                                      itemAsString: (UserM? item) => "${item!.name ?? ""}-${item.phone ?? ""}",
                                      onSelected: (UserM? value) {
                                        controller.userId.value = value!.id!;
                                        controller.getAllShopData(value.id!);
                                      },
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                width: 4,
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      height: Get.height * 0.02083,
                                    ),
                                    RichText(
                                      text: const TextSpan(
                                        text: "Shop List ",
                                        style: TextStyle(
                                            fontSize: 16,
                                            fontFamily: 'HindSiliguri',
                                            color: Color(0xFF404144),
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
                                      height: 5,
                                    ),
                                    DropdownSearch<ShopModel>(
                                      popupProps: PopupProps.menu(
                                        showSearchBox: true,
                                        searchFieldProps: TextFieldProps(
                                          autofocus: false,
                                          decoration: InputDecoration(
                                              hintText: "Search",
                                              filled: true,
                                              border: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(10),
                                                borderSide: const BorderSide(
                                                  color: Colors.black26,
                                                  width: 1,
                                                ),
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(10),
                                              )),
                                        ),
                                      ),
                                      enabled: true,
                                      items:(filter, loadProps) =>  controller.allShopList,
                                      decoratorProps: const DropDownDecoratorProps(
                                        decoration: InputDecoration(
                                            hintText: "Select one",
                                            filled: true,
                                            isDense: true,
                                            constraints: BoxConstraints(minHeight: 40, maxHeight: 50),
                                            enabledBorder: OutlineInputBorder()),
                                      ),
                                      itemAsString: (ShopModel? item) =>
                                          "${item!.shopNumber ?? ""} - ${item.marketName ?? ""}",
                                      onSelected: (ShopModel? value) {
                                        controller.selectShop.value = value!;
                                        controller.shopId.value = value.id!;
                                      },
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        const Padding(
                          padding: EdgeInsets.only(left: 8.0, bottom: 5),
                          child: Text(
                            "Select Year *",
                            style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'HindSiliguri',
                                color: Color(0xFF404144),
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        SizedBox(
                          height: 50,
                          child: ListView.builder(
                            shrinkWrap: true,
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            scrollDirection: Axis.horizontal,
                            itemCount: controller.advancePaymentData.years.length,
                            itemBuilder: (context, index) {
                              final data = controller.advancePaymentData.years[index];
                              return Obx(
                                () => Container(
                                  width: 150,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                      border: Border.all(color: Colors.black), borderRadius: BorderRadius.circular(5)),
                                  child: RadioGroup(
                                    groupValue: controller.years.value,
                                    onChanged: (value) {
                                      controller.years(data);
                                    },
                                    child: RadioListTile(
                                      value: data,
                                      title: Text(data.toString()),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(left: 8.0, bottom: 5, top: 10),
                          child: Text(
                            "Select Months *",
                            style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'HindSiliguri',
                                color: Color(0xFF404144),
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        Container(
                          height: 50,
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                          child: ListView.builder(
                            shrinkWrap: true,
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                            scrollDirection: Axis.horizontal,
                            itemCount: controller.advancePaymentData.months.length,
                            itemBuilder: (context, index) {
                              final List<String> keys = controller.advancePaymentData.months.keys.toList();
                              final String month = keys[index];
                              final String data = controller.advancePaymentData.months[month];

                              return Obx(
                                () => Container(
                                  width: 180,
                                  margin: const EdgeInsets.only(right: 5),
                                  padding: const EdgeInsets.symmetric(horizontal: 8),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.black),
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(0.0),
                                    child: CheckboxListTile(
                                      value: controller.multiSelectMonth[index],
                                      contentPadding: const EdgeInsets.all(0),
                                      onChanged: (value) {
                                        // controller.multiSelectMonth[index] = value ?? false;
                                        print(value);
                                        controller.multiSelectMonth.value = List<bool>.generate(
                                          controller.advancePaymentData.months.length,
                                          (index) => false,
                                        );
                                        controller.monts.clear();

                                        for (int i = 0; i <= index; i++) {
                                          controller.multiSelectMonth[i] = true;
                                          final String m = keys[i];
                                          int key = int.parse(m);
                                          controller.monts.add(key);
                                          if (!controller.monts.contains(key)) {
                                            controller.monts.add(key);
                                          }
                                        }
                                        controller.calculateAmount();
                                        print(controller.monts.toString());

                                        print(controller.totalAmount.toString());

                                        // if (!controller.monts.contains(key)) {
                                        //   controller.monts.add(key);
                                        //   print(controller.monts.toString());
                                        //   controller.calculateAmount();
                                        // } else {
                                        //   controller.monts.remove(key);
                                        //   controller.calculateAmount();
                                        // }
                                      },
                                      title: Text(data),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Container(
                          padding: const EdgeInsets.all(12),
                          margin: const EdgeInsets.symmetric(horizontal: 10),
                          alignment: Alignment.topLeft,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(color: Colors.pink)),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: TextSpan(
                                  text: 'Shop No : ',
                                  style: const TextStyle(
                                      fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF404144)),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: controller.selectShop.value.shopNumber ?? "",
                                      style: const TextStyle(
                                          fontFamily: 'Muli',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.black54),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              RichText(
                                text: TextSpan(
                                  text: 'Market Name : ',
                                  style: const TextStyle(
                                      fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF404144)),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: controller.selectShop.value.marketName ?? "",
                                      style: const TextStyle(
                                          fontFamily: 'Muli',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.black54),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              RichText(
                                text: TextSpan(
                                  text: 'Market Address : ',
                                  style: const TextStyle(
                                      fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF404144)),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: controller.selectShop.value.marketAddress ?? "",
                                      style: const TextStyle(
                                          fontFamily: 'Muli',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.black54),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              RichText(
                                text: TextSpan(
                                  text: 'Shop rent Amount : ',
                                  style: const TextStyle(
                                      fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF404144)),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: " ${controller.selectShop.value.rentAmount ?? 0}",
                                      style: const TextStyle(
                                          fontFamily: 'Muli',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.black54),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              RichText(
                                text: TextSpan(
                                  text: 'Shop Vat Charge : ',
                                  style: const TextStyle(
                                      fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF404144)),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: " ${controller.changeVat}",
                                      style: const TextStyle(
                                          fontFamily: 'Muli',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.black54),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              RichText(
                                text: TextSpan(
                                  text: 'Shop IT Charge : ',
                                  style: const TextStyle(
                                      fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF404144)),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: " ${controller.changeTax}",
                                      style: const TextStyle(
                                          fontFamily: 'Muli',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.black54),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              InkWell(
                                onTap: () {
                                  controller.paymentType.value = "BANK";
                                },
                                splashColor: Colors.pinkAccent,
                                child: Ink(
                                  padding: const EdgeInsets.only(left: 8, right: 8),
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(5),
                                      border: Border.all(
                                          color: controller.paymentType.value == "BANK"
                                              ? Colors.pinkAccent
                                              : Colors.white)),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        'assets/images/bank.jpg',
                                        height: 50,
                                        width: 50,
                                      ),
                                      const Text(
                                        'Bank',
                                        style: TextStyle(
                                            fontFamily: 'HindSiliguri', fontSize: 12, fontWeight: FontWeight.w300),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              /*InkWell(
                                onTap: () {
                                  controller.paymentType.value = "BKASH";
                                },
                                splashColor: Colors.pinkAccent,
                                child: Ink(
                                  padding: const EdgeInsets.only(left: 8, right: 8),
                                  //alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(5),
                                      border: Border.all(
                                          color: controller.paymentType.value == "BKASH"
                                              ? Colors.pinkAccent
                                              : Colors.white)),
                                  child: Image.asset(
                                    'assets/images/bkash.jpeg',
                                    height: 50,
                                    width: 50,
                                  ),
                                ),
                              ),*/
                              InkWell(
                                onTap: () {
                                  controller.paymentType.value = "NAGAD";
                                },
                                splashColor: Colors.pinkAccent,
                                child: Ink(
                                  padding: const EdgeInsets.only(left: 8, right: 8),
                                  // alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(5),
                                      border: Border.all(
                                          color: controller.paymentType.value == "NAGAD"
                                              ? Colors.pinkAccent
                                              : Colors.white)),
                                  child: Image.asset(
                                    'assets/images/nagad.png',
                                    height: 50,
                                    width: 50,
                                  ),
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  controller.paymentType.value = "CASH";
                                },
                                splashColor: Colors.pinkAccent,
                                child: Ink(
                                  padding: const EdgeInsets.only(left: 8, right: 8),
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(5),
                                      border: Border.all(
                                          color: controller.paymentType.value == "CASH"
                                              ? Colors.pinkAccent
                                              : Colors.white)),
                                  child: Image.asset(
                                    'assets/images/cash.jpg',
                                    height: 50,
                                    width: 50,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Container(
                          height: 55,
                          alignment: Alignment.center,
                          padding: const EdgeInsets.all(5),
                          margin: const EdgeInsets.symmetric(horizontal: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            // border:Border.all(color: Colors.black38)
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xffD4D5D6).withValues(alpha: 0.7),
                                spreadRadius: 0,
                                blurStyle: BlurStyle.outer,
                                blurRadius: 20,
                                offset: const Offset(0, 0),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 120,
                                alignment: Alignment.centerLeft,
                                child: const Text("মোট ",
                                    style: TextStyle(
                                        fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                              ),
                              Container(
                                height: Get.height,
                                width: 1,
                                color: Colors.black,
                              ),
                              Expanded(
                                child: Center(
                                  child: Text(
                                      "${controller.totalAmount.value + controller.changeTax.value + controller.changeVat.value}",
                                      style: const TextStyle(
                                          fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                                ),
                              ),
                              Container(
                                height: Get.height,
                                width: 1,
                                color: Colors.black,
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8.0),
                                child: Text("Taka ",
                                    style: TextStyle(
                                        fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Visibility(
                          visible: controller.paymentType.value == "BANK",
                          maintainAnimation: true,
                          maintainState: true,
                          child: AnimatedOpacity(
                            duration: const Duration(milliseconds: 1200),
                            // curve: Curves.fastOutSlowIn,
                            curve: Curves.easeInOut,
                            opacity: controller.paymentType.value == "BANK" ? 1 : 0,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 10, right: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 55,
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      // border:Border.all(color: Colors.black38)
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xffD4D5D6).withValues(alpha: 0.7),
                                          spreadRadius: 0,
                                          blurStyle: BlurStyle.outer,
                                          blurRadius: 20,
                                          offset: const Offset(0, 0),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 120,
                                          alignment: Alignment.centerLeft,
                                          child: const Text("ব্যাংকের নাম *",
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  fontFamily: 'HindSiliguri',
                                                  fontWeight: FontWeight.bold)),
                                        ),
                                        Container(
                                          height: Get.height,
                                          width: 1,
                                          color: Colors.black,
                                        ),
                                        Expanded(
                                          child: TextField(
                                            controller: controller.bankNameController,
                                            keyboardType: TextInputType.text,
                                            textInputAction: TextInputAction.done,
                                            decoration: const InputDecoration(
                                              contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                                              border: OutlineInputBorder(borderSide: BorderSide.none),
                                              // labelText:
                                              // labelStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                                            ),
                                            //hintStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Container(
                                    height: 55,
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      // border:Border.all(color: Colors.black38)
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xffD4D5D6).withValues(alpha: 0.7),
                                          spreadRadius: 0,
                                          blurStyle: BlurStyle.outer,
                                          blurRadius: 20,
                                          offset: const Offset(0, 0),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 120,
                                          alignment: Alignment.centerLeft,
                                          child: const Text("শাখা *",
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  fontFamily: 'HindSiliguri',
                                                  fontWeight: FontWeight.bold)),
                                        ),
                                        Container(
                                          height: Get.height,
                                          width: 1,
                                          color: Colors.black,
                                        ),
                                        Expanded(
                                          child: TextField(
                                            controller: controller.branchNameController,
                                            keyboardType: TextInputType.text,
                                            textInputAction: TextInputAction.done,
                                            decoration: const InputDecoration(
                                              contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                                              border: OutlineInputBorder(borderSide: BorderSide.none),
                                              // labelText: "Bank Branch",
                                              // labelStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                                            ),
                                            //hintStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Container(
                                    height: 55,
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      // border:Border.all(color: Colors.black38)
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xffD4D5D6).withValues(alpha: 0.7),
                                          spreadRadius: 0,
                                          blurStyle: BlurStyle.outer,
                                          blurRadius: 20,
                                          offset: const Offset(0, 0),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 120,
                                          alignment: Alignment.centerLeft,
                                          child: const Text("হিসাব নং *",
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  fontFamily: 'HindSiliguri',
                                                  fontWeight: FontWeight.bold)),
                                        ),
                                        Container(
                                          height: Get.height,
                                          width: 1,
                                          color: Colors.black,
                                        ),
                                        Expanded(
                                          child: TextField(
                                            controller: controller.bankDraftNoController,
                                            keyboardType: TextInputType.text,
                                            textInputAction: TextInputAction.done,
                                            decoration: const InputDecoration(
                                              contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                                              border: OutlineInputBorder(borderSide: BorderSide.none),
                                              // labelText:
                                              // labelStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                                            ),
                                            //hintStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Container(
                                    height: 55,
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      // border:Border.all(color: Colors.black38)
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xffD4D5D6).withValues(alpha: 0.7),
                                          spreadRadius: 0,
                                          blurStyle: BlurStyle.outer,
                                          blurRadius: 20,
                                          offset: const Offset(0, 0),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 120,
                                          alignment: Alignment.centerLeft,
                                          child: const Text("জমা রশিদ নং*",
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  fontFamily: 'HindSiliguri',
                                                  fontWeight: FontWeight.bold)),
                                        ),
                                        Container(
                                          height: Get.height,
                                          width: 1,
                                          color: Colors.black,
                                        ),
                                        Expanded(
                                          child: TextField(
                                            controller: controller.bankReceiveNoController,
                                            keyboardType: TextInputType.text,
                                            textInputAction: TextInputAction.done,
                                            decoration: const InputDecoration(
                                              contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                                              border: OutlineInputBorder(borderSide: BorderSide.none),
                                            ),
                                            //hintStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Visibility(
                          visible: controller.paymentType.value == "BKASH",
                          // visible: controller.paymentType.value == "Bank",
                          maintainAnimation: true,
                          maintainState: true,
                          child: AnimatedOpacity(
                            duration: const Duration(milliseconds: 1200),
                            // curve: Curves.fastOutSlowIn,
                            curve: Curves.easeInOut,
                            opacity: controller.paymentType.value == "BKASH" ? 1 : 0,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 10, right: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 55,
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      // border:Border.all(color: Colors.black38)
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xffD4D5D6).withValues(alpha: 0.7),
                                          spreadRadius: 0,
                                          blurStyle: BlurStyle.outer,
                                          blurRadius: 20,
                                          offset: const Offset(0, 0),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 120,
                                          alignment: Alignment.centerLeft,
                                          child: const Text("লেনদেন মোবাইল নম্বর *",
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  fontFamily: 'HindSiliguri',
                                                  fontWeight: FontWeight.bold)),
                                        ),
                                        Container(
                                          height: Get.height,
                                          width: 1,
                                          color: Colors.black,
                                        ),
                                        Expanded(
                                          child: TextField(
                                            controller: controller.transactionMobileController,
                                            keyboardType: TextInputType.text,
                                            textInputAction: TextInputAction.done,
                                            decoration: const InputDecoration(
                                              contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                                              border: OutlineInputBorder(borderSide: BorderSide.none),
                                              // labelText: "Transaction Mobile No",
                                              // labelStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                                            ),
                                            //hintStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Container(
                                    height: 55,
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      // border:Border.all(color: Colors.black38)
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xffD4D5D6).withValues(alpha: 0.7),
                                          spreadRadius: 0,
                                          blurStyle: BlurStyle.outer,
                                          blurRadius: 20,
                                          offset: const Offset(0, 0),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 120,
                                          alignment: Alignment.centerLeft,
                                          child: const Text("ট্রানসাকশান আইডি *",
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  fontFamily: 'HindSiliguri',
                                                  fontWeight: FontWeight.bold)),
                                        ),
                                        Container(
                                          height: Get.height,
                                          width: 1,
                                          color: Colors.black,
                                        ),
                                        Expanded(
                                          child: TextField(
                                            controller: controller.transactionIdController,
                                            keyboardType: TextInputType.text,
                                            textInputAction: TextInputAction.done,
                                            decoration: const InputDecoration(
                                              contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                                              border: OutlineInputBorder(borderSide: BorderSide.none),
                                              // labelText: "Transaction Id",
                                              // labelStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                                            ),
                                            //hintStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Container(
                                    height: 55,
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      // border:Border.all(color: Colors.black38)
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xffD4D5D6).withValues(alpha: 0.7),
                                          spreadRadius: 0,
                                          blurStyle: BlurStyle.outer,
                                          blurRadius: 20,
                                          offset: const Offset(0, 0),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 120,
                                          alignment: Alignment.centerLeft,
                                          child: const Text("রেফারেন্স নাম্বার *",
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  fontFamily: 'HindSiliguri',
                                                  fontWeight: FontWeight.bold)),
                                        ),
                                        Container(
                                          height: Get.height,
                                          width: 1,
                                          color: Colors.black,
                                        ),
                                        Expanded(
                                          child: TextField(
                                            controller: controller.referenceNoController,
                                            keyboardType: TextInputType.text,
                                            textInputAction: TextInputAction.done,
                                            decoration: const InputDecoration(
                                              contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                                              border: OutlineInputBorder(borderSide: BorderSide.none),
                                              // labelText: "Reference No",
                                              // labelStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                                            ),
                                            //hintStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Visibility(
                          visible: controller.paymentType.value == "NAGAD",
                          maintainAnimation: true,
                          maintainState: true,
                          child: AnimatedOpacity(
                            duration: const Duration(milliseconds: 1200),
                            curve: Curves.easeInOut,
                            opacity: controller.paymentType.value == "NAGAD" ? 1 : 0,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 10, right: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 55,
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      // border:Border.all(color: Colors.black38)
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xffD4D5D6).withValues(alpha: 0.7),
                                          spreadRadius: 0,
                                          blurStyle: BlurStyle.outer,
                                          blurRadius: 20,
                                          offset: const Offset(0, 0),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 120,
                                          alignment: Alignment.centerLeft,
                                          child: const Text("নগদ ফি (1%) ",
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  fontFamily: 'HindSiliguri',
                                                  fontWeight: FontWeight.bold)),
                                        ),
                                        Container(
                                          height: Get.height,
                                          width: 1,
                                          color: Colors.black,
                                        ),
                                        Expanded(
                                          child: Center(
                                            child: Text(
                                                ((controller.totalAmount.value +
                                                            controller.changeVat.value +
                                                            controller.changeTax.value) *
                                                        0.01)
                                                    .toStringAsFixed(2),
                                                style: const TextStyle(
                                                    fontSize: 16,
                                                    fontFamily: 'HindSiliguri',
                                                    fontWeight: FontWeight.bold)),
                                          ),
                                        ),
                                        Container(
                                          height: Get.height,
                                          width: 1,
                                          color: Colors.black,
                                        ),
                                        const Padding(
                                          padding: EdgeInsets.symmetric(horizontal: 8.0),
                                          child: Text("Taka ",
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  fontFamily: 'HindSiliguri',
                                                  fontWeight: FontWeight.bold)),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Container(
                                    height: 55,
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xffD4D5D6).withValues(alpha: 0.7),
                                          spreadRadius: 0,
                                          blurStyle: BlurStyle.outer,
                                          blurRadius: 20,
                                          offset: const Offset(0, 0),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 120,
                                          alignment: Alignment.centerLeft,
                                          child: const Text("লেনদেন মোবাইল নম্বর *",
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  fontFamily: 'HindSiliguri',
                                                  fontWeight: FontWeight.bold)),
                                        ),
                                        Container(
                                          height: Get.height,
                                          width: 1,
                                          color: Colors.black,
                                        ),
                                        Expanded(
                                          child: TextField(
                                            controller: controller.transactionMobileController,
                                            keyboardType: TextInputType.text,
                                            textInputAction: TextInputAction.done,
                                            decoration: const InputDecoration(
                                              contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                                              border: OutlineInputBorder(borderSide: BorderSide.none),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Container(
                                    height: 55,
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      // border:Border.all(color: Colors.black38)
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xffD4D5D6).withValues(alpha: 0.7),
                                          spreadRadius: 0,
                                          blurStyle: BlurStyle.outer,
                                          blurRadius: 20,
                                          offset: const Offset(0, 0),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 120,
                                          alignment: Alignment.centerLeft,
                                          child: const Text("ট্রানসাকশান আইডি *",
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  fontFamily: 'HindSiliguri',
                                                  fontWeight: FontWeight.bold)),
                                        ),
                                        Container(
                                          height: Get.height,
                                          width: 1,
                                          color: Colors.black,
                                        ),
                                        Expanded(
                                          child: TextField(
                                            controller: controller.transactionIdController,
                                            keyboardType: TextInputType.text,
                                            textInputAction: TextInputAction.done,
                                            decoration: const InputDecoration(
                                              contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                                              border: OutlineInputBorder(borderSide: BorderSide.none),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Container(
                                    height: 55,
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      // border:Border.all(color: Colors.black38)
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xffD4D5D6).withValues(alpha: 0.7),
                                          spreadRadius: 0,
                                          blurStyle: BlurStyle.outer,
                                          blurRadius: 20,
                                          offset: const Offset(0, 0),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 120,
                                          alignment: Alignment.centerLeft,
                                          child: const Text("রেফারেন্স নাম্বার *",
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  fontFamily: 'HindSiliguri',
                                                  fontWeight: FontWeight.bold)),
                                        ),
                                        Container(
                                          height: Get.height,
                                          width: 1,
                                          color: Colors.black,
                                        ),
                                        Expanded(
                                          child: TextField(
                                            controller: controller.referenceNoController,
                                            keyboardType: TextInputType.text,
                                            textInputAction: TextInputAction.done,
                                            decoration: const InputDecoration(
                                              contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                                              border: OutlineInputBorder(borderSide: BorderSide.none),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Container(
                                    height: 55,
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.all(5),
                                    //margin: const EdgeInsets.symmetric(horizontal: 10),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xffD4D5D6).withValues(alpha: 0.7),
                                          spreadRadius: 0,
                                          blurStyle: BlurStyle.outer,
                                          blurRadius: 20,
                                          offset: const Offset(0, 0),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 120,
                                          alignment: Alignment.centerLeft,
                                          child: const Text("সর্বমোট ",
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  fontFamily: 'HindSiliguri',
                                                  fontWeight: FontWeight.bold)),
                                        ),
                                        Container(
                                          height: Get.height,
                                          width: 1,
                                          color: Colors.black,
                                        ),
                                        Expanded(
                                          child: Center(
                                            child: Text(
                                                (controller.totalAmount.value +
                                                        controller.changeVat.value +
                                                        controller.changeTax.value +
                                                        ((controller.totalAmount.value +
                                                                controller.changeVat.value +
                                                                controller.changeTax.value) *
                                                            0.01))
                                                    .toStringAsFixed(2),
                                                style: const TextStyle(
                                                    fontSize: 16,
                                                    fontFamily: 'HindSiliguri',
                                                    fontWeight: FontWeight.bold)),
                                          ),
                                        ),
                                        Container(
                                          height: Get.height,
                                          width: 1,
                                          color: Colors.black,
                                        ),
                                        const Padding(
                                          padding: EdgeInsets.symmetric(horizontal: 8.0),
                                          child: Text("Taka ",
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  fontFamily: 'HindSiliguri',
                                                  fontWeight: FontWeight.bold)),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Visibility(
                          visible: controller.paymentType.value == "CASH",
                          maintainAnimation: true,
                          maintainState: true,
                          child: AnimatedOpacity(
                            duration: const Duration(milliseconds: 1200),
                            // curve: Curves.fastOutSlowIn,
                            curve: Curves.easeInOut,
                            opacity: controller.paymentType.value == "CASH" ? 1 : 0,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 10, right: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 55,
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      // border:Border.all(color: Colors.black38)
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xffD4D5D6).withValues(alpha: 0.7),
                                          spreadRadius: 0,
                                          blurStyle: BlurStyle.outer,
                                          blurRadius: 20,
                                          offset: const Offset(0, 0),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 120,
                                          alignment: Alignment.centerLeft,
                                          child: const Text("Receipt No *",
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  fontFamily: 'HindSiliguri',
                                                  fontWeight: FontWeight.bold)),
                                        ),
                                        Container(
                                          height: Get.height,
                                          width: 1,
                                          color: Colors.black,
                                        ),
                                        Expanded(
                                          child: TextField(
                                            controller: controller.receiveNoController,
                                            keyboardType: TextInputType.text,
                                            textInputAction: TextInputAction.done,
                                            decoration: const InputDecoration(
                                              contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                                              border: OutlineInputBorder(borderSide: BorderSide.none),
                                            ),
                                            //hintStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Container(
                          height: 55,
                          alignment: Alignment.center,
                          padding: const EdgeInsets.all(5),
                          margin: const EdgeInsets.symmetric(horizontal: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            // border:Border.all(color: Colors.black38)
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xffD4D5D6).withValues(alpha: 0.7),
                                spreadRadius: 0,
                                blurStyle: BlurStyle.outer,
                                blurRadius: 20,
                                offset: const Offset(0, 0),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 120,
                                alignment: Alignment.centerLeft,
                                child: const Text("তারিখ *",
                                    style: TextStyle(
                                        fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                              ),
                              Container(
                                height: Get.height,
                                width: 1,
                                color: Colors.black,
                              ),
                              Expanded(
                                child: ListTile(
                                  // onTap: () => controller.selectDate(context),
                                  onTap: () async {
                                    controller.paymentDate.value = await Helpers.selectDate(context);
                                  },
                                  title: Text(controller.paymentDate.value,
                                      style: const TextStyle(
                                          fontFamily: 'HindSiliguri', color: Colors.black, fontSize: 16)),
                                  trailing: const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.black38),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        GestureDetector(
                          onTap: () => controller.postPayment(),
                          child: Container(
                            height: 50,
                            margin: const EdgeInsets.only(left: 10, right: 10),
                            width: double.maxFinite,
                            alignment: Alignment.center,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10.0),
                                gradient: const LinearGradient(colors: [
                                  Color(0xFFFC3434),
                                  Color(0xFFC81E26),
                                ])),
                            child: const Text(
                              "Advance Payment",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                  fontFamily: 'HindSiliguri'),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                      ],
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Visibility(
                      visible: controller.isGetShopCall.value,
                      child: LoadingAnimationWidget.hexagonDots(color: Colors.black, size: 50),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
