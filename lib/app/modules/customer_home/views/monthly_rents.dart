import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:market_app/app/modules/customer_home/views/pay_now_view.dart';
import '../../../data/helpers.dart';
import '../../../data/models/my_shop_models.dart';
import '../controllers/customer_home_controller.dart';
import 'invoice_screen.dart';

class MonthlyRents extends StatefulWidget {
  const MonthlyRents({super.key, this.myShopModel});
  final MyShopModel? myShopModel;

  @override
  State<MonthlyRents> createState() => _MonthlyRentsState();
}

class _MonthlyRentsState extends State<MonthlyRents> {
  late final CustomerHomeController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.isRegistered<CustomerHomeController>()
        ? Get.find<CustomerHomeController>()
        : Get.put(CustomerHomeController());
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (widget.myShopModel == null) {
        Get.back();
        return;
      }

      await Future.wait([
        controller.getShopAdvanceDetails(widget.myShopModel!.shopId!),
        controller.getShopDetailsData(widget.myShopModel!.shopId!)
      ]);
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
          body: Obx(
        () => controller.isShopDetailsLoading.value
            ? Center(child: LoadingAnimationWidget.staggeredDotsWave(color: const Color(0xff19633B), size: 50))
            : NestedScrollView(
                headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
                  return <Widget>[
                    SliverAppBar(
                      centerTitle: true,
                      pinned: true,
                      floating: true,
                      title: const Text('Monthly Rents'),
                      leading: IconButton(onPressed: () => Get.back(), icon: const Icon(Icons.arrow_back_ios)),
                      bottom: TabBar(
                        tabAlignment: TabAlignment.fill,
                        isScrollable: false,
                        padding: const EdgeInsets.only(left: 5, right: 5),
                        labelColor: Colors.white,
                        dividerColor: Colors.transparent,
                        indicatorColor: Colors.transparent,
                        indicatorPadding: EdgeInsets.zero,
                        indicatorWeight: 0,
                        indicator: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            shape: BoxShape.rectangle,
                            border: const Border(bottom: BorderSide.none),
                            color: Colors.pinkAccent),
                        labelStyle: const TextStyle(
                            fontFamily: 'Muli', fontWeight: FontWeight.w500, fontSize: 16, color: Color(0xFF3E3E53)),
                        indicatorSize: TabBarIndicatorSize.tab,
                        //indicatorWeight: 20.0,
                        physics: const BouncingScrollPhysics(),
                        onTap: (int a) {
                          print(a);
                        },

                        tabs: const [
                          // Product Info
                          Tab(
                            height: 35,
                            child: Text(
                              "Due List",
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                          ),

                          Tab(
                            height: 35,
                            child: Text(
                              "Pending List",
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                          ),
                          // Reviews
                          Tab(
                            height: 35,
                            child: Text(
                              "Paid List",
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                          ),
                          Tab(
                            height: 35,
                            child: Text(
                              "Advance Payment",
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ];
                },
                body: TabBarView(
                  children: [
                    Stack(
                      children: [
                        SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.only(
                              left: 5,
                              right: 5,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  children: [
                                    const Text(
                                      'Shop Number : ',
                                      style: TextStyle(
                                          fontFamily: 'Muli',
                                          fontSize: 18,
                                          fontWeight: FontWeight.w800,
                                          color: Colors.black),
                                      textAlign: TextAlign.justify,
                                      softWrap: true,
                                    ),
                                    Text(
                                      controller.shopDetails.shop?.shopNumber ?? "",
                                      maxLines: 1,
                                      style: const TextStyle(
                                          fontFamily: 'Muli',
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.black54),
                                      textAlign: TextAlign.justify,
                                      softWrap: true,
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 5,
                                ),
                                Text(
                                  'Market Name: ${controller.shopDetails.shop?.marketName}',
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
                                  'Market Name: ${controller.shopDetails.shop?.marketAddress}',
                                  style: const TextStyle(
                                      fontFamily: 'Muli',
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.black54),
                                ),
                                const SizedBox(
                                  height: 15,
                                ),
                                Container(
                                  padding: const EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                    color: Colors.black12,
                                    borderRadius: BorderRadius.circular(5),
                                    border: Border.all(width: 0.5, color: const Color(0xffE7E7EF)),
                                  ),
                                  child: const Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text('Select'),
                                      Text('Month'),
                                      Text('Year'),
                                      Text('Rent(TK)'),
                                      Text('It(TK)'),
                                      Text('Vat(TK)'),
                                      Text('Status'),
                                    ],
                                  ),
                                ),
                                ListView.builder(
                                    itemCount: controller.dueRentList.length,
                                    scrollDirection: Axis.vertical,
                                    physics: const ClampingScrollPhysics(),
                                    shrinkWrap: true,
                                    itemBuilder: (context, index) {
                                      final model = controller.dueRentList[index];
                                      return Padding(
                                        padding: const EdgeInsets.all(5),
                                        child: Container(
                                          padding: const EdgeInsets.only(left: 5, top: 10, bottom: 10, right: 5),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(12),
                                            border: Border.all(width: 0.5, color: const Color(0xffE7E7EF)),
                                          ),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              SizedBox(
                                                height: 20,
                                                width: 20,
                                                child: Obx(() => Checkbox(
                                                      materialTapTargetSize: MaterialTapTargetSize.padded,
                                                      value: controller.dueRentCheckList[index],
                                                      onChanged: (bool? value) => controller.selectRange(index),
                                                    )),
                                              ),
                                              Text(
                                                model.rentMonth ?? "",
                                                style: const TextStyle(
                                                    fontSize: 14,
                                                    fontFamily: 'HindSiliguri',
                                                    fontWeight: FontWeight.w500),
                                              ),
                                              Text(
                                                model.rentYear ?? "",
                                                style: const TextStyle(
                                                    fontFamily: 'HindSiliguri',
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w400,
                                                    color: Colors.black54),
                                                textAlign: TextAlign.justify,
                                                softWrap: true,
                                              ),
                                              Text(
                                                '${model.amount} Tk',
                                                style: const TextStyle(
                                                    fontFamily: 'HindSiliguri',
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w400,
                                                    color: Colors.black54),
                                                textAlign: TextAlign.justify,
                                                softWrap: true,
                                              ),
                                              Text(
                                                '${(model.amount! * controller.itCharge).toStringAsFixed(2)}Tk',
                                                style: const TextStyle(
                                                    fontFamily: 'Muli',
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w400,
                                                    color: Colors.black54),
                                              ),
                                              Text(
                                                '${(model.amount! * controller.vatCharge).toStringAsFixed(2)}Tk',
                                                style: const TextStyle(
                                                    fontFamily: 'Muli',
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w400,
                                                    color: Colors.black54),
                                              ),
                                              Text(
                                                model.status ?? "",
                                                style: const TextStyle(
                                                    fontFamily: 'Muli',
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w400,
                                                    color: Colors.black54),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    }),
                                const SizedBox(height: 100),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: Container(
                            width: double.maxFinite,
                            color: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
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
                                ElevatedButton(
                                  onPressed: () {
                                    if (controller.dueSelectRentList.isEmpty) {
                                      Helpers.showMessage(title: "Error", message: "Please select month", duration: 3);
                                      return;
                                    }
                                    controller.calculateChargeAndTax();
                                    Get.to(() => const PayNowRents(),
                                        transition: Transition.leftToRight,
                                        curve: Curves.fastOutSlowIn,
                                        duration: const Duration(milliseconds: 360));
                                  },
                                  child: const Text(
                                    'Pay now',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white,
                                        fontFamily: 'muli'),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                    SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: 5,
                          right: 5,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                const Text(
                                  'Shop Number : ',
                                  style: TextStyle(
                                      fontFamily: 'Muli',
                                      fontSize: 18,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.black),
                                  textAlign: TextAlign.justify,
                                  softWrap: true,
                                ),
                                Text(
                                  controller.shopDetails.shop?.shopNumber ?? "",
                                  maxLines: 1,
                                  style: const TextStyle(
                                      fontFamily: 'Muli',
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.black54),
                                  textAlign: TextAlign.justify,
                                  softWrap: true,
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            Text(
                              'Market Name: ${controller.shopDetails.shop?.marketName}',
                              style: const TextStyle(
                                  fontFamily: 'Muli', fontSize: 16, fontWeight: FontWeight.w400, color: Colors.black54),
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            Text(
                              'Market Name: ${controller.shopDetails.shop?.marketAddress}',
                              style: const TextStyle(
                                  fontFamily: 'Muli', fontSize: 16, fontWeight: FontWeight.w400, color: Colors.black54),
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            Container(
                              padding: const EdgeInsets.all(5),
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
                                  Text('Year'),
                                  Text('Rent(TK)'),
                                  Text('It(TK)'),
                                  Text('Vat(TK)'),
                                  Text('Status'),
                                ],
                              ),
                            ),
                            ListView.builder(
                                itemCount: controller.pendingRentList.length,
                                scrollDirection: Axis.vertical,
                                physics: const ClampingScrollPhysics(),
                                shrinkWrap: true,
                                itemBuilder: (context, index) {
                                  final model = controller.pendingRentList[index];
                                  return Padding(
                                    padding: const EdgeInsets.all(
                                      5,
                                    ),
                                    child: Container(
                                      padding: const EdgeInsets.only(left: 5, top: 10, bottom: 10, right: 5),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(width: 0.5, color: const Color(0xffE7E7EF)),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            model.rentMonth ?? "",
                                            style: const TextStyle(
                                                fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.w500),
                                          ),
                                          Text(
                                            model.rentYear ?? "",
                                            style: const TextStyle(
                                                fontFamily: 'HindSiliguri',
                                                fontSize: 16,
                                                fontWeight: FontWeight.w400,
                                                color: Colors.black54),
                                            textAlign: TextAlign.justify,
                                            softWrap: true,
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
                                          Text(
                                            '${model.itCharge}Tk',
                                            style: const TextStyle(
                                                fontFamily: 'Muli',
                                                fontSize: 18,
                                                fontWeight: FontWeight.w400,
                                                color: Colors.black54),
                                          ),
                                          Text(
                                            '${model.vatAmount} TK',
                                            style: const TextStyle(
                                                fontFamily: 'Muli',
                                                fontSize: 16,
                                                fontWeight: FontWeight.w400,
                                                color: Colors.black54),
                                          ),
                                          Text(
                                            model.status ?? "",
                                            style: const TextStyle(
                                                fontFamily: 'Muli',
                                                fontSize: 16,
                                                fontWeight: FontWeight.w400,
                                                color: Colors.black54),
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
                    SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: 5,
                          right: 5,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                const Text(
                                  'Shop Number : ',
                                  style: TextStyle(
                                      fontFamily: 'Muli',
                                      fontSize: 18,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.black),
                                  textAlign: TextAlign.justify,
                                  softWrap: true,
                                ),
                                Text(
                                  controller.shopDetails.shop?.shopNumber ?? "",
                                  maxLines: 1,
                                  style: const TextStyle(
                                      fontFamily: 'Muli',
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.black54),
                                  textAlign: TextAlign.justify,
                                  softWrap: true,
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            Text(
                              'Market Name: ${controller.shopDetails.shop?.marketName}',
                              style: const TextStyle(
                                  fontFamily: 'Muli', fontSize: 16, fontWeight: FontWeight.w400, color: Colors.black54),
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            Text(
                              'Market Name: ${controller.shopDetails.shop?.marketAddress}',
                              style: const TextStyle(
                                  fontFamily: 'Muli', fontSize: 16, fontWeight: FontWeight.w400, color: Colors.black54),
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            Container(
                              padding: const EdgeInsets.all(5),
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
                                  Text('Year'),
                                  Text('Rent(TK)'),
                                  Text('It(TK)'),
                                  Text('Vat(TK)'),
                                  Text('Status'),
                                  Text('Action'),
                                ],
                              ),
                            ),
                            ListView.builder(
                                itemCount: controller.paidRentList.length,
                                scrollDirection: Axis.vertical,
                                physics: const ClampingScrollPhysics(),
                                shrinkWrap: true,
                                itemBuilder: (context, index) {
                                  final model = controller.paidRentList[index];
                                  return Padding(
                                    padding: const EdgeInsets.all(
                                      5,
                                    ),
                                    child: Container(
                                      padding: const EdgeInsets.only(left: 5, top: 10, bottom: 10, right: 5),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(width: 0.5, color: const Color(0xffE7E7EF)),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            model.rentMonth ?? "",
                                            style: const TextStyle(
                                                fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.w500),
                                          ),
                                          Text(
                                            model.rentYear ?? "",
                                            style: const TextStyle(
                                                fontFamily: 'HindSiliguri',
                                                fontSize: 16,
                                                fontWeight: FontWeight.w400,
                                                color: Colors.black54),
                                            textAlign: TextAlign.justify,
                                            softWrap: true,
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
                                          Text(
                                            '${model.itCharge}Tk',
                                            style: const TextStyle(
                                                fontFamily: 'Muli',
                                                fontSize: 18,
                                                fontWeight: FontWeight.w400,
                                                color: Colors.black54),
                                          ),
                                          Text(
                                            '${model.vatAmount} TK',
                                            style: const TextStyle(
                                                fontFamily: 'Muli',
                                                fontSize: 16,
                                                fontWeight: FontWeight.w400,
                                                color: Colors.black54),
                                          ),
                                          Text(
                                            model.status ?? "",
                                            style: const TextStyle(
                                                fontFamily: 'Muli',
                                                fontSize: 16,
                                                fontWeight: FontWeight.w400,
                                                color: Colors.black54),
                                          ),
                                          TextButton(
                                              onPressed: () {
                                                Get.to(() => InvoiceScreen(id: model.id.toString()),
                                                    transition: Transition.leftToRight,
                                                    curve: Curves.fastOutSlowIn,
                                                    duration: const Duration(milliseconds: 360));
                                              },
                                              style: TextButton.styleFrom(
                                                  padding: EdgeInsets.zero,
                                                  visualDensity: const VisualDensity(horizontal: -4, vertical: -4)),
                                              child: const Text("Pdf"))
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                          ],
                        ),
                      ),
                    ),
                    controller.dueRentList.isEmpty
                        ? RefreshIndicator(
                            onRefresh: () async => Future.wait([
                              controller.getShopAdvanceDetails(widget.myShopModel!.shopId!),
                              controller.getShopDetailsData(widget.myShopModel!.shopId!)
                            ]),
                            child: SingleChildScrollView(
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
                                                    style: const TextStyle(
                                                        fontFamily: 'HindSiliguri',
                                                        fontSize: 12,
                                                        fontWeight: FontWeight.w300),
                                                  ),
                                                  Text(
                                                    'Account No:${controller.advancePaymentData.setting?.bankDraftNo ?? ""}',
                                                    style: const TextStyle(
                                                        fontFamily: 'HindSiliguri',
                                                        fontSize: 12,
                                                        fontWeight: FontWeight.w300),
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
                                                        fontFamily: 'HindSiliguri',
                                                        fontSize: 12,
                                                        fontWeight: FontWeight.w300),
                                                  ),
                                                  Text(
                                                    'Nagad No: ${controller.advancePaymentData.setting?.nagadNo ?? ""}',
                                                    style: const TextStyle(
                                                        fontFamily: 'HindSiliguri',
                                                        fontSize: 12,
                                                        fontWeight: FontWeight.w300),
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
                                                border: Border.all(color: Colors.black),
                                                borderRadius: BorderRadius.circular(5)),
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
                                  SizedBox(
                                    height: 50,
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
                                                text: widget.myShopModel?.shopNumber ?? "",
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
                                                text: widget.myShopModel?.marketName ?? "",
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
                                                text: widget.myShopModel?.marketAddress ?? "",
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
                                        const Divider(
                                          color: Colors.black12,
                                        ),
                                        const SizedBox(
                                          height: 5,
                                        ),
                                        RichText(
                                          text: TextSpan(
                                            text: 'Rent Amount(${controller.advancePaymentData.shop?.rentAmount}tk) = ',
                                            style: const TextStyle(
                                                fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF404144)),
                                            children: <TextSpan>[
                                              TextSpan(
                                                text: '${controller.changeAmount.value} TK',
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
                                            text: 'It Charge(${controller.advancePaymentData.setting?.itCharge}%) = ',
                                            style: const TextStyle(
                                                fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF404144)),
                                            children: <TextSpan>[
                                              TextSpan(
                                                text: '${controller.changeTax.value} TK',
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
                                            text: 'Vat Charge(${controller.advancePaymentData.setting?.vatRate}%) = ',
                                            style: const TextStyle(
                                                fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF404144)),
                                            children: <TextSpan>[
                                              TextSpan(
                                                text: '${controller.changeVat.value} TK',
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
                                                      fontFamily: 'HindSiliguri',
                                                      fontSize: 12,
                                                      fontWeight: FontWeight.w300),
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
                                        /*InkWell(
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
                                        ),*/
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
                                            child: Text("$controller.totalAmount.value.toStringAsFixed(2)} ",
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
                                                        contentPadding:
                                                            EdgeInsets.symmetric(horizontal: 8, vertical: 0),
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
                                                        contentPadding:
                                                            EdgeInsets.symmetric(horizontal: 8, vertical: 0),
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
                                                        contentPadding:
                                                            EdgeInsets.symmetric(horizontal: 8, vertical: 0),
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
                                                        contentPadding:
                                                            EdgeInsets.symmetric(horizontal: 8, vertical: 0),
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
                                                        contentPadding:
                                                            EdgeInsets.symmetric(horizontal: 8, vertical: 0),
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
                                                        contentPadding:
                                                            EdgeInsets.symmetric(horizontal: 8, vertical: 0),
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
                                                        contentPadding:
                                                            EdgeInsets.symmetric(horizontal: 8, vertical: 0),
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
                                                          (controller.totalAmount.value * 0.01).toStringAsFixed(2),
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
                                                                  (controller.totalAmount.value * 0.01))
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
                                                        contentPadding:
                                                            EdgeInsets.symmetric(horizontal: 8, vertical: 0),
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
                                          child: ListTile(
                                            onTap: () async {
                                              controller.paymentDate.value = await Helpers.selectDate(context);
                                            },
                                            title: Text(controller.paymentDate.value,
                                                style: const TextStyle(
                                                    fontFamily: 'HindSiliguri', color: Colors.black, fontSize: 16)),
                                            trailing:
                                                const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.black38),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  GestureDetector(
                                    onTap: () => controller.postPayment(widget.myShopModel!.shopId!),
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
                          )
                        : const Center(
                            child: Text(
                              "Please pay due rents first !!",
                              style: TextStyle(
                                  fontFamily: 'Muli', fontSize: 18, fontWeight: FontWeight.w800, color: Colors.black),
                            ),
                          ),
                  ],
                ),
              ),
      )),
    );
  }
}
