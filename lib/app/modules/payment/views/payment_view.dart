import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../../routes/app_pages.dart';
import '../controllers/payment_controller.dart';

class PaymentView extends GetView<PaymentController> {
  const PaymentView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => Stack(
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              child:controller.loadingPayment.value? Center(child: LoadingAnimationWidget.hexagonDots(color: const Color(0xff19633B),
                  size: 50)):WebViewWidget(controller: controller.webViewController),
            ),
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              child: Visibility(
                visible: controller.successPaymentUrl.value==true,
                maintainAnimation: true,
                maintainState: true,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 1200),
                  curve: Curves.easeInOut,
                  opacity: controller.successPaymentUrl.value==true? 1 : 0,
                  child:  Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height,
                    decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Color(0xff56ab2f),
                          Color(0xffa8e063)],begin: Alignment.topCenter,end: Alignment.bottomCenter), borderRadius: BorderRadius.circular(5)),
                    child: Column(
                      children: [
                        const Spacer(),
                        Container(
                          height: Get.height * 0.35 ,
                          width: Get.width,
                          margin: const EdgeInsets.symmetric(horizontal: 50),
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15)

                          ),
                          child: const Column(crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.check_circle_outline_outlined,size: 100,color: Colors.green,),
                              Text(
                                "Payment Successful. Thank you for your payments !!",
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: Colors.green, fontFamily: 'HindSiliguri'),
                              ),
                            ],
                          ),

                        ),
                        const Spacer(),
                        InkWell(
                          child: Container(
                              margin: const EdgeInsets.all(0.0),
                              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                              decoration: BoxDecoration(
                                  gradient: const LinearGradient(colors: [Color(0xffF5244F), Color(0xffFAA64B)]),
                                  borderRadius: BorderRadius.circular(5)),
                              child: const Wrap(
                                children: [
                                  Text(
                                    'Go To Home ',
                                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                                  ),
                                  Icon(Icons.arrow_forward_outlined, color: Colors.white)
                                ],
                              )),
                          onTap: () {
                            controller.successPaymentUrl.value = false;
                            Get.offAllNamed(
                              Routes.CUSTOMER_HOME,
                            );
                          },
                        ),
                        SizedBox(height: Get.height *0.0548,)
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              child: Visibility(
                visible: controller.failedPaymentUrl.value==true,
                maintainAnimation: true,
                maintainState: true,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 1200),
                  curve: Curves.easeInOut,
                  opacity: controller.failedPaymentUrl.value==true? 1 : 0,
                  child:   Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height,
                    decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Color(0xffF5244F),
                          Color(0xff703e08)],begin: Alignment.topCenter,end: Alignment.bottomCenter), borderRadius: BorderRadius.circular(5)),
                    child: Column(
                      children: [
                        const Spacer(),
                        Container(
                          height: Get.height * 0.35 ,
                          width: Get.width,
                          margin: const EdgeInsets.symmetric(horizontal: 50),
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15)

                          ),
                          child: const Column(crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.error_outline,size: 100,color: Colors.red,),
                              Text(
                                "Sorry your payment fail or cancel please try again !",
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: Colors.red, fontFamily: 'HindSiliguri'),
                              ),
                            ],
                          ),

                        ),
                        const Spacer(),
                        InkWell(
                          child: Container(
                            // alignment: Alignment.center,
                            // width: Get.width * 0.5,
                              margin: const EdgeInsets.all(0.0),
                              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                              decoration: BoxDecoration(
                                  gradient: const LinearGradient(colors: [Color(0xffF5244F),
                                    Color(0xffFAA64B)]), borderRadius: BorderRadius.circular(5)),
                              child: const Wrap(
                                children: [
                                  Icon(Icons.rotate_right_rounded, color: Colors.white),
                                  SizedBox(
                                    width: 4,
                                  ),
                                  Text(
                                    'Try Again ',
                                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                                  ),
                                ],
                              )),
                          onTap: () {
                            controller.failedPaymentUrl.value = false;
                            Get.back();
                          },
                        ),
                        SizedBox(height: Get.height *0.0548,)
                      ],
                    ),
                  )
                ),
              ),
            ),


          ],
        ),
      ),
    );
  }

}
