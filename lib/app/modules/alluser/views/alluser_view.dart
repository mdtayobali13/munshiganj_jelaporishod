import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:market_app/app/modules/alluser/views/add_new_user.dart';
import 'package:market_app/app/modules/alluser/views/update_shop_user.dart';
import '../../../data/helpers.dart';
import '../../../global_widget/dotWidget.dart';
import '../controllers/alluser_controller.dart';

class AllUserListView extends GetView<AllUserController> {
  const AllUserListView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () => Get.back(), icon: const Icon(Icons.arrow_back_ios)),
        title: const Text('All User'),
        centerTitle: true,
        actions: [
          Helpers.TopRightButton(
              title: "Add User",
              onClick: () {
                Get.to(
                  () => const AddNewUser(),
                  transition: Transition.leftToRight,
                  duration: const Duration(milliseconds: 360),
                  curve: Curves.easeInOut,
                );
              }),
          const Text(' ')
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(
          left: 5,
          right: 5,
        ),
        child: Obx(
          () => controller.isLoading.value
              ? const LinearProgressIndicator(
                  color: Colors.black54,
                )
              : RefreshIndicator(
                  displacement: 80,
                  backgroundColor: Colors.yellow,
                  color: Colors.red,
                  strokeWidth: 3,
                  triggerMode: RefreshIndicatorTriggerMode.onEdge,
                  onRefresh: () async {
                    controller.isLoading(true);
                    controller.getAllMarketUser();
                    controller.isLoading(false);
                  },
                  child: ListView.builder(
                      itemCount: controller.allUserList.length,
                      scrollDirection: Axis.vertical,
                      physics: const ClampingScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        final model = controller.allUserList.elementAt(index);
                        return Stack(
                          children: [
                            Container(
                              margin: const EdgeInsets.all(5),
                              padding: const EdgeInsets.all(10),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: index % 2 != 0 ? Colors.white : const Color(0xffDEDDFF),
                                //color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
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
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.start, children: [
                                Row(
                                  children: [
                                    const Text(
                                      'Name : ',
                                      style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                      model.name ?? "",
                                      style: const TextStyle(fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w300, color: Colors.black38),
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 4,
                                ),
                                const DotWidget(),
                                const SizedBox(
                                  height: 4,
                                ),
                                Row(
                                  children: [
                                    const Text(
                                      'Email : ',
                                      style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                      model.emal ?? "",
                                      style: TextStyle(fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w300, color: Colors.black38),
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 4,
                                ),
                                const DotWidget(),
                                const SizedBox(
                                  height: 4,
                                ),
                                Row(
                                  children: [
                                    Text(
                                      'Number : ',
                                      style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                      model.phone ?? "",
                                      style: TextStyle(fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w300, color: Colors.black38),
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 4,
                                ),
                                const DotWidget(),
                                const SizedBox(
                                  height: 4,
                                ),
                                Row(
                                  children: [
                                    const Text(
                                      'Status : ',
                                      style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                                    ),
                                    Container(
                                      alignment: Alignment.center,
                                      padding: const EdgeInsets.all(4),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        gradient: model.isActive == 1
                                            ? const LinearGradient(
                                                begin: Alignment.topRight,
                                                end: Alignment.bottomLeft,
                                                colors: [
                                                  Color(0xffcc2b5e),
                                                  Color(0xff753a88),
                                                ],
                                              )
                                            : const LinearGradient(
                                                begin: Alignment.topRight,
                                                end: Alignment.bottomLeft,
                                                colors: [
                                                  Colors.red,
                                                  Color(0xff789788),
                                                ],
                                              ),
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
                                      child: Text(
                                        model.isActive == 1 ? 'Active' : 'Inactive',
                                        style: const TextStyle(fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w500, color: Colors.white),
                                      ),
                                    )
                                  ],
                                ),
                              ]),
                            ),
                            Positioned(
                              right: 10,
                              top: 10,
                              child: TextButton(
                                onPressed: () => Get.to(
                                      () =>  UpdateShopUser(userProfile: model,),
                                  transition: Transition.leftToRight,
                                  duration: const Duration(milliseconds: 360),
                                  curve: Curves.easeInOut,
                                ),
                                style: ButtonStyle(
                                  minimumSize: MaterialStateProperty.all(const Size(40,20)),
                                  shape: MaterialStateProperty.all(const RoundedRectangleBorder(
                                    side: BorderSide(color: Colors.pinkAccent,width: 1.5),
                                    borderRadius: BorderRadius.only(
                                      bottomLeft: Radius.circular(12),
                                      topRight: Radius.circular(12),
                                    ),
                                  )),
                                ),
                                child: const Text('Edit', style: TextStyle(fontFamily: 'muli', fontSize: 12, fontWeight: FontWeight.bold)),
                              ),
                            )
                          ],
                        );
                      }),
                ),
        ),
      ),
    );
  }
}
