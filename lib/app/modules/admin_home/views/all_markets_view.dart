import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:market_app/app/modules/admin_home/controllers/admin_home_controller.dart';
import 'package:market_app/app/routes/app_pages.dart';
import '../../../data/custom_button.dart';
import '../../../data/helpers.dart';
import '../../../global_widget/dotWidget.dart';
import 'add_new_markets.dart';
import 'markets_edit.dart';

class MarketsView extends StatelessWidget {
  const MarketsView({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AdminHomeController());
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'All Markets',
          style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', color: Colors.white, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
            )),
        actions: [
          Helpers.TopRightButton(
              title: "Add Markets",
              onClick: () {
                Get.to(
                  () => AddNewMarkets(),
                  transition: Transition.leftToRight,
                  duration: const Duration(milliseconds: 350),
                  curve: Curves.easeInOut,
                );
              }),
          const Text(' ')
        ],
      ),
      body: Obx(
        () => controller.isLoading.value
            ? Center(child: LoadingAnimationWidget.discreteCircle(color: const Color(0xff19633B), size: 50))
            : RefreshIndicator(
                displacement: 80,
                backgroundColor: Colors.yellow,
                color: Colors.red,
                strokeWidth: 3,
                triggerMode: RefreshIndicatorTriggerMode.onEdge,
                onRefresh: () async =>
                  await controller.getAllMarketData()
                ,
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 30),
                      ListView.builder(
                          itemCount: controller.allMarketList.length,
                          scrollDirection: Axis.vertical,
                          physics: const ClampingScrollPhysics(),
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            final model = controller.allMarketList[index];
                            return Container(
                              margin: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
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

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Market Name : ',
                                        style: TextStyle(fontSize: 16, fontFamily: 'muli', fontWeight: FontWeight.w600, color: Color(0xFF404144)),
                                      ),
                                      Flexible(
                                        child: Text(
                                          model.marketName ?? "",
                                          softWrap: true,
                                          textAlign: TextAlign.start,
                                          style: const TextStyle(
                                              fontFamily: 'HindSiliguri', fontSize: 14, fontWeight: FontWeight.w300, color: Colors.black54),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const DotWidget(),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Market Address : ',
                                        textAlign: TextAlign.start,
                                        style: TextStyle(fontSize: 16, fontFamily: 'muli', fontWeight: FontWeight.w600, color: Color(0xFF404144)),
                                      ),
                                      Expanded(
                                        child: Text(
                                          model.marketAddress ?? "",
                                          textAlign: TextAlign.start,
                                          softWrap: true,
                                          style: const TextStyle(
                                              fontFamily: 'HindSiliguri', fontSize: 14, fontWeight: FontWeight.w300, color: Colors.black54),
                                        ),
                                      ),
                                    ],
                                  ),

                                  const DotWidget(),
                                  RichText(
                                    text: TextSpan(
                                      text: 'Total Shop :',
                                      style:
                                          const TextStyle(fontSize: 16, fontFamily: 'muli', fontWeight: FontWeight.w600, color: Color(0xFF404144)),
                                      children: <TextSpan>[
                                        TextSpan(
                                          text: ' ${model.howMuchShop ?? "0"}',
                                          style: const TextStyle(
                                              fontFamily: 'HindSiliguri', fontSize: 14, fontWeight: FontWeight.w300, color: Colors.black54),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const DotWidget(),
                                  RichText(
                                    text: TextSpan(
                                      text: "Foundation Year :",
                                      style:
                                          const TextStyle(fontSize: 16, fontFamily: 'muli', fontWeight: FontWeight.w600, color: Color(0xFF404144)),
                                      children: <TextSpan>[
                                        TextSpan(
                                          text: ' ${model.founderYear ?? ""} ',
                                          style: const TextStyle(
                                              fontFamily: 'HindSiliguri', fontSize: 14, fontWeight: FontWeight.w300, color: Colors.black54),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const DotWidget(),

                                  RichText(
                                    text: TextSpan(
                                      text: "Full Volume (ft2 ) :",
                                      style:
                                          const TextStyle(fontSize: 16, fontFamily: 'muli', fontWeight: FontWeight.w600, color: Color(0xFF404144)),
                                      children: <TextSpan>[
                                        TextSpan(
                                          text: ' ${model.fullVolume ?? ""} ',
                                          style: const TextStyle(
                                              fontFamily: 'HindSiliguri', fontSize: 14, fontWeight: FontWeight.w300, color: Colors.black54),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const DotWidget(),
                                  RichText(
                                    text: TextSpan(
                                      text: "Market Type : ",
                                      style:
                                          const TextStyle(fontSize: 16, fontFamily: 'muli', fontWeight: FontWeight.w600, color: Color(0xFF404144)),
                                      children: <TextSpan>[
                                        TextSpan(
                                          text: model.marketType ?? "",
                                          style: const TextStyle(
                                              fontFamily: 'HindSiliguri', fontSize: 14, fontWeight: FontWeight.w300, color: Colors.black54),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const DotWidget(),

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        "Market Description : ",
                                        style: TextStyle(fontSize: 16, fontFamily: 'muli', fontWeight: FontWeight.w600, color: Color(0xFF404144)),
                                      ),
                                      Flexible(
                                        child: Text(
                                          model.marketDescription ?? "",
                                          softWrap: true,
                                          style: const TextStyle(
                                              fontFamily: 'HindSiliguri', fontSize: 14, fontWeight: FontWeight.w300, color: Colors.black54),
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
                                      Container(
                                        padding: const EdgeInsets.all(10.0),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(6),
                                          border: Border.all(width: 0.5, color: Colors.pink),
                                        ),
                                        child: Text(
                                          'Parking : ${model.isParking} ',
                                          style:
                                              const TextStyle(fontFamily: 'Muli', fontSize: 18, fontWeight: FontWeight.w400, color: Colors.black54),
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.all(10.0),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(6),
                                          border: Border.all(width: 0.5, color: Colors.pink),
                                        ),
                                        child: Text(
                                          'Under ground : ${model.isUnderGround} ',
                                          style:
                                              const TextStyle(fontFamily: 'Muli', fontSize: 18, fontWeight: FontWeight.w400, color: Colors.black54),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      RoundedButtonWidget(
                                        width: Get.width * 0.3333,
                                        height: 40,
                                        buttonText: 'Show All Shop',
                                        bgColors: const Color(0xff19633B),
                                        onPressed: () async {
                                          Get.toNamed(Routes.SHOP, arguments: model.id);
                                        },
                                        txtColor: Colors.white,
                                      ),
                                      //Color(0xff19633B),

                                      RoundedButtonWidget(
                                        width: Get.width * 0.3333,
                                        height: 40,
                                        buttonText: 'Edit Markets',
                                        bgColors: const Color(0xff20BF55),
                                        onPressed: () async {
                                          Get.to(() => MarketsEdit(marketModel: model),
                                              transition: Transition.leftToRight,
                                              curve: Curves.fastOutSlowIn,
                                              duration: const Duration(milliseconds: 360));
                                        },
                                        txtColor: Colors.white,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                ],
                              ),
                            );
                          }),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
