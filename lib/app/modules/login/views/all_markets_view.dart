import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../../data/helpers.dart';
import '../../../global_widget/dotWidget.dart';
import '../controllers/login_controller.dart';

class AllMarketsView extends StatefulWidget {
  const AllMarketsView({
    Key? key,
  }) : super(key: key);

  @override
  State<AllMarketsView> createState() => _AllMarketsViewState();
}

class _AllMarketsViewState extends State<AllMarketsView> {
  late final LoginController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.isRegistered<LoginController>() ? Get.find<LoginController>() : Get.put(LoginController());
    WidgetsBinding.instance.addPostFrameCallback((_) async => await controller.getAllMarketData());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "একনজরে মার্কেট",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white, fontFamily: 'HindSiliguri'),
        ),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(onPressed: () => Get.back(), icon: const Icon(Icons.arrow_back_ios)),
      ),
      body: Obx(
        () => controller.isLoading.value
            ? Center(child: LoadingAnimationWidget.staggeredDotsWave(color: const Color(0xff19633B), size: 50))
            : controller.marketList.isEmpty
                ? const Center(
                    child: Text(
                    "No Market Found! ",
                    style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.w700, color: Colors.black, fontFamily: 'HindSiliguri'),
                  ))
                : SingleChildScrollView(
                    physics: const ClampingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 30),
                        ListView.builder(
                            itemCount: controller.marketList.length,
                            scrollDirection: Axis.vertical,
                            physics: const ClampingScrollPhysics(),
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              final model = controller.marketList[index];
                              return Padding(
                                padding: const EdgeInsets.only(left: 10, right: 10, bottom: 15),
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
                                          text: 'Market Name : ',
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
                                      RichText(
                                        text: TextSpan(
                                          text: 'Total Shop : ',
                                          style: const TextStyle(
                                              fontSize: 16,
                                              fontFamily: 'muli',
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF404144)),
                                          children: <TextSpan>[
                                            TextSpan(
                                              text: '${model.howMuchShop ?? "0"}',
                                              style: const TextStyle(
                                                  fontFamily: 'HindSiliguri',
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w300,
                                                  color: Colors.black54),
                                            ),
                                          ],
                                        ),
                                      ),

                                      // const SizedBox(
                                      //   height: 5,
                                      // ),
                                      const DotWidget(),
                                      RichText(
                                        text: TextSpan(
                                          text: "Foundation Year : ",
                                          style: const TextStyle(
                                              fontSize: 16,
                                              fontFamily: 'muli',
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF404144)),
                                          children: <TextSpan>[
                                            TextSpan(
                                              text: '${model.founderYear ?? ""} ',
                                              style: const TextStyle(
                                                  fontFamily: 'HindSiliguri',
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w300,
                                                  color: Colors.black54),
                                            ),
                                          ],
                                        ),
                                      ),
                                      // const SizedBox(
                                      //   height: 5,
                                      // ),
                                      const DotWidget(),
                                      RichText(
                                        text: TextSpan(
                                          text: "Full Volume (ft2 ) : ",
                                          style: const TextStyle(
                                              fontSize: 16,
                                              fontFamily: 'muli',
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF404144)),
                                          children: <TextSpan>[
                                            TextSpan(
                                              text: '${model.fullVolume ?? ""} ',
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
                                      // const SizedBox(
                                      //   height: 5,
                                      // ),
                                      RichText(
                                        text: TextSpan(
                                          text: "Market Type : ",
                                          style: const TextStyle(
                                              fontSize: 16,
                                              fontFamily: 'muli',
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF404144)),
                                          children: <TextSpan>[
                                            TextSpan(
                                              text: model.marketType ?? "",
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
                                          text: "Market Description : ",
                                          style: const TextStyle(
                                              fontSize: 16,
                                              fontFamily: 'muli',
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF404144)),
                                          children: <TextSpan>[
                                            TextSpan(
                                              text: model.marketDescription ?? "",
                                              style: const TextStyle(
                                                  fontFamily: 'HindSiliguri',
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w300,
                                                  color: Colors.black54),
                                            ),
                                          ],
                                        ),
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
                                              style: const TextStyle(
                                                  fontFamily: 'Muli',
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.w400,
                                                  color: Colors.black54),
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
                                              style: const TextStyle(
                                                  fontFamily: 'Muli',
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.w400,
                                                  color: Colors.black54),
                                            ),
                                          ),
                                        ],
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
}
