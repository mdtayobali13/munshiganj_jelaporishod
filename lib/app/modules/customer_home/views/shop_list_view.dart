import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:market_app/app/modules/customer_home/controllers/customer_home_controller.dart';
import 'package:market_app/app/modules/customer_home/views/handover_shop_view.dart';

import '../../../data/custom_button.dart';
import '../../../data/helpers.dart';
import '../../../global_widget/dotWidget.dart';
import 'monthly_rents.dart';

class MyShopListView extends StatefulWidget {
  const MyShopListView({Key? key}) : super(key: key);

  @override
  State<MyShopListView> createState() => _MyShopListViewState();
}

class _MyShopListViewState extends State<MyShopListView> {
  late final CustomerHomeController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.isRegistered<CustomerHomeController>()
        ? Get.find<CustomerHomeController>()
        : Get.put(CustomerHomeController());
    WidgetsBinding.instance.addPostFrameCallback((_) async => await controller.getUserShopList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
            )),
        title: const Text(
          "My All Shop",
          style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 22, fontWeight: FontWeight.w400, color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Obx(
        () => controller.isShopLoading.value
            ? Center(child: LoadingAnimationWidget.staggeredDotsWave(color: const Color(0xff19633B), size: 50))
            : RefreshIndicator(
                displacement: 80,
                backgroundColor: Colors.yellow,
                color: Colors.red,
                strokeWidth: 3,
                triggerMode: RefreshIndicatorTriggerMode.onEdge,
                onRefresh: () async {
                  controller.getUserShopList();
                },
                child: ListView.builder(
                    itemCount: controller.myShopList.length,
                    scrollDirection: Axis.vertical,
                    physics: const ClampingScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      final model = controller.myShopList[index];
                      return Padding(
                        padding: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
                        child: Container(
                          padding: const EdgeInsets.all(10.0),
                          decoration: BoxDecoration(
                            color: index % 2 != 0 ? Colors.white : const Color(0xffDEDDFF),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [Helpers.customBoxShadow()],
                            border: Border.all(width: 0.3, color: Colors.pinkAccent),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Shop Name : ${model.shopName ?? ""}',
                                style: const TextStyle(
                                    fontFamily: 'HindSiliguri',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black54),
                                textAlign: TextAlign.justify,
                                softWrap: true,
                              ),
                              const DotWidget(),
                              Text(
                                'Shop No : ${model.shopNumber ?? ""}',
                                style: const TextStyle(
                                    fontFamily: 'HindSiliguri',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black54),
                                textAlign: TextAlign.justify,
                                softWrap: true,
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Text(
                                'Rent : ${model.rent ?? "0"} Tk',
                                style: const TextStyle(
                                    fontFamily: 'Muli',
                                    fontSize: 18,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black54),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Text(
                                'Market Name : ${model.marketName ?? ""}',
                                style: const TextStyle(
                                    fontFamily: 'Muli',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black54),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Text(
                                'Market Address : ${model.marketAddress ?? ""}',
                                style: const TextStyle(
                                    fontFamily: 'Muli',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black54),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  RoundedButtonWidget(
                                    width: Get.width * 0.29197,
                                    buttonText: 'Rent Details',
                                    bgColors: const Color(0xffff8000),
                                    onPressed: () => Get.to(
                                        () => MonthlyRents(
                                              myShopModel: model,
                                            ),
                                        transition: Transition.leftToRight,
                                        curve: Curves.fastOutSlowIn,
                                        duration: const Duration(milliseconds: 360)),
                                    txtColor: Colors.white,
                                  ),
                                  RoundedButtonWidget(
                                    width: Get.width * 0.29197,
                                    buttonText: 'Handover Shop',
                                    bgColors: const Color(0xff80800f),
                                    onPressed: () => Get.to(
                                        () => HandoverShopView(
                                              shopModelId: model.id!,
                                            ),
                                        transition: Transition.leftToRight,
                                        curve: Curves.fastOutSlowIn,
                                        duration: const Duration(milliseconds: 360)),
                                    txtColor: Colors.white,
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
              ),
      ),
    );
  }
}
