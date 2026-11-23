import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:market_app/app/modules/customer_home/controllers/customer_home_controller.dart';
import '../../../data/custom_button.dart';
import 'monthly_rents.dart';

class ShopDetails extends StatefulWidget {
  const ShopDetails({Key? key}) : super(key: key);

  @override
  State<ShopDetails> createState() => _ShopDetailsState();
}

class _ShopDetailsState extends State<ShopDetails> {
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
        title: const Text('Shop Details'),
        centerTitle: true,
        leading: IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(
              Icons.arrow_back_ios,
              color: Colors.black,
            )),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
        child: Obx(
          () => controller.isLoading.value
              ? const LinearProgressIndicator(
                  color: Colors.red,
                )
              : controller.shopDetails.status == null
                  ? const Center(
                      child: Text("No Data found"),
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          children: [
                            const Text(
                              'Shop Name : ',
                              style: TextStyle(
                                  fontFamily: 'Muli', fontSize: 18, fontWeight: FontWeight.w800, color: Colors.black),
                              textAlign: TextAlign.justify,
                              softWrap: true,
                            ),
                            Text(
                              controller.shopDetails.shop!.shopName ?? "",
                              maxLines: 1,
                              style: const TextStyle(
                                  fontFamily: 'Muli', fontSize: 16, fontWeight: FontWeight.w400, color: Colors.black54),
                              textAlign: TextAlign.justify,
                              softWrap: true,
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Row(
                          children: [
                            const Text(
                              'Shop No : ',
                              style: TextStyle(
                                  fontFamily: 'Muli', fontSize: 18, fontWeight: FontWeight.w800, color: Colors.black),
                              textAlign: TextAlign.justify,
                              softWrap: true,
                            ),
                            Text(
                              controller.shopDetails.shop!.shopNumber ?? "",
                              maxLines: 1,
                              style: const TextStyle(
                                  fontFamily: 'Muli', fontSize: 16, fontWeight: FontWeight.w400, color: Colors.black54),
                              textAlign: TextAlign.justify,
                              softWrap: true,
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          children: [
                            const Text(
                              'Rent : ',
                              style: TextStyle(
                                  fontFamily: 'Muli', fontSize: 18, fontWeight: FontWeight.w800, color: Colors.black),
                            ),
                            Text(
                              controller.shopDetails.shop!.rentAmount.toString(),
                              maxLines: 1,
                              style: const TextStyle(
                                  fontFamily: 'Muli', fontSize: 16, fontWeight: FontWeight.w400, color: Colors.black54),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        const Text(
                          'Market Name :',
                          style: TextStyle(
                              fontFamily: 'Muli', fontSize: 16, fontWeight: FontWeight.w800, color: Colors.black),
                        ),
                        Text(
                          controller.shopDetails.shop!.marketName.toString(),
                          style: const TextStyle(
                              fontFamily: 'Muli', fontSize: 16, fontWeight: FontWeight.w400, color: Colors.black54),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        const Text(
                          'Market Address :',
                          style: TextStyle(
                              fontFamily: 'Muli', fontSize: 20, fontWeight: FontWeight.w800, color: Colors.black),
                        ),
                        Text(
                          controller.shopDetails.shop!.marketAddress.toString(),
                          style: const TextStyle(
                              fontFamily: 'Muli', fontSize: 16, fontWeight: FontWeight.w400, color: Colors.black54),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        Text(
                          "Shop Floor No: ${controller.shopDetails.shop!.shopFloor.toString()}",
                          style: const TextStyle(
                              fontFamily: 'Muli', fontSize: 16, fontWeight: FontWeight.w400, color: Colors.black54),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Align(
                          alignment: Alignment.center,
                          child: RoundedButtonWidget(
                            // width: 150.w,
                            width: Get.width * 0.36496,
                            buttonText: 'Shop Rent Details',
                            bgColors: const Color(0xffff8000),
                            onPressed: () {
                              Get.to(() => const MonthlyRents(),
                                  transition: Transition.leftToRight,
                                  curve: Curves.fastOutSlowIn,
                                  duration: const Duration(milliseconds: 360));
                            },
                            txtColor: Colors.white,
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Align(
                          alignment: Alignment.center,
                          child: RoundedButtonWidget(
                            width: Get.width * 0.36496,
                            buttonText: 'Handover Pending',
                            bgColors: const Color(0xff80800f),
                            onPressed: () {},
                            txtColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
        ),
      ),
    );
  }
}
