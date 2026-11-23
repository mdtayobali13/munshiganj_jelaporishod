import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:market_app/app/data/helpers.dart';
import 'package:market_app/app/modules/shop_handover/controllers/shop_handover_controller.dart';
import '../../../data/models/handover_model.dart';

class PaymentRent extends StatelessWidget {
  const PaymentRent({super.key,required this.handoverModel});
  final HandoverModel handoverModel;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ShopHandoverController());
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
                  color: Color(0xffF5E4C6),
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
                        style: TextStyle(fontFamily: 'muli', fontSize: 16, color: Colors.white, fontWeight: FontWeight.w600),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 8, right: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Bank Name: Sonali Bank',
                                style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 12, fontWeight: FontWeight.w300),
                              ),
                              Text(
                                'Account No: 451254-56',
                                style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 12, fontWeight: FontWeight.w300),
                              ),
                            ],
                          ),
                          Container(
                            margin: const EdgeInsets.only(top: 8, bottom: 8),
                            height: 60,
                            width: 2,
                            color: Colors.black54,
                          ),
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'bKash No: 01934125665',
                                style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 12, fontWeight: FontWeight.w300),
                              ),
                              Text(
                                'Nagad No: 01934125665',
                                style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 12, fontWeight: FontWeight.w300),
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

              Row(mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Transfer from * ", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                        Container(
                          padding: const EdgeInsets.all(5),
                          alignment: Alignment.topLeft,
                          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.pink)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text:  TextSpan(
                                  text: 'Name :',
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF404144)),
                                  children: <TextSpan>[
                                    TextSpan(text: handoverModel.currentUser!.name??"", style: TextStyle(fontSize: 12, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                              RichText(
                                text:  TextSpan(
                                  text: 'Phone :',
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF404144)),
                                  children: <TextSpan>[
                                    TextSpan(text:handoverModel.currentUser!.phone??"",  style: TextStyle(fontSize: 12, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 4,),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Transfer to * ", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                        Container(
                          height: 45,
                          alignment: Alignment.topLeft,
                          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.pink)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text:  TextSpan(
                                  text: 'Name :',
                                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF404144)),
                                  children: <TextSpan>[
                                    TextSpan(text: handoverModel.requestedUser!.name??"", style: TextStyle(fontSize: 12, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                              RichText(
                                text:  TextSpan(
                                  text: 'Phone :',
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF404144)),
                                  children: <TextSpan>[
                                    TextSpan(text: handoverModel.currentUser!.phone??"",  style: TextStyle(fontSize: 12, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),

              const SizedBox(
                height: 10,
              ),
              Container(
                padding: const EdgeInsets.all(12),
                alignment: Alignment.topLeft,
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.pink)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text:  TextSpan(
                        text: 'Shop Name :',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF404144)),
                        children: <TextSpan>[
                          TextSpan(
                            text: handoverModel.shop!.shopName??"",
                            style: const TextStyle(fontFamily: 'Muli', fontSize: 14, fontWeight: FontWeight.w400, color: Colors.black54),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                      height: 5,
                    ),
                    RichText(
                      text:  TextSpan(
                        text: 'Shop Number :',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF404144)),
                        children: <TextSpan>[
                          TextSpan(
                            text: handoverModel.shop!.shopNumber??"",
                            style: TextStyle(fontFamily: 'Muli', fontSize: 14, fontWeight: FontWeight.w400, color: Colors.black54),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                      height: 5,
                    ),
                    RichText(
                      text:  TextSpan(
                        text: 'Shop Rent :',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF404144)),
                        children: <TextSpan>[
                          TextSpan(
                            text:' ${handoverModel.shop!.rentAmount ?? ""}',
                            style: TextStyle(fontFamily: 'Muli', fontSize: 14, fontWeight: FontWeight.w400, color: Colors.black54),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                      height: 5,
                    ),
                    RichText(
                      text:  TextSpan(
                        text: 'Market name :',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF404144)),
                        children: <TextSpan>[
                          TextSpan(
                            text: handoverModel.shop!.marketName??"",
                            style: TextStyle(fontFamily: 'Muli', fontSize: 14, fontWeight: FontWeight.w400, color: Colors.black54),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                      height: 5,
                    ),
                    RichText(
                      text:  TextSpan(
                        text: 'Market Address :',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF404144)),
                        children: <TextSpan>[
                          TextSpan(
                            text: handoverModel.shop!.marketAddress??"",
                            style: const TextStyle(fontFamily: 'Muli', fontSize: 14, fontWeight: FontWeight.w400, color: Colors.black54),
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
              RichText(
                text:  TextSpan(
                  text: 'Transfer Amount :',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF404144)),
                  children: <TextSpan>[
                    TextSpan(
                      text: '${handoverModel.transferAmount??""}/- (Tk.)',
                      style: const TextStyle(fontFamily: 'Muli', fontSize: 14, fontWeight: FontWeight.w400, color: Colors.black54),
                    ),
                  ],
                ),
              ),
              Text("Transfer fee: ${handoverModel.transferAmount??"" }/- (Tk.) ( Payment for ${handoverModel.requestedUser!.name??""} )" ,
                  style: const TextStyle(fontSize: 14, fontFamily: 'muli',color: Colors.black54, fontWeight: FontWeight.w500)),
              const Divider(),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () {
                        controller.paymentType.value = "Bank";
                      },
                      splashColor: Colors.pinkAccent,
                      child: Ink(
                        padding: const EdgeInsets.only(left: 8, right: 8),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(color: controller.paymentType.value == "Bank" ? Colors.pinkAccent : Colors.white)),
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
                    InkWell(
                      onTap: () {
                        controller.paymentType.value = "Bkash";
                      },
                      splashColor: Colors.pinkAccent,
                      child: Ink(
                        padding: const EdgeInsets.only(left: 8, right: 8),
                        //alignment: Alignment.center,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(color: controller.paymentType.value == "Bkash" ? Colors.pinkAccent : Colors.white)),
                        child: Image.asset(
                          'assets/images/bkash.jpeg',
                          height: 50,
                          width: 50,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        controller.paymentType.value = "Nagad";
                      },
                      splashColor: Colors.pinkAccent,
                      child: Ink(
                        padding: const EdgeInsets.only(left: 8, right: 8),
                        // alignment: Alignment.center,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(color: controller.paymentType.value == "Nagad" ? Colors.pinkAccent : Colors.white)),
                        child: Image.asset(
                          'assets/images/nagad.png',
                          height: 50,
                          width: 50,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        controller.paymentType.value = "Cash";
                      },
                      splashColor: Colors.pinkAccent,
                      child: Ink(
                        padding: const EdgeInsets.only(left: 8, right: 8),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(color: controller.paymentType.value == "Cash" ? Colors.pinkAccent : Colors.white)),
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
              Visibility(
                visible: controller.paymentType.value == "Bank",
                maintainAnimation: true,
                maintainState: true,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 1200),
                  // curve: Curves.fastOutSlowIn,
                  curve: Curves.easeInOut,
                  opacity: controller.paymentType.value == "Bank" ? 1 : 0,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10, right: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Bank Draft No :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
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
                        const Text("Bank Name :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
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
                        const Text("Bank Branch :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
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
                              TextButton(onPressed: () => controller.selectImageFromGallery(), child: const Text('Bank Draft Image'))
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
                            title: Text(" Date : ${controller.paymentDate.value}", style: const TextStyle(fontFamily: 'HindSiliguri', color: Colors.black, fontSize: 16)),
                            trailing: const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.black38),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Visibility(
                visible: controller.paymentType.value == "Bkash" || controller.paymentType.value == "Nagad",
                // visible: controller.paymentType.value == "Bank",
                maintainAnimation: true,
                maintainState: true,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 1200),
                  // curve: Curves.fastOutSlowIn,
                  curve: Curves.easeInOut,
                  opacity: controller.paymentType.value == "Bkash" || controller.paymentType.value == "Nagad" ? 1 : 0,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10, right: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Transaction Mobile No :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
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
                              // labelText: "Transaction Mobile No",
                              // labelStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                            ),
                            //hintStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        const Text("Transaction Id :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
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
                              // labelText: "Transaction Id",
                              // labelStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                            ),
                            //hintStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        const Text("Reference No :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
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
                              // labelText: "Reference No",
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
                            title: Text("Date: ${controller.paymentDate.value}", style: const TextStyle(fontFamily: 'HindSiliguri', color: Colors.black, fontSize: 16)),
                            trailing: const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.black38),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Visibility(
                visible: controller.paymentType.value == "Cash",
                maintainAnimation: true,
                maintainState: true,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 1200),
                  // curve: Curves.fastOutSlowIn,
                  curve: Curves.easeInOut,
                  opacity: controller.paymentType.value == "Cash" ? 1 : 0,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10, right: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Received No :", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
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
                            title: Text("Date: ${controller.paymentDate.value}", style: const TextStyle(fontFamily: 'HindSiliguri', color: Colors.black, fontSize: 16)),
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
                onTap: () {},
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
                  child: Text(
                    "Submit Payment",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: Colors.white, fontFamily: 'HindSiliguri'),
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
