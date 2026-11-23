import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:market_app/app/global_widget/customer_drawer.dart';
import '../../../data/custom_button.dart';
import '../../../data/helpers.dart';
import '../../../global_widget/dotWidget.dart';
import '../../../theme/app_colors.dart';
import '../controllers/customer_home_controller.dart';
import 'handover_shop_view.dart';
import 'monthly_rents.dart';

class CustomerHomeView extends GetView<CustomerHomeController> {
  const CustomerHomeView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ড্যাশবোর্ড'),
        centerTitle: true,
        elevation: 0,
      ),
      drawer: const CustomerDrawer(),
      body: Obx(
        () => controller.isLoading.value
            ? Center(child: LoadingAnimationWidget.staggeredDotsWave(color: const Color(0xff19633B), size: 50))
            : RefreshIndicator(
                displacement: 80,
                backgroundColor: Colors.yellow,
                color: Colors.red,
                strokeWidth: 3,
                triggerMode: RefreshIndicatorTriggerMode.onEdge,
                onRefresh: () async =>
                    await Future.wait([controller.getUserShopList(), controller.getUserProfileData()]),
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: Get.height * 0.031779),
                      const Padding(
                        padding: EdgeInsets.only(left: 12),
                        child: Text(
                          'WELCOME,',
                          style: TextStyle(fontSize: 25, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 12),
                        child: Text(
                          '${controller.name ?? "your name"}-(${controller.phone ?? "0888943242"})',
                          style: const TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(height: 15),
                      _buildMyShop(context, controller),
                      const SizedBox(height: 15),
                      if (controller.marketSettingViewModel.id != null)
                        Container(
                          //padding: const EdgeInsets.all(8.0),
                          margin: const EdgeInsets.only(left: 5, right: 5, top: 15, bottom: 0),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: const Color(0xffF5E4C6),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xffD4D5D6).withOpacity(0.7),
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
                                height: Get.height * .0555,
                                alignment: Alignment.centerLeft,
                                padding: const EdgeInsets.only(left: 10),
                                width: Get.width,
                                child: const Text(
                                  'Payment Options',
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
                                          controller.marketSettingViewModel.bankName ?? 'Bank Name: Sonali Bank',
                                          style: const TextStyle(
                                              fontFamily: 'HindSiliguri', fontSize: 14, fontWeight: FontWeight.w300),
                                        ),
                                        Text(
                                          'Account No: ${controller.marketSettingViewModel.bankDraftNo ?? ""}',
                                          style: const TextStyle(
                                              fontFamily: 'HindSiliguri', fontSize: 14, fontWeight: FontWeight.w300),
                                        ),
                                      ],
                                    ),
                                    Container(
                                      margin: const EdgeInsets.only(top: 8, bottom: 8),
                                      height: Get.height * 0.0833,
                                      width: 2,
                                      color: Colors.black54,
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          controller.marketSettingViewModel.bkashNo != null
                                              ? 'bKash No: ${controller.marketSettingViewModel.bkashNo ?? ''}'
                                              : "",
                                          style: const TextStyle(
                                              fontFamily: 'HindSiliguri', fontSize: 14, fontWeight: FontWeight.w300),
                                        ),
                                        Text(
                                          'Nagad No: ${controller.marketSettingViewModel.nagadNo ?? ''}',
                                          style: const TextStyle(
                                              fontFamily: 'HindSiliguri', fontSize: 14, fontWeight: FontWeight.w300),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      Visibility(
                          visible: controller.myShopList.length < 2 && controller.myShopList.isNotEmpty,
                          child: SizedBox(
                            height: Get.height * 0.36,
                          )),
                      Visibility(
                          visible: controller.myShopList.isEmpty,
                          child: SizedBox(
                            height: Get.height * 0.6,
                          )),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  _buildMyShop(BuildContext context, CustomerHomeController controller) {
    if (controller.isShopLoading.value) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    } else if (!controller.isShopLoading.value && controller.myShopList.isEmpty) {
      return const SizedBox.shrink();
    } else {
      return ListView.builder(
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
                    RichText(
                      text: TextSpan(
                        text: 'Shop number : ',
                        style: const TextStyle(
                            fontSize: 16, fontFamily: 'muli', fontWeight: FontWeight.w600, color: Color(0xFF404144)),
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
                        text: 'Market name : ',
                        style: const TextStyle(
                            fontSize: 16, fontFamily: 'muli', fontWeight: FontWeight.w600, color: Color(0xFF404144)),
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
                        text: 'Rent : ',
                        style: const TextStyle(
                            fontSize: 16, fontFamily: 'muli', fontWeight: FontWeight.w600, color: Color(0xFF404144)),
                        children: <TextSpan>[
                          TextSpan(
                            text: '${model.rent ?? "0"} Tk',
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
                            fontSize: 16, fontFamily: 'muli', fontWeight: FontWeight.w600, color: Color(0xFF404144)),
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
                    Row(
                      //mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RoundedButtonWidget(
                          width: Get.width * 0.3333,
                          buttonText: 'Rent Details',
                          bgColors: AppColors.sea.shade500,
                          onPressed: () async {
                            Get.to(() => MonthlyRents(myShopModel: model),
                                transition: Transition.leftToRight,
                                curve: Curves.fastOutSlowIn,
                                duration: const Duration(milliseconds: 360));
                          },
                          txtColor: Colors.white,
                        ),
                        RoundedButtonWidget(
                          width: Get.width * 0.3333,
                          buttonText: 'Handover Shop',
                          bgColors: const Color(0xff80800f),
                          onPressed: () => Get.to(() => HandoverShopView(shopModelId: model.id!),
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
          });
    }
  }
}
