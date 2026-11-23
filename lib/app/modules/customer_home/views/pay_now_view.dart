import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:market_app/app/data/helpers.dart';
import 'package:market_app/app/modules/customer_home/controllers/customer_home_controller.dart';
import '../../../../main.dart';

class PayNowRents extends StatefulWidget {
  const PayNowRents({super.key});

  @override
  State<PayNowRents> createState() => _PayNowRentsState();
}

class _PayNowRentsState extends State<PayNowRents> {
  late final CustomerHomeController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.isRegistered<CustomerHomeController>()
        ? Get.find<CustomerHomeController>()
        : Get.put(CustomerHomeController());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () => Get.back(), icon: const Icon(Icons.arrow_back_ios)),
      ),
      body: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        child: Obx(
          () => Column(
            children: [
              Container(
                //padding: const EdgeInsets.all(8.0),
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
                        'Payment Options',
                        style: TextStyle(
                            fontFamily: 'muli', fontSize: 16, color: Colors.white, fontWeight: FontWeight.w600),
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
                                'Bank Name: ${controller.shopDetails.setting?.bankName ?? ""}',
                                style: const TextStyle(
                                    fontFamily: 'HindSiliguri', fontSize: 12, fontWeight: FontWeight.w300),
                              ),
                              Text(
                                'Account No: ${controller.shopDetails.setting?.bankDraftNo ?? ""}',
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
                                'bKash No: ${controller.shopDetails.setting?.bkashNo ?? ""}',
                                style: const TextStyle(
                                    fontFamily: 'HindSiliguri', fontSize: 12, fontWeight: FontWeight.w300),
                              ),
                              Text(
                                'Nagad No: ${controller.shopDetails.setting?.nagadNo ?? ""}',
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
                padding: const EdgeInsets.only(
                  left: 10,
                ),
                child: Row(
                  children: [
                    const Text(
                      'Name : ',
                      style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                    ),
                    Text(
                      pref.getString('user_name') ?? "",
                      style: const TextStyle(
                          fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w300, color: Colors.black38),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Row(
                  children: [
                    const Text(
                      'Email : ',
                      style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                    ),
                    Text(
                      pref.getString('user_email') ?? "",
                      style: const TextStyle(
                          fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w300, color: Colors.black38),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              Padding(
                padding: const EdgeInsets.only(
                  left: 10,
                ),
                child: Row(
                  children: [
                    const Text(
                      'Number : ',
                      style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                    ),
                    Text(
                      pref.getString('user_phone') ?? "",
                      style: const TextStyle(
                          fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w300, color: Colors.black38),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              Container(
                margin: const EdgeInsets.only(left: 10, right: 10),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.black12,
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(width: 0.5, color: const Color(0xffE7E7EF)),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Month'),
                    Text('Rent(TK)'),
                  ],
                ),
              ),
              ListView.builder(
                  itemCount: controller.dueSelectRentListData.length,
                  scrollDirection: Axis.vertical,
                  padding: const EdgeInsets.only(left: 10, right: 10),
                  physics: const ClampingScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    final model = controller.dueSelectRentListData[index];
                    return Padding(
                      padding: const EdgeInsets.all(5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            model.rentMonth.toString(),
                            style:
                                const TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.w500),
                          ),
                          Text(
                            '${model.amount} Tk',
                            style: const TextStyle(
                                fontFamily: 'HindSiliguri',
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: Colors.black54),
                            textAlign: TextAlign.justify,
                            softWrap: true,
                          ),
                        ],
                      ),
                    );
                  }),
              const Divider(),
              Container(
                margin: const EdgeInsets.only(left: 10, right: 10),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.black12,
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(width: 0.5, color: const Color(0xffE7E7EF)),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total Rent :',
                          style: TextStyle(fontSize: 18, fontFamily: 'HindSiliguri', fontWeight: FontWeight.w500),
                        ),
                        Text(
                          '${controller.totalDueAmount.value.toStringAsFixed(2)} Tk',
                          style: const TextStyle(fontSize: 18, fontFamily: 'HindSiliguri', fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total IT Charge :',
                          style: TextStyle(fontSize: 18, fontFamily: 'HindSiliguri', fontWeight: FontWeight.w500),
                        ),
                        Text(
                          '${controller.totalItCharge.value.toStringAsFixed(2)} Tk',
                          style: const TextStyle(fontSize: 18, fontFamily: 'HindSiliguri', fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total Vat :',
                          style: TextStyle(fontSize: 18, fontFamily: 'HindSiliguri', fontWeight: FontWeight.w500),
                        ),
                        Text(
                          '${controller.totalVatCharge.value.toStringAsFixed(2)} Tk',
                          style: const TextStyle(fontSize: 18, fontFamily: 'HindSiliguri', fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Visibility(
                      visible: controller.paymentType.value == "NAGAD",
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Nagad fee :',
                            style: TextStyle(fontSize: 18, fontFamily: 'HindSiliguri', fontWeight: FontWeight.w500),
                          ),
                          Text(
                            '${controller.nagaChargeTotal.value} Tk',
                            style:
                                const TextStyle(fontSize: 18, fontFamily: 'HindSiliguri', fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    const Divider(
                      color: Colors.white,
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total :',
                          style: TextStyle(fontSize: 18, fontFamily: 'HindSiliguri', fontWeight: FontWeight.w500),
                        ),
                        Text(
                          '${(controller.nagaChargeTotal.value + controller.totalItCharge.value + controller.totalDueAmount.value + controller.totalVatCharge.value).toStringAsFixed(2)} Tk',
                          style: const TextStyle(fontSize: 18, fontFamily: 'HindSiliguri', fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Container(
              //   margin: const EdgeInsets.only(left: 10,top: 8, right: 10),
              //   padding: const EdgeInsets.all(10),
              //   decoration: BoxDecoration(
              //     color: Colors.black12,
              //     borderRadius: BorderRadius.circular(5),
              //     border: Border.all(width: 0.5, color: const Color(0xffE7E7EF)),
              //   ),
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //     children: [
              //       const Text(
              //         'Total Fine',
              //         style: TextStyle(fontSize: 18, fontFamily: 'HindSiliguri', fontWeight: FontWeight.w500),
              //       ),
              //       Text(
              //         '${controller.duTotalCost.value + controller.duTotalFine.value + controller.totalItCharge.value} Tk',
              //         style: const TextStyle(fontSize: 18, fontFamily: 'HindSiliguri', fontWeight: FontWeight.w500),
              //       ),
              //     ],
              //   ),
              // ),

              Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () {
                        controller.paymentType.value = "NAGAD";
                        controller.nagaCalculat();
                      },
                      splashColor: Colors.pinkAccent,
                      child: Ink(
                        padding: const EdgeInsets.only(left: 8, right: 8),
                        // alignment: Alignment.center,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                                color: controller.paymentType.value == "NAGAD" ? Colors.pinkAccent : Colors.white)),
                        child: Image.asset(
                          'assets/images/nagad.png',
                          height: 50,
                          width: 50,
                        ),
                      ),
                    ),
                    // InkWell(
                    //   onTap: () {
                    //     controller.paymentType.value = "CASH";
                    //     controller.nagaCalculat();
                    //   },
                    //   splashColor: Colors.pinkAccent,
                    //   child: Ink(
                    //     padding: const EdgeInsets.only(left: 8, right: 8),
                    //     decoration: BoxDecoration(
                    //         color: Colors.white,
                    //         borderRadius: BorderRadius.circular(5),
                    //         border: Border.all(
                    //             color: controller.paymentType.value == "CASH" ? Colors.pinkAccent : Colors.white)),
                    //     child: Image.asset(
                    //       'assets/images/cash.jpg',
                    //       height: 50,
                    //       width: 50,
                    //     ),
                    //   ),
                    // ),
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
                                color: controller.paymentType.value == "BANK" ? Colors.pinkAccent : Colors.white)),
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
                              style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 12, fontWeight: FontWeight.w300),
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Visibility(
                visible: controller.paymentType.value == "Bank",
                maintainAnimation: true,
                maintainState: true,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 1200),
                  curve: Curves.easeInOut,
                  opacity: controller.paymentType.value == "Bank" ? 1 : 0,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10, right: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Bank Draft No :",
                            style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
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
                        const SizedBox(
                          height: 10,
                        ),
                        const Text("Bank Name :",
                            style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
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
                          child: TextField(
                            controller: controller.bankNameController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.done,
                            decoration: const InputDecoration(
                              contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                              border: OutlineInputBorder(borderSide: BorderSide.none),
                              // labelText: "Bank Name",
                              // labelStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                            ),
                            //hintStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        const Text("Bank Branch :",
                            style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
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
                        const SizedBox(
                          height: 10,
                        ),
                        Container(
                          padding: EdgeInsets.all(10),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xffD4D5D6).withValues(alpha: 0.7),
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
                              controller.isImageSelect.value
                                  ? Image.file(
                                      File(controller.draftImage!.path),
                                      width: 80,
                                      height: 80,
                                      fit: BoxFit.cover,
                                    )
                                  : const Image(
                                      image: AssetImage("assets/images/gallery_icon.png"),
                                      width: 80,
                                      height: 80,
                                      fit: BoxFit.cover,
                                    ),
                              TextButton(
                                  onPressed: () => controller.selectImageFromGallery(),
                                  child: const Text('Bank Draft Image'))
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Container(
                          height: 55,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xffD4D5D6).withValues(alpha: 0.7),
                                spreadRadius: 0,
                                blurStyle: BlurStyle.outer,
                                blurRadius: 20,
                                offset: Offset(0, 0),
                              ),
                            ],
                          ),
                          child: ListTile(
                            // onTap: () => controller.selectDate(context),
                            onTap: () async {
                              controller.paymentDate.value = await Helpers.selectDate(context);
                            },
                            title: Text(" Date : ${controller.paymentDate.value}",
                                style: const TextStyle(fontFamily: 'HindSiliguri', color: Colors.black, fontSize: 16)),
                            trailing: const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.black38),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Visibility(
                visible: controller.paymentType.value == "Nagad",
                maintainAnimation: true,
                maintainState: true,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 1200),
                  // curve: Curves.fastOutSlowIn,
                  curve: Curves.easeInOut,
                  opacity: controller.paymentType.value == "Nagad" ? 1 : 0,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10, right: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Transaction Mobile No :",
                            style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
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
                          child: TextField(
                            controller: controller.transactionMobileController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.done,
                            decoration: const InputDecoration(
                              contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                              border: OutlineInputBorder(borderSide: BorderSide.none),
                            ),
                            //hintStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        const Text("Transaction Id :",
                            style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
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
                          child: TextField(
                            controller: controller.transactionMobileController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.done,
                            decoration: const InputDecoration(
                              contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                              border: OutlineInputBorder(borderSide: BorderSide.none),
                            ),
                            //hintStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        const Text("Reference No :",
                            style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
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
                        const SizedBox(
                          height: 10,
                        ),
                        Container(
                          height: 55,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xffD4D5D6).withValues(alpha: 0.7),
                                spreadRadius: 0,
                                blurStyle: BlurStyle.outer,
                                blurRadius: 20,
                                offset: Offset(0, 0),
                              ),
                            ],
                          ),
                          child: ListTile(
                            onTap: () async {
                              controller.paymentDate.value = await Helpers.selectDate(context);
                            },
                            title: Text("Date: ${controller.paymentDate.value}",
                                style: const TextStyle(fontFamily: 'HindSiliguri', color: Colors.black, fontSize: 16)),
                            trailing: const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.black38),
                          ),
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
                        const Text("Received No :",
                            style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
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
                          child: TextField(
                            controller: controller.receiveNoController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.done,
                            decoration: const InputDecoration(
                              contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                              border: OutlineInputBorder(borderSide: BorderSide.none),
                              // labelText: "Received No ",
                              // labelStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                            ),
                            //hintStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Container(
                          height: 55,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xffD4D5D6).withValues(alpha: 0.7),
                                spreadRadius: 0,
                                blurStyle: BlurStyle.outer,
                                blurRadius: 20,
                                offset: Offset(0, 0),
                              ),
                            ],
                          ),
                          child: ListTile(
                            onTap: () async {
                              controller.paymentDate.value = await Helpers.selectDate(context);
                            },
                            title: Text("Date: ${controller.paymentDate.value}",
                                style: const TextStyle(fontFamily: 'HindSiliguri', color: Colors.black, fontSize: 16)),
                            trailing: const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.black38),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              GestureDetector(
                onTap: () {
                  controller.nagaCalculat();
                  controller.paymentRent();
                },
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
                    "Submit Payment",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.w500, color: Colors.white, fontFamily: 'HindSiliguri'),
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
    );
  }
}
