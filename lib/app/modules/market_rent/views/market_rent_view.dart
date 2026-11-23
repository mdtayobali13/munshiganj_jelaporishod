import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:market_app/app/data/helpers.dart';
import '../../../global_widget/dotWidget.dart';
import '../controllers/market_rent_controller.dart';

class MarketRentView extends GetView<MarketRentController> {
  const MarketRentView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    // final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
    return Scaffold(
        //  key: _scaffoldKey,
        appBar: AppBar(
          title: Text(controller.isMonth.value ? "Payment request" : 'Market Month Rent'),
          centerTitle: true,
          //backgroundColor: Colors.white,
          leading: IconButton(onPressed: () => Get.back(), icon: const Icon(Icons.arrow_back_ios)),
        ),
        //endDrawer: const FilterDrawer(),
        // drawerEnableOpenDragGesture: false,
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: Obx(() =>
            controller.isRefresh.value && !controller.isLoading.value && !controller.isByUserLoading.value
                ? LoadingAnimationWidget.fourRotatingDots(color: Colors.redAccent, size: 50)
                : const SizedBox()),
        body: Obx(() => controller.isLoading.value
            ? Center(child: LoadingAnimationWidget.halfTriangleDot(color: Colors.pinkAccent, size: 50))
            : SingleChildScrollView(
                controller: controller.scrollController,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(
                      height: 10,
                    ),
                    Container(
                        height: 65,
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 8, right: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: DropdownButtonHideUnderline(
                            child: DropdownButton2(
                                dropdownStyleData: DropdownStyleData(
                                  padding: const EdgeInsets.only(left: 14, right: 14),
                                  decoration: const BoxDecoration(
                                    borderRadius: BorderRadius.all(Radius.circular(14)),
                                    color: Colors.white,
                                  ),
                                  elevation: 8,
                                  direction: DropdownDirection.left,
                                  scrollPadding: null,
                                  maxHeight: Get.height * 0.40,
                                  width: Get.width * 0.95,
                                  offset: const Offset(0, 0),
                                ),
                                iconStyleData: const IconStyleData(
                                  icon: Icon(Icons.arrow_drop_down),
                                  iconSize: 40,
                                  iconDisabledColor: Colors.red,
                                ),
                                buttonStyleData: ButtonStyleData(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    border: Border.all(
                                      color: Colors.red,
                                    ),
                                    color: Colors.white,
                                    // boxShadow: [Helpers.customBoxShadow()]
                                  ),
                                  elevation: 20,
                                  padding: const EdgeInsets.only(left: 8, right: 8),
                                ),
                                // dropdownMaxHeight: Get.height * 0.40,
                                // dropdownWidth: Get.width * 0.95,
                                items: controller.catUserItem.value,
                                valueListenable: ValueNotifier<String?>(controller.selectUser.value),
                                onChanged: (value) {
                                  print(value);
                                  print('====selected person id$value');
                                  controller.selectUser.value = value as String;
                                }))),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        InkWell(
                          onTap: () {
                            controller.getAllMarketRentByUser(
                              controller.selectUser.value,
                            );
                          },
                          child: Container(
                            alignment: Alignment.center,
                            height: Get.height * 0.05259,
                            width: Get.width * 0.30,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFFFC3434),
                                  Color(0xFFC81E26),
                                ],
                              ),
                            ),
                            child: const Text(
                              'Search',
                              style:
                                  TextStyle(fontWeight: FontWeight.w300, fontSize: 14, color: Colors.white, shadows: [
                                Shadow(
                                  offset: Offset(0.1, 0.4),
                                  blurRadius: 0.5,
                                  color: Colors.white,
                                )
                              ]),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            controller.clearFilter();
                          },
                          child: Container(
                            alignment: Alignment.center,
                            height: Get.height * 0.05259,
                            width: Get.width * 0.3,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.redAccent)),
                            child: const Text(
                              'Clear',
                              style:
                                  TextStyle(fontWeight: FontWeight.w300, fontSize: 14, color: Colors.black, shadows: [
                                Shadow(
                                  offset: Offset(0.1, 0.4),
                                  blurRadius: 0.5,
                                  color: Colors.white,
                                )
                              ]),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    controller.monthlyShopRentList.isEmpty
                        ? const Center(
                            child: Text('No shop in this markets'),
                          )
                        : ListView.builder(
                            itemCount: controller.searchShopRent.isEmpty
                                ? controller.monthlyShopRentList.length
                                : controller.searchShopRent.length,
                            shrinkWrap: true,
                            physics: const BouncingScrollPhysics(),
                            itemBuilder: (context, index) {
                              final model = controller.searchShopRent.isEmpty
                                  ? controller.monthlyShopRentList[index]
                                  : controller.searchShopRent[index];
                              return Container(
                                decoration: BoxDecoration(
                                  color: index % 2 != 0 ? Colors.white : const Color(0xffDEDDFF),
                                  //color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [Helpers.customBoxShadow()],
                                  border: Border.all(width: 0.3, color: Colors.pinkAccent),
                                ),
                                padding: const EdgeInsets.all(5),
                                margin: const EdgeInsets.only(bottom: 10, left: 5, right: 5),
                                child: Column(children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            const Text(
                                              'Shop Details *',
                                              style: TextStyle(
                                                  fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF404144)),
                                            ),
                                            const SizedBox(
                                              height: 8,
                                            ),
                                            RichText(
                                              text: TextSpan(
                                                text: 'Shop name : ',
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                    color: Color(0xFF404144)),
                                                children: <TextSpan>[
                                                  TextSpan(
                                                    text: model.shop?.shopName ?? "",
                                                    style: const TextStyle(
                                                        fontFamily: 'Muli',
                                                        fontSize: 10,
                                                        fontWeight: FontWeight.w200,
                                                        color: Colors.black54),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const DotWidget2(),
                                            RichText(
                                              text: TextSpan(
                                                text: 'Shop number : ',
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w700,
                                                    color: Color(0xFF404144)),
                                                children: <TextSpan>[
                                                  TextSpan(
                                                    text: model.shop?.shopNumber ?? "",
                                                    style: const TextStyle(
                                                        fontFamily: 'Muli',
                                                        fontSize: 10,
                                                        fontWeight: FontWeight.w400,
                                                        color: Colors.black54),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const DotWidget2(),
                                            RichText(
                                              text: TextSpan(
                                                text: 'Market : ',
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                    color: Color(0xFF404144)),
                                                children: <TextSpan>[
                                                  TextSpan(
                                                    text: model.shop!.marketName ?? "",
                                                    style: const TextStyle(
                                                        fontFamily: 'Muli',
                                                        fontSize: 10,
                                                        fontWeight: FontWeight.w200,
                                                        color: Colors.black54),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            const Text(
                                              'User Details *',
                                              style: TextStyle(
                                                  fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF404144)),
                                            ),
                                            const SizedBox(
                                              height: 8,
                                            ),
                                            RichText(
                                              text: TextSpan(
                                                text: 'Rent User : ',
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                    color: Color(0xFF404144)),
                                                children: <TextSpan>[
                                                  TextSpan(
                                                    text: model.rentUser?.name ?? "",
                                                    style: const TextStyle(
                                                        fontFamily: 'Muli',
                                                        fontSize: 10,
                                                        fontWeight: FontWeight.w200,
                                                        color: Colors.black54),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const DotWidget2(),
                                            RichText(
                                              text: TextSpan(
                                                text: 'Phone : ',
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                    color: Color(0xFF404144)),
                                                children: <TextSpan>[
                                                  TextSpan(
                                                    text: model.rentUser?.phone ?? "",
                                                    style: const TextStyle(
                                                        fontFamily: 'Muli',
                                                        fontSize: 10,
                                                        fontWeight: FontWeight.w200,
                                                        color: Colors.black54),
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
                                    height: 5,
                                  ),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            const Text(
                                              'Rent Details *',
                                              style: TextStyle(
                                                  fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF404144)),
                                            ),
                                            const SizedBox(
                                              height: 8,
                                            ),
                                            RichText(
                                              text: TextSpan(
                                                text: 'Month : ',
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                    color: Color(0xFF404144)),
                                                children: <TextSpan>[
                                                  TextSpan(
                                                    text: model.rentMonth ?? "",
                                                    style: const TextStyle(
                                                        fontFamily: 'Muli',
                                                        fontSize: 10,
                                                        fontWeight: FontWeight.w200,
                                                        color: Colors.black54),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const DotWidget2(),
                                            RichText(
                                              text: TextSpan(
                                                text: 'Rent : ',
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                    color: Color(0xFF404144)),
                                                children: <TextSpan>[
                                                  TextSpan(
                                                    text: "${model.amount ?? ""}",
                                                    style: TextStyle(
                                                        fontFamily: 'Muli',
                                                        fontSize: 10,
                                                        fontWeight: FontWeight.w200,
                                                        color: Colors.black54),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const DotWidget2(),
                                            Row(
                                              children: [
                                                RichText(
                                                  text: TextSpan(
                                                    text: 'Vat : ',
                                                    style: const TextStyle(
                                                        fontSize: 12,
                                                        fontWeight: FontWeight.w500,
                                                        color: Color(0xFF404144)),
                                                    children: <TextSpan>[
                                                      TextSpan(
                                                        text: model.vatAmount?.toStringAsFixed(2) ?? "",
                                                        style: const TextStyle(
                                                            fontFamily: 'Muli',
                                                            fontSize: 10,
                                                            fontWeight: FontWeight.w200,
                                                            color: Colors.black54),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                const SizedBox(
                                                  width: 5,
                                                ),
                                                RichText(
                                                  text: TextSpan(
                                                    text: ', It Charge : ',
                                                    style: const TextStyle(
                                                        fontSize: 12,
                                                        fontWeight: FontWeight.w500,
                                                        color: Color(0xFF404144)),
                                                    children: <TextSpan>[
                                                      TextSpan(
                                                        text: model.itCharge?.toStringAsFixed(2) ?? "",
                                                        style: TextStyle(
                                                            fontFamily: 'Muli',
                                                            fontSize: 10,
                                                            fontWeight: FontWeight.w200,
                                                            color: Colors.black54),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const DotWidget2(),
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            const Text(
                                              'Payment Details *',
                                              style: TextStyle(
                                                  fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF404144)),
                                            ),
                                            const SizedBox(
                                              height: 8,
                                            ),
                                            RichText(
                                              text: TextSpan(
                                                text: 'Method : ',
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                    color: Color(0xFF404144)),
                                                children: <TextSpan>[
                                                  TextSpan(
                                                    text: model.paymentDetails?.paymentMethod ?? "",
                                                    style: const TextStyle(
                                                        fontFamily: 'Muli',
                                                        fontSize: 10,
                                                        fontWeight: FontWeight.w200,
                                                        color: Colors.black54),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const DotWidget2(),
                                            RichText(
                                              text: TextSpan(
                                                text: 'Receipt No : ',
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                    color: Color(0xFF404144)),
                                                children: <TextSpan>[
                                                  TextSpan(
                                                    text: model.paymentDetails?.receiptNo ?? "",
                                                    style: const TextStyle(
                                                        fontFamily: 'Muli',
                                                        fontSize: 10,
                                                        fontWeight: FontWeight.w200,
                                                        color: Colors.black54),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const DotWidget2(),
                                            RichText(
                                              text: TextSpan(
                                                text: 'Date : ',
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                    color: Color(0xFF404144)),
                                                children: <TextSpan>[
                                                  TextSpan(
                                                    text: model.paymentDetails?.date ?? "",
                                                    style: const TextStyle(
                                                        fontFamily: 'Muli',
                                                        fontSize: 10,
                                                        fontWeight: FontWeight.w200,
                                                        color: Colors.black54),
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
                                    height: 5,
                                  ),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            RichText(
                                              text: TextSpan(
                                                text: 'Total Amount : ',
                                                style: const TextStyle(
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w700,
                                                    color: Color(0xFF404144)),
                                                children: <TextSpan>[
                                                  TextSpan(
                                                    text: '${model.paymentDetails?.amount ?? ""}',
                                                    style: const TextStyle(
                                                        fontFamily: 'Muli',
                                                        fontSize: 11,
                                                        fontWeight: FontWeight.w400,
                                                        color: Colors.black54),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const DotWidget2(),
                                            RichText(
                                              text: TextSpan(
                                                text: 'Status : ',
                                                style: const TextStyle(
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w700,
                                                    color: Color(0xFF404144)),
                                                children: <TextSpan>[
                                                  TextSpan(
                                                    text: model.status ?? "",
                                                    style: const TextStyle(
                                                        fontFamily: 'Muli',
                                                        fontSize: 11,
                                                        fontWeight: FontWeight.w400,
                                                        color: Colors.black54),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Helpers.TopRightButton(
                                          onClick: () {
                                            Get.bottomSheet(
                                              Container(
                                                height: Get.height * 0.3,
                                                width: double.maxFinite,
                                                decoration: const BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius: BorderRadius.only(
                                                      topLeft: Radius.circular(10), topRight: Radius.circular(10)),
                                                ),
                                                child: Padding(
                                                  padding: const EdgeInsets.all(10),
                                                  child: SingleChildScrollView(
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        RichText(
                                                          text: const TextSpan(
                                                            text: "Change Status ",
                                                            style: TextStyle(
                                                                fontSize: 16,
                                                                fontFamily: 'HindSiliguri',
                                                                color: Colors.black,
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
                                                          height: 10,
                                                        ),
                                                        Container(
                                                          height: 45,
                                                          alignment: Alignment.centerLeft,
                                                          decoration: BoxDecoration(
                                                            color: Colors.white,
                                                            borderRadius: BorderRadius.circular(5),
                                                          ),
                                                          child: Obx(
                                                            () => DropdownButtonHideUnderline(
                                                              child: DropdownButton2<String>(
                                                                isExpanded: true,
                                                                hint: Text(
                                                                  "Select status",
                                                                  style: TextStyle(
                                                                    fontSize: 14,
                                                                    color: Theme.of(context).hintColor,
                                                                  ),
                                                                ),
                                                                items: controller.statusList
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
                                                                  controller.changeStatus.value == ""
                                                                      ? null
                                                                      : controller.changeStatus.value,
                                                                ),
                                                                onChanged: (String? value) {
                                                                  controller.changeStatus.value = value.toString();
                                                                  print(
                                                                    controller.changeStatus.value,
                                                                  );
                                                                },

                                                                dropdownStyleData: DropdownStyleData(
                                                                  padding: const EdgeInsets.only(left: 14, right: 14),
                                                                  decoration: const BoxDecoration(
                                                                    borderRadius: BorderRadius.all(Radius.circular(14)),
                                                                    color: Colors.white,
                                                                  ),
                                                                  elevation: 8,
                                                                  direction: DropdownDirection.left,
                                                                  scrollPadding: null,
                                                                  maxHeight: Get.height * 0.40,
                                                                  width: Get.width * 0.95,
                                                                  offset: const Offset(0, 0),
                                                                ),
                                                                iconStyleData: const IconStyleData(
                                                                  icon: Icon(Icons.arrow_drop_down),
                                                                  iconSize: 40,
                                                                  iconDisabledColor: Colors.red,
                                                                ),
                                                                buttonStyleData: ButtonStyleData(
                                                                  decoration: BoxDecoration(
                                                                    borderRadius: BorderRadius.circular(5),
                                                                    border: Border.all(
                                                                      color: Colors.red,
                                                                    ),
                                                                    color: Colors.white,
                                                                    // boxShadow: [Helpers.customBoxShadow()]
                                                                  ),
                                                                  elevation: 20,
                                                                  padding: const EdgeInsets.only(left: 8, right: 8),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                          height: 10,
                                                        ),
                                                        Row(
                                                          mainAxisAlignment: MainAxisAlignment.end,
                                                          children: [
                                                            ElevatedButton(
                                                                onPressed: () async {
                                                                  final res = await controller.marketRentProvider
                                                                      .updateStatus(
                                                                          id: model.id.toString(),
                                                                          status: controller.changeStatus.value);
                                                                  if (res) {
                                                                    Get.back();
                                                                    Helpers.showMessage(
                                                                        title: "Success",
                                                                        message: "Successfully status change",
                                                                        duration: 2);
                                                                  } else {
                                                                    Get.back();
                                                                    Helpers.showMessage(
                                                                        title: "Error",
                                                                        message: "Status not change",
                                                                        duration: 2);
                                                                  }
                                                                },
                                                                child: const Text("Save")),
                                                            const SizedBox(
                                                              width: 10,
                                                            ),
                                                            ElevatedButton(
                                                                style: ElevatedButton.styleFrom(
                                                                    backgroundColor: Colors.red),
                                                                onPressed: () => Get.back(),
                                                                child: const Text("Close"))
                                                          ],
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                          title: "Change status")
                                    ],
                                  ),
                                ]),
                              );
                            },
                          ),
                  ],
                ),
              )));
  }
}

class CreateCatDropdownList extends StatelessWidget {
  const CreateCatDropdownList({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final catCon = Get.put(MarketRentController());

    return Obx(() => DropdownButtonHideUnderline(
        child: DropdownButton2(
            hint: const Text("Select User"),
            isExpanded: true,
            dropdownStyleData: DropdownStyleData(
              padding: const EdgeInsets.only(left: 14, right: 14),
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(14)),
                color: Colors.white,
              ),
              elevation: 8,
              direction: DropdownDirection.left,
              scrollPadding: null,
              maxHeight: Get.height * 0.40,
              width: Get.width * 0.95,
              offset: const Offset(0, 0),
            ),
            iconStyleData: const IconStyleData(
              icon: Icon(Icons.arrow_drop_down),
              iconSize: 40,
              iconDisabledColor: Colors.red,
            ),
            buttonStyleData: ButtonStyleData(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                border: Border.all(
                  color: Colors.red,
                ),
                color: Colors.white,
                // boxShadow: [Helpers.customBoxShadow()]
              ),
              elevation: 20,
              padding: const EdgeInsets.only(left: 8, right: 8),
            ),
            items: catCon.catUserItem.value,
            // REPLACED `value` WITH `valueListenable`
            valueListenable: ValueNotifier<String?>(catCon.selectUser.value),
            onChanged: (value) {
              print(value);
              print('====selected person id$value');
              catCon.selectUser.value = value as String;
              // userCon.changeCat(id: value);
            })));
  }
}
