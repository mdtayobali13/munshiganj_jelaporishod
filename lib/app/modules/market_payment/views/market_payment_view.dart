import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../../data/helpers.dart';
import '../../../data/models/advance_payment_data.dart';
import '../../../data/models/shop_model.dart';
import '../controllers/market_payment_controller.dart';

class MarketPaymentView extends GetView<MarketPaymentController> {
  const MarketPaymentView({super.key});
  @override
  Widget build(BuildContext context) {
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
          'Make Payment',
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
                  RefreshIndicator(
                    displacement: 80,
                    backgroundColor: Colors.yellow,
                    color: Colors.red,
                    strokeWidth: 3,
                    triggerMode: RefreshIndicatorTriggerMode.onEdge,
                    onRefresh: () async => controller.refreshData(),
                    child: SingleChildScrollView(
                      physics: const ClampingScrollPhysics(),
                      child: Column(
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
                                            style: const TextStyle(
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
                                  items:(filter, loadProps) =>  controller.advancePaymentData.users,
                                  decoratorProps: const DropDownDecoratorProps(
                                    decoration: InputDecoration(
                                        hintText: "Select user",
                                        filled: true,
                                        isDense: true,
                                        enabledBorder: OutlineInputBorder()),
                                  ),
                                  itemAsString: (UserM? item) => "${item!.name}-${item.phone}",
                                  onSelected: (UserM? value) {
                                    controller.shopId.value = 0;
                                    controller.userId.value = value?.id ?? 0;
                                    controller.getAllShopData(value?.id ?? 0);
                                  },
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10.0),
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
                                  enabled: controller.allShopList.isEmpty ? false : true,
                                  items:(filter, loadProps) =>  controller.allShopList,
                                  decoratorProps: const DropDownDecoratorProps(
                                    decoration: InputDecoration(
                                        hintText: "Select one",
                                        filled: true,
                                        isDense: true,
                                        enabledBorder: OutlineInputBorder()),
                                  ),
                                  itemAsString: (ShopModel? item) =>
                                      "${item!.shopNumber ?? ""} - ${item.marketName ?? ""}",
                                  onSelected: (ShopModel? value) {
                                    controller.selectShop.value = value!;
                                    controller.shopId.value = value.id!;
                                    controller.shopRentDetailsUserIDAndShpId();
                                  },
                                ),
                              ],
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
                                if (controller.shopPaymentDetails.data.isNotEmpty)
                                  ListView.builder(
                                    itemCount: controller.shopPaymentDetails.data.length,
                                    shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemBuilder: (context, index) {
                                      final model = controller.shopPaymentDetails.data[index];

                                      final selected =
                                          controller.selectPaymentMonthIdsAdmin.contains(model.monthlyShopRentId);
                                      return GestureDetector(
                                        onTap: () => controller.selectRange(index),
                                        child: Stack(
                                          children: [
                                            Container(
                                              width: double.maxFinite,
                                              padding: const EdgeInsets.all(16),
                                              margin: const EdgeInsets.only(bottom: 10),
                                              decoration: BoxDecoration(
                                                  border: Border.all(
                                                    color: selected ? Colors.green : Colors.grey,
                                                    width: selected ? 2 : 1,
                                                  ),
                                                  borderRadius: BorderRadius.circular(12)),
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      text: 'Month Date : ',
                                                      style: const TextStyle(
                                                          fontSize: 16,
                                                          fontWeight: FontWeight.w700,
                                                          color: Color(0xFF404144)),
                                                      children: <TextSpan>[
                                                        TextSpan(
                                                          text: model.date ?? "",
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
                                                      text: 'Amount: ',
                                                      style: const TextStyle(
                                                          fontSize: 16,
                                                          fontWeight: FontWeight.w700,
                                                          color: Color(0xFF404144)),
                                                      children: <TextSpan>[
                                                        TextSpan(
                                                          text: '${model.amount ?? ""} TK',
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
                                                      text: 'It Charge : ',
                                                      style: const TextStyle(
                                                          fontSize: 16,
                                                          fontWeight: FontWeight.w700,
                                                          color: Color(0xFF404144)),
                                                      children: <TextSpan>[
                                                        TextSpan(
                                                          text: '${model.itCharge ?? ""} TK',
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
                                                      text: 'Vat : ',
                                                      style: const TextStyle(
                                                          fontSize: 16,
                                                          fontWeight: FontWeight.w700,
                                                          color: Color(0xFF404144)),
                                                      children: <TextSpan>[
                                                        TextSpan(
                                                          text: '${model.vat ?? ""} TK',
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
                                            if (selected)
                                              Positioned(
                                                top: 8,
                                                right: 8,
                                                child: Container(
                                                  padding: const EdgeInsets.all(4),
                                                  decoration: const BoxDecoration(
                                                    color: Colors.green,
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: const Icon(
                                                    Icons.check,
                                                    color: Colors.white,
                                                    size: 18,
                                                  ),
                                                ),
                                              ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                const SizedBox(
                                  height: 20,
                                ),
                                const Divider(),
                                RichText(
                                  text: TextSpan(
                                    text: 'Total Amount : ',
                                    style: const TextStyle(
                                        fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF404144)),
                                    children: <TextSpan>[
                                      TextSpan(
                                        text: "${controller.totalAmount} TK",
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
                                  borderRadius: BorderRadius.circular(5),
                                  splashColor: Colors.pinkAccent,
                                  child: Ink(
                                    padding: const EdgeInsets.only(left: 8, right: 8),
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
                                    child: Text("${controller.shopPaymentDetails.total ?? 0.00} TK",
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
                                                )),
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
                                              controller: controller.bankPayOrderNoController,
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
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Visibility(
                            visible: controller.paymentType.value == "BKASH",
                            maintainAnimation: true,
                            maintainState: true,
                            child: AnimatedOpacity(
                              duration: const Duration(milliseconds: 1200),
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
                                            child: const Text("রেফারেন্স নম্বর *",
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
                                              child: Text("${controller.shopPaymentDetails.nagadFee ?? 0.00} TK",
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
                                              child: Text("${controller.totalAmount.value} TK",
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
                                  child: Material(
                                    child: ListTile(
                                      onTap: () async {
                                        controller.paymentDate.value = await Helpers.selectDate(context);
                                      },
                                      title: Text(controller.paymentDate.value,
                                          style: const TextStyle(
                                              fontFamily: 'HindSiliguri', color: Colors.black, fontSize: 16)),
                                      trailing: const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.black38),
                                    ),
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
                                "Make Payment",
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
