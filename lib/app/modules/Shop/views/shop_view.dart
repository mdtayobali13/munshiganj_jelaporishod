import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:market_app/app/data/custom_button.dart';
import 'package:market_app/app/data/helpers.dart';
import 'package:market_app/app/modules/Shop/views/edit_shop_view.dart';
import 'package:market_app/app/modules/Shop/views/new_shop_view.dart';

import '../../../global_widget/dotWidget.dart';
import '../controllers/shop_controller.dart';

class ShopView extends GetView<ShopController> {
  const ShopView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Shops'),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(onPressed: () => Get.back(), icon: const Icon(Icons.arrow_back_ios)),
        //backgroundColor: Colors.white,
        actions: [
          Helpers.TopRightButton(
              onClick: () => Get.to(
                    () => const NewShopView(),
                    transition: Transition.leftToRight,
                    duration: const Duration(milliseconds: 360),
                    curve: Curves.easeInOut,
                  ),
              title: "Add Shop"),
          Text("  ")
        ],
      ),
      body: Obx(
        () => controller.isLoading.value
            ? Center(child: LoadingAnimationWidget.halfTriangleDot(color: Colors.pinkAccent, size: 50))
            : controller.allShopList.isEmpty
                ? const Center(
                    child: Text('No shop in this markets'),
                  )
                : SingleChildScrollView(
                    physics: const ClampingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 30),
                        ListView.builder(
                            itemCount: controller.allShopList.length,
                            scrollDirection: Axis.vertical,
                            physics: const ClampingScrollPhysics(),
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              final model = controller.allShopList.reversed.elementAt(index);
                              return Padding(
                                padding: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
                                child: Container(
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
                                      RichText(
                                        text: TextSpan(
                                          text: 'Shop Name : ',
                                          style: const TextStyle(
                                              fontSize: 16,
                                              fontFamily: 'muli',
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF404144)),
                                          children: <TextSpan>[
                                            TextSpan(
                                              text: model.shopName ?? "",
                                              style: const TextStyle(
                                                  fontFamily: 'HindSiliguri',
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w300,
                                                  color: Colors.black54),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const DotWidget(),
                                      RichText(
                                        text: TextSpan(
                                          text: 'Market name : ',
                                          style: const TextStyle(
                                              fontSize: 16,
                                              fontFamily: 'muli',
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF404144)),
                                          children: <TextSpan>[
                                            TextSpan(
                                              text: model.marketName ?? "",
                                              style: const TextStyle(
                                                  fontFamily: 'HindSiliguri',
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w300,
                                                  color: Colors.black54),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const DotWidget(),
                                      RichText(
                                        text: TextSpan(
                                          text: 'Shop number : ',
                                          style: const TextStyle(
                                              fontSize: 16,
                                              fontFamily: 'muli',
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF404144)),
                                          children: <TextSpan>[
                                            TextSpan(
                                              text: '${model.shopNumber ?? "0"} ',
                                              style: const TextStyle(
                                                  fontFamily: 'HindSiliguri',
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w300,
                                                  color: Colors.black54),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const DotWidget(),
                                      RichText(
                                        text: TextSpan(
                                          text: 'Advance : ',
                                          style: const TextStyle(
                                              fontSize: 16,
                                              fontFamily: 'muli',
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF404144)),
                                          children: <TextSpan>[
                                            TextSpan(
                                              text: ' ${model.rentUser?.shopAdvance ?? "0"}',
                                              style: const TextStyle(
                                                  fontFamily: 'HindSiliguri',
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w300,
                                                  color: Colors.black54),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const DotWidget(),
                                      RichText(
                                        text: TextSpan(
                                          text: 'Shop Description : ',
                                          style: const TextStyle(
                                              fontSize: 16,
                                              fontFamily: 'muli',
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF404144)),
                                          children: <TextSpan>[
                                            TextSpan(
                                              text: model.description ?? "",
                                              style: const TextStyle(
                                                  fontFamily: 'HindSiliguri',
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w300,
                                                  color: Colors.black54),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const DotWidget(),
                                      RichText(
                                        text: TextSpan(
                                          text: 'Market Address : ',
                                          style: const TextStyle(
                                              fontSize: 16,
                                              fontFamily: 'muli',
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF404144)),
                                          children: <TextSpan>[
                                            TextSpan(
                                              text: model.marketAddress ?? "",
                                              style: const TextStyle(
                                                  fontFamily: 'HindSiliguri',
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w300,
                                                  color: Colors.black54),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const DotWidget(),
                                      const Text(
                                        'Rent : ',
                                        style: TextStyle(
                                            fontFamily: 'Muli',
                                            fontSize: 20,
                                            fontWeight: FontWeight.w400,
                                            color: Colors.black),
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
                                              borderRadius: BorderRadius.circular(6),
                                              border: Border.all(width: 0.5, color: Colors.pink),
                                            ),
                                            child: RichText(
                                              text: TextSpan(
                                                text: 'Type : ',
                                                style: const TextStyle(
                                                    fontSize: 16,
                                                    fontFamily: 'muli',
                                                    fontWeight: FontWeight.w600,
                                                    color: Color(0xFF404144)),
                                                children: <TextSpan>[
                                                  TextSpan(
                                                    text: model.rentType ?? "",
                                                    style: const TextStyle(
                                                        fontFamily: 'HindSiliguri',
                                                        fontSize: 14,
                                                        fontWeight: FontWeight.w300,
                                                        color: Colors.black54),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Container(
                                            padding: const EdgeInsets.all(10.0),
                                            decoration: BoxDecoration(
                                              gradient: const LinearGradient(colors: [
                                                Color(0xFFFC3434),
                                                Color(0xFFC81E26),
                                              ]),
                                              borderRadius: BorderRadius.circular(6),
                                              border: Border.all(width: 0.5, color: Colors.pink),
                                            ),
                                            child: RichText(
                                              text: TextSpan(
                                                text: 'Amount : ',
                                                style: const TextStyle(
                                                    fontSize: 16,
                                                    fontFamily: 'muli',
                                                    fontWeight: FontWeight.w600,
                                                    color: Colors.white),
                                                children: <TextSpan>[
                                                  TextSpan(
                                                    text: ' ${model.rentUser?.rentAmount ?? "0"}TK',
                                                    style: const TextStyle(
                                                        fontFamily: 'HindSiliguri',
                                                        fontSize: 14,
                                                        fontWeight: FontWeight.w300,
                                                        color: Colors.white),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 15,
                                      ),
                                      Align(
                                        alignment: Alignment.center,
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            RoundedButtonWidget(
                                              width: Get.width * 0.3333,
                                              height: 40,
                                              buttonText: 'Update rent',
                                              bgColors: const Color(0xff10bfb8),
                                              onPressed: () => updateRent(

                                                  model.id!,
                                                  model.shopName.toString(),
                                                  "${model.rentUser?.rentUserId ?? ""}",
                                                  "${model.rentUser?.rentAmount}"),
                                              txtColor: Colors.white,
                                            ),
                                            RoundedButtonWidget(
                                              width: Get.width * 0.3333,
                                              height: 40,
                                              buttonText: 'Edit Shop',
                                              bgColors: const Color(0xff20BF55),
                                              onPressed: () async {
                                                Get.to(() => EditShopView(shopModel: model),
                                                    transition: Transition.leftToRight,
                                                    curve: Curves.fastOutSlowIn,
                                                    duration: const Duration(milliseconds: 360));
                                              },
                                              txtColor: Colors.white,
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
                              );
                            }),
                      ],
                    ),
                  ),
      ),
    );
  }

  Future<void> updateRent(int id, String shoNumber, String userName, String preRent) async {
    print(id);

    showDialog(
      context: Get.context!,
      barrierDismissible: true,
      builder: (context) {
        final shopIDController = TextEditingController(text: shoNumber);
        final userNameController = TextEditingController(text: userName);
        final preRentAmountController = TextEditingController(text: preRent.toString());
        final newRentAmountController = TextEditingController();
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          content: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const Text(
                "Update rent amount",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, fontFamily: "Lexen"),
              ),
              const SizedBox(
                height: 34,
              ),
              TextField(
                textInputAction: TextInputAction.next,
                controller: shopIDController,
                enabled: false,
                keyboardType: TextInputType.text,
                decoration: const InputDecoration(
                    labelText: "Shop No", border: OutlineInputBorder(), labelStyle: TextStyle(color: Colors.grey)),
              ),
              const SizedBox(
                height: 16,
              ),
              TextField(
                textInputAction: TextInputAction.next,
                controller: userNameController,
                enabled: false,
                keyboardType: TextInputType.text,
                decoration: const InputDecoration(
                    labelText: "Rent User", border: OutlineInputBorder(), labelStyle: TextStyle(color: Colors.grey)),
              ),
              const SizedBox(
                height: 16,
              ),
              TextField(
                textInputAction: TextInputAction.next,
                controller: preRentAmountController,
                enabled: false,
                decoration: const InputDecoration(
                    labelText: "Previous Rent",
                    border: OutlineInputBorder(),
                    labelStyle: TextStyle(color: Colors.grey)),
              ),
              const SizedBox(
                height: 16,
              ),
              TextField(
                textInputAction: TextInputAction.done,
                controller: newRentAmountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                    labelText: "New Rent",
                    border: OutlineInputBorder(),
                    enabledBorder: OutlineInputBorder(),
                    labelStyle: TextStyle(color: Colors.grey)),
              ),
              const SizedBox(
                height: 16,
              ),
              ElevatedButton(
                onPressed: () =>controller.updateShopRent( id,newRentAmountController.text.trim()),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.black87,
                  // backgroundColor: pri,
                  minimumSize: Size(Get.width, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6.0),
                  ),
                ),
                child: const Text(
                  "Update",
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(
                height: 30,
              ),
            ],
          ),
        );
      },
    );
  }
}
