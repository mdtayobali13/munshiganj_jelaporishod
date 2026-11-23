import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:market_app/app/data/helpers.dart';
import 'package:market_app/app/data/providers/handover_shop_provider.dart';
import 'package:market_app/app/modules/shop_handover/views/payment_request.dart';
import 'package:open_file/open_file.dart';
import '../../../global_widget/dotWidget.dart';
import '../controllers/shop_handover_controller.dart';
import 'warish_transfer_view.dart';

class ShopHandoverView extends GetView<ShopHandoverController> {
  const ShopHandoverView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() =>  Text(
          controller.title.value,
          style: TextStyle(
              fontWeight: FontWeight.bold,
              fontFamily: 'HindSiliguri', fontSize: 20,
              foreground: Paint()..shader = const LinearGradient(
                colors: <Color>[Color(0xffDA44bb), Color(0xff8921aa)],
              ).createShader(const Rect.fromLTWH(0.0, 0.0, 200.0, 70.0))),
        )),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(onPressed: () => Get.back(), icon: const Icon(Icons.arrow_back_ios)),
        //backgroundColor: Colors.white,
        actions: [
          Visibility(
            visible: controller.type.value == "approve",
            child: Helpers.TopRightButton(
                title: "Warish Transfer",
                onClick: () {
                  Get.to(
                    () => const WarishTransferFrom(),
                    transition: Transition.leftToRight,
                    duration: const Duration(milliseconds: 350),
                    curve: Curves.easeInOut,
                  );
                }),
          ),
          const Text(' ')
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Obx(() => controller.isRefresh.value && !controller.isLoading.value
          ? LoadingAnimationWidget.fourRotatingDots(color: Colors.redAccent, size: 50)
          : const SizedBox()),
      body: Obx(
        () => controller.isLoading.value
            ? Center(child: LoadingAnimationWidget.hexagonDots(color: const Color(0xff19633B), size: 50))
            : controller.allHandoverList.isEmpty
                ? const Center(child: Text("No data found"))
                : ListView.builder(
                    padding: const EdgeInsets.only(top: 30, bottom: 30),
                    itemCount: controller.allHandoverList.length,
                    controller: controller.scrollController,
                    scrollDirection: Axis.vertical,
                    physics: const BouncingScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      final model = controller.allHandoverList[index];
                      return Padding(
                        padding: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
                        child: Stack(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10.0),
                              decoration: BoxDecoration(
                                color: index % 2 != 0 ? Colors.white : const Color(0xffDEDDFF),
                                //color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [Helpers.customBoxShadow()],
                                border: Border.all(width: 0.3, color: Colors.pinkAccent),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Shop Details : ",
                                    style: TextStyle(fontSize: 16, fontFamily: 'muli', color: Colors.black, fontWeight: FontWeight.bold),
                                  ),
                                  const Divider(),
                                  RichText(
                                    text: TextSpan(
                                      text: 'Shop Name : ',
                                      style: const TextStyle(fontSize: 16, fontFamily: 'muli', fontWeight: FontWeight.w600, color: Color(0xFF404144)),
                                      children: <TextSpan>[
                                        TextSpan(
                                          text: model.shop!.shopName ?? "",
                                          style: const TextStyle(
                                              fontFamily: 'HindSiliguri', fontSize: 14, fontWeight: FontWeight.w300, color: Colors.black54),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const DotWidget(),
                                  RichText(
                                    text: TextSpan(
                                      text: 'Shop number : ',
                                      style: const TextStyle(fontSize: 16, fontFamily: 'muli', fontWeight: FontWeight.w600, color: Color(0xFF404144)),
                                      children: <TextSpan>[
                                        TextSpan(
                                          text: model.shop!.shopNumber ?? "",
                                          style: const TextStyle(
                                              fontFamily: 'HindSiliguri', fontSize: 14, fontWeight: FontWeight.w300, color: Colors.black54),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const DotWidget(),
                                  RichText(
                                    text: TextSpan(
                                      text: 'Market name : ',
                                      style: const TextStyle(fontSize: 16, fontFamily: 'muli', fontWeight: FontWeight.w600, color: Color(0xFF404144)),
                                      children: <TextSpan>[
                                        TextSpan(
                                          text: model.shop!.marketName ?? "",
                                          style: const TextStyle(
                                              fontFamily: 'HindSiliguri', fontSize: 14, fontWeight: FontWeight.w300, color: Colors.black54),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const DotWidget(),
                                  RichText(
                                    text: TextSpan(
                                      text: 'Market Address : ',
                                      style: const TextStyle(fontSize: 16, fontFamily: 'muli', fontWeight: FontWeight.w600, color: Color(0xFF404144)),
                                      children: <TextSpan>[
                                        TextSpan(
                                          text: model.shop!.marketAddress ?? "",
                                          style: const TextStyle(
                                              fontFamily: 'HindSiliguri', fontSize: 14, fontWeight: FontWeight.w300, color: Colors.black54),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const DotWidget(),
                                  RichText(
                                    text: TextSpan(
                                      text: 'Advance : ',
                                      style: const TextStyle(fontSize: 16, fontFamily: 'muli', fontWeight: FontWeight.w600, color: Color(0xFF404144)),
                                      children: <TextSpan>[
                                        TextSpan(
                                          text: '${model.shop!.shopAdvance ?? "0"}/- TK',
                                          style: const TextStyle(
                                              fontFamily: 'HindSiliguri', fontSize: 14, fontWeight: FontWeight.w300, color: Colors.black54),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const DotWidget(),
                                  RichText(
                                    text: TextSpan(
                                      text: 'Rent : ',
                                      style: const TextStyle(fontSize: 16, fontFamily: 'muli', fontWeight: FontWeight.w600, color: Color(0xFF404144)),
                                      children: <TextSpan>[
                                        TextSpan(
                                          text: '${model.shop!.rentAmount}/- TK ',
                                          style: const TextStyle(
                                              fontFamily: 'HindSiliguri', fontSize: 14, fontWeight: FontWeight.w300, color: Colors.black54),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const DotWidget(),
                                  RichText(
                                    text: TextSpan(
                                      text: 'Handover Amount : ',
                                      style: const TextStyle(fontSize: 16, fontFamily: 'muli', fontWeight: FontWeight.w600, color: Color(0xFF404144)),
                                      children: <TextSpan>[
                                        TextSpan(
                                          text: '${model.transferAmount}/- TK',
                                          style: const TextStyle(
                                              fontFamily: 'HindSiliguri', fontSize: 14, fontWeight: FontWeight.w300, color: Colors.black54),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                  const Divider(),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                  // const Text(
                                  //   "User Details: ",
                                  //   style: TextStyle(fontSize: 16, fontFamily: 'muli', color: Colors.black, fontWeight: FontWeight.bold),
                                  // ),
                                  Visibility(
                                    visible: controller.type.value == "one_to_one",
                                    child: const Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Column(
                                          children: [
                                            Text(
                                              "Current User",
                                              style: TextStyle(fontSize: 14, fontFamily: 'muli', color: Colors.black, fontWeight: FontWeight.bold),
                                            ),
                                            Text("- - - - - - - - - - - - - - - -"),
                                          ],
                                        ),
                                        Column(
                                          children: [
                                            Text(
                                              "Transfer User",
                                              style: TextStyle(fontSize: 14, fontFamily: 'muli', color: Colors.black, fontWeight: FontWeight.bold),
                                            ),
                                            Text("- - - - - - - - - - - - - - - -"),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  Visibility(
                                    visible: controller.type.value == "one_to_one",
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              RichText(
                                                text: TextSpan(
                                                  text: 'Rent User : ',
                                                  style: const TextStyle(
                                                      fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w600, color: Color(0xFF404144)),
                                                  children: <TextSpan>[
                                                    TextSpan(
                                                      text: model.currentUser?.name ?? "",
                                                      style: const TextStyle(
                                                          fontFamily: 'HindSiliguri', fontSize: 12, fontWeight: FontWeight.w300, color: Colors.black54),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              const DotWidget2(),
                                              RichText(
                                                text: TextSpan(
                                                  text: 'Phone : ',
                                                  style: const TextStyle(
                                                      fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w600, color: Color(0xFF404144)),
                                                  children: <TextSpan>[
                                                    TextSpan(
                                                      text: model.currentUser?.phone ?? "",
                                                      style: const TextStyle(
                                                          fontFamily: 'HindSiliguri', fontSize: 12, fontWeight: FontWeight.w300, color: Colors.black54),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          margin: const EdgeInsets.only(left: 3, right: 3),
                                          width: 1,
                                          height: 80,
                                          color: Colors.black38,
                                        ),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              RichText(
                                                text: TextSpan(
                                                  text: 'Requested user : ',
                                                  style: const TextStyle(
                                                      fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w600, color: Color(0xFF404144)),
                                                  children: <TextSpan>[
                                                    TextSpan(
                                                      text: model.requestedUser?.name ?? "",
                                                      style: const TextStyle(
                                                          fontFamily: 'HindSiliguri', fontSize: 12, fontWeight: FontWeight.w300, color: Colors.black54),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              const DotWidget2(),
                                              RichText(
                                                text: TextSpan(
                                                  text: 'Phone : ',
                                                  style: const TextStyle(
                                                      fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w600, color: Color(0xFF404144)),
                                                  children: <TextSpan>[
                                                    TextSpan(
                                                      text: model.requestedUser?.phone ?? "",
                                                      style: const TextStyle(
                                                          fontFamily: 'HindSiliguri', fontSize: 12, fontWeight: FontWeight.w300, color: Colors.black54),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Visibility(
                                    visible: controller.type.value == "approve",
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        const Text(
                                          "Current User",
                                          style: TextStyle(fontSize: 14, fontFamily: 'muli', color: Colors.black, fontWeight: FontWeight.bold),
                                        ),
                                        const Text("- - - - - - - - - - - - - - - -"),
                                        Text(
                                          'Rent User : ${model.currentUser?.name ?? ""}',
                                          maxLines: 2,
                                          style: const TextStyle(
                                              fontFamily: 'HindSiliguri', fontSize: 14, fontWeight: FontWeight.w300, color: Colors.black54),
                                          textAlign: TextAlign.justify,
                                          softWrap: true,
                                        ),
                                        const DotWidget2(),
                                        Text(
                                          'Phone :${model.currentUser?.phone ?? ""} ',
                                          style: const TextStyle(fontFamily: 'Muli', fontSize: 14, fontWeight: FontWeight.w300, color: Colors.black54),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(10.0),
                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(colors: [Colors.white, Color(0xffE7E2F9)]),
                                          borderRadius: BorderRadius.circular(8),
                                          border: Border.all(width: 0.5, color: const Color(0xffE7E7EF)),
                                        ),
                                        child: Column(
                                          children: [
                                            const Text(
                                              'Request Date:',
                                              style: TextStyle(fontFamily: 'Muli', fontSize: 12, fontWeight: FontWeight.w400, color: Colors.black54),
                                            ),
                                            Text(
                                              '${model.transferDate} ',
                                              style:
                                                  const TextStyle(fontFamily: 'HindSiliguri', fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.all(10.0),
                                        decoration: BoxDecoration(
                                          color: model.status == "Pending" ? Colors.red : Colors.green,
                                          // gradient:
                                          //     const LinearGradient(colors: [
                                          //         Color(0xFFFC3434),
                                          //         Color(0xFFC81E26),
                                          //       ])
                                          //     ,
                                          borderRadius: BorderRadius.circular(8),
                                          border: Border.all(width: 0.5, color: const Color(0xffE7E7EF)),
                                        ),
                                        child: Text(
                                          'Status : ${model.status}',
                                          style: const TextStyle(fontFamily: 'Muli', fontSize: 12, fontWeight: FontWeight.w400, color: Colors.white),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Visibility(
                                          visible: controller.type.value == "one_to_one",
                                          child: Helpers.TopRightButton(
                                              title: "Request Payment",
                                              onClick: () {
                                                Get.to(() => PaymentRequest(
                                                      handoverModel: model,
                                                    ));
                                              })),
                                      Visibility(
                                        visible: controller.type.value == "warish-transfer-list",
                                        child: Helpers.TopRightButton(
                                            title: "Request pdf",
                                            onClick: () async {
                                              EasyLoading.show(dismissOnTap: false);
                                              var path = await HandoverShopProvider().downloadFile(id: model.id!, name: "request_pdf");
                                              EasyLoading.dismiss();
                                              print(path);
                                              if (path != " ") {
                                                if (!context.mounted) return;
                                                showDialog(
                                                    context: context,
                                                    builder: (context) {
                                                      return CupertinoAlertDialog(
                                                        title: const Align(
                                                            alignment: Alignment.center,
                                                            child: Icon(
                                                              Icons.download_done,
                                                              color: Colors.green,
                                                              size: 50,
                                                            )),
                                                        content: const Padding(
                                                          padding: EdgeInsets.symmetric(vertical: 8.0),
                                                          child: Text('Your file was ready? can you open this?'),
                                                        ),
                                                        actions: <CupertinoDialogAction>[
                                                          CupertinoDialogAction(
                                                            isDestructiveAction: true,
                                                            onPressed: () {
                                                              Navigator.of(context).pop();
                                                            },
                                                            child: const Text('No'),
                                                          ),
                                                          CupertinoDialogAction(
                                                            textStyle: const TextStyle(color: Colors.black),
                                                            onPressed: () {
                                                              Navigator.pop(context);
                                                              OpenFile.open(path);
                                                            },
                                                            child: const Text('Yes'),
                                                          ),
                                                        ],
                                                      );
                                                    });
                                              } else {
                                                EasyLoading.showError(
                                                  "File not download",
                                                  duration: const Duration(seconds: 5),
                                                );
                                              }
                                            },
                                            btnGradient: const LinearGradient(colors: [
                                              Color(0xff19633B),
                                              Color(0xff20BF55),
                                            ])),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.all(10.0),
                              width: double.maxFinite,
                              decoration: BoxDecoration(
                                color: index % 2 != 0 ? Colors.white : const Color(0xffDEDDFF),
                                //color: Colors.white,
                                borderRadius: const BorderRadius.only(topLeft: Radius.circular(12),topRight: Radius.circular(12)),
                                boxShadow: [Helpers.customBoxShadow()],
                                border: Border.all(width: 0.3, color: Colors.pinkAccent),
                              ),
                              child:   const Text(
                                "Shop Details : ",
                                style: TextStyle(fontSize: 16, fontFamily: 'muli', color: Colors.black, fontWeight: FontWeight.bold),
                              ),
                            )
                          ],
                        ),
                      );
                    }),
      ),
    );
  }
}
