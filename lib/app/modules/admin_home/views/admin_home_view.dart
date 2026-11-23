import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:market_app/main.dart';
import '../../../data/helpers.dart';
import '../../../global_widget/custom_point.dart';
import '../../../global_widget/admin_drawer.dart';
import '../controllers/admin_home_controller.dart';

class AdminHomeView extends GetView<AdminHomeController> {
  const AdminHomeView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text(
            'অ্যাডমিন ড্যাশবোর্ড',
            style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 24, fontWeight: FontWeight.w600),
          ),
          centerTitle: true,
        ),
        floatingActionButton: GestureDetector(
          onTap: () async {
            controller.reInternet.value = await Helpers.checkInternetConnectivity();
            controller.getDashboardData();
            controller.getAllMarketData();
          },
          child: Obx(
            () => Visibility(
              visible: controller.reInternet.value == false,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(10), topRight: Radius.circular(10)),
                    gradient: LinearGradient(colors: [
                      Color(0xff662D8C),
                      Color(0xffED1E79),
                    ])),
                child: const Text(
                  'Sync Data',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white, fontFamily: 'muli'),
                ),
              ),
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        drawer: const AdminDrawer(),
        body: Obx(
          () => controller.isLoading.value
              ? Center(child: LoadingAnimationWidget.hexagonDots(color: const Color(0xff19633B), size: 50))
              : controller.dashBoardData.status == false
                  ? const Center(child: Text("No data found"))
                  : RefreshIndicator(
                      displacement: 80,
                      backgroundColor: Colors.yellow,
                      color: Colors.red,
                      strokeWidth: 3,
                      triggerMode: RefreshIndicatorTriggerMode.onEdge,
                      onRefresh: () async {
                        controller.getDashboardData();
                        controller.getAllMarketData();
                      },
                      child: CustomScrollView(
                        physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
                        scrollDirection: Axis.vertical,
                        slivers: [
                          SliverList(
                            delegate: SliverChildListDelegate(
                              [
                                Column(
                                  children: [
                                    const SizedBox(
                                      height: 15,
                                    ),
                                    CustomPoint(
                                      title: 'Total Market',
                                      count: '${controller.dashBoardData.totalMarket ?? 0}',
                                      onClick: () {
                                        // print('tapped');
                                        // Get.to(
                                        //   () => MarketsView(
                                        //   ),
                                        //   transition: Transition.leftToRight,
                                        //   duration: const Duration(milliseconds: 360),
                                        //   curve: Curves.easeInOut,
                                        // );
                                      },
                                      icon: Icons.shopping_cart,
                                      gradient: const LinearGradient(
                                        begin: Alignment.topRight,
                                        end: Alignment.bottomLeft,
                                        colors: [
                                          Color(0xff4E65FF),
                                          Color(0xff92EFFD),
                                        ],
                                      ),
                                      cardGradient: const LinearGradient(
                                        begin: Alignment.topRight,
                                        end: Alignment.bottomLeft,
                                        colors: [
                                          Color(0xff4E65FF),
                                          Color(0xff92EFFD),
                                        ],
                                      ),
                                    ),
                                    CustomPoint(
                                      title: 'Total Shop',
                                      count: '${controller.dashBoardData.totalShop ?? 0}',
                                      onClick: () {
                                        print('total shop');
                                      },
                                      icon: Icons.wallet_outlined,
                                    ),
                                    CustomPoint(
                                        title: 'Total User',
                                        count:  "${controller.dashBoardData.totalUser}",
                                        icon: Icons.group,
                                        gradient: const LinearGradient(
                                          begin: Alignment.topRight,
                                          end: Alignment.bottomLeft,
                                          colors: [
                                            Color(0xffFCEE21),
                                            Color(0xff009245),
                                          ],
                                        ),
                                        cardGradient: const LinearGradient(
                                          begin: Alignment.topRight,
                                          end: Alignment.bottomLeft,
                                          colors: [
                                            Color(0xffFCEE21),
                                            Color(0xff009245),
                                          ],
                                        )),
                                    CustomPoint(
                                        title: 'Total Income (Monthly)',
                                        count: '${controller.dashBoardData.totalIncomeMonthly?.toStringAsFixed(2)} tk',
                                        icon: Icons.bar_chart,
                                        gradient: const LinearGradient(
                                          begin: Alignment.topRight,
                                          end: Alignment.bottomLeft,
                                          colors: [
                                            Color(0xff11998E),
                                            Color(0xff38EF7D),
                                          ],
                                        ),
                                        cardGradient: const LinearGradient(
                                          begin: Alignment.topRight,
                                          end: Alignment.bottomLeft,
                                          colors: [
                                            Color(0xff11998E),
                                            Color(0xff38EF7D),
                                          ],
                                        )),
                                    CustomPoint(
                                        title: 'Total Expense Monthly',
                                        count: '${controller.dashBoardData.totalExpenseMonthly?.toStringAsFixed(2)} tk',
                                        onClick: () {
                                          print('total user');
                                        },
                                        icon: Icons.stacked_bar_chart,
                                        cardGradient: const LinearGradient(
                                          begin: Alignment.topRight,
                                          end: Alignment.bottomLeft,
                                          colors: [
                                            Color(0xffFF5F6D),
                                            Color(0xffFFC371),
                                          ],
                                        ),
                                        gradient: const LinearGradient(
                                          begin: Alignment.topRight,
                                          end: Alignment.bottomLeft,
                                          colors: [
                                            Color(0xffFF5F6D),
                                            Color(0xffFFC371),
                                          ],
                                        )),
                                    SizedBox(
                                      height: 20,
                                    ),
                                    const payment_options()
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
        ));
  }
}

class payment_options extends StatelessWidget {
  const payment_options({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      margin: const EdgeInsets.only(left: 5, right: 5, top: 15, bottom: 0),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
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
          const Text(
            'Payment Options',
            style: TextStyle(fontFamily: 'muli', fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/bank.jpg',
                    height: 50,
                    width: 50,
                  ),
                  const Text(
                    'Bank payment',
                    style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 12, fontWeight: FontWeight.w300),
                  )
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/bkash.jpeg',
                    height: 50,
                    width: 50,
                  ),
                  const Text(
                    'bKash payment',
                    style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 12, fontWeight: FontWeight.w300),
                  )
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/nagad.png',
                    height: 50,
                    width: 50,
                  ),
                  const Text(
                    'Nagad payment',
                    style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 12, fontWeight: FontWeight.w300),
                  )
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/cash.jpg',
                    height: 50,
                    width: 50,
                  ),
                  const Text(
                    'Cash payment',
                    style: TextStyle(fontFamily: 'HindSiliguri', fontSize: 12, fontWeight: FontWeight.w300),
                  )
                ],
              ),
            ],
          ),
          SizedBox(
            height: 25,
          ),
        ],
      ),
    );
  }
}
