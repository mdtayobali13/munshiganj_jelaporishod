// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:webview_flutter/webview_flutter.dart';
//
// import '../controllers/customer_home_controller.dart';
//
// class PaymentGateAway extends StatelessWidget {
//   final String url;
//   final CustomerHomeController _controller = Get.put(CustomerHomeController());
//   PaymentGateAway({Key? key, required this.url}) {
//     _controller.initializeWebViewController(url);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       //appBar: AppBar(title: const Text('Flutter Simple Example')),
//       body: Stack(
//         children: [
//           SizedBox(
//               width: MediaQuery.of(context).size.width,
//               height: MediaQuery.of(context).size.height,
//             child: WebViewWidget(
//                 controller: _controller.webViewController),
//           ),
//           // (controller.loadingPayment.value)
//           //     ? Container(
//           //   color: Colors.white,
//           //   width: MediaQuery.of(context).size.width,
//           //   height: MediaQuery.of(context).size.height,
//           //   child: const Center(
//           //     child: SpinKitThreeBounce(
//           //       color: Colors.black,
//           //       size: 30.0,
//           //     ),
//           //   ),
//           // )
//           //     : Center(),
//           // (controller.responseStatus != AppConst.STATUS_LOADING)
//           //     ? const Text('response')
//           //     : Container(),
//           // if (controller.successPaymentUrl.value)
//           //   Positioned(
//           //     bottom: Get.width / 10.275,
//           //     left: Get.width / 3.58,
//           //     child: InkWell(
//           //       child: Container(
//           //         // alignment: Alignment.center,
//           //         // width: Get.width * 0.5,
//           //           margin: const EdgeInsets.all(0.0),
//           //           padding: const EdgeInsets.symmetric(
//           //               horizontal: 30, vertical: 12),
//           //           decoration: BoxDecoration(
//           //             //color: AppColors.buttonColor,S
//           //               gradient: LinearGradient(colors: [
//           //                 HexColor('#F5244F'),
//           //                 HexColor('#FAA64B'),
//           //               ]),
//           //               borderRadius: BorderRadius.circular(5)),
//           //           child: Wrap(
//           //             children: const [
//           //               Text(
//           //                 'Go To Home ',
//           //                 style: TextStyle(
//           //                     color: Colors.white,
//           //                     fontWeight: FontWeight.bold,
//           //                     fontSize: 18),
//           //               ),
//           //               Icon(Icons.arrow_forward_outlined,
//           //                   color: Colors.white)
//           //             ],
//           //           )),
//           //       onTap: ()  {
//           //         controller.successPaymentUrl.value=false;
//           //         Get.offAllNamed(
//           //           Routes.HOME, );
//           //       },
//           //     ),
//           //   ),
//           // if (controller.failedPaymentUrl.value)
//           //   Positioned(
//           //       bottom: Get.width / 10.275,
//           //       left: Get.width / 3.58,
//           //       child: InkWell(
//           //         child: Container(
//           //           // alignment: Alignment.center,
//           //           // width: Get.width * 0.5,
//           //             margin: const EdgeInsets.all(0.0),
//           //             padding: const EdgeInsets.symmetric(
//           //                 horizontal: 30, vertical: 12),
//           //             decoration: BoxDecoration(
//           //               //color: AppColors.buttonColor,S
//           //                 gradient: LinearGradient(colors: [
//           //                   HexColor('#F5244F'),
//           //                   HexColor('#FAA64B'),
//           //                 ]),
//           //                 borderRadius: BorderRadius.circular(5)),
//           //             child: Wrap(
//           //               children: const [
//           //                 Icon(Icons.rotate_right_rounded,
//           //                     color: Colors.white),
//           //                 SizedBox(
//           //                   width: CcdDimens.space4,
//           //                 ),
//           //                 Text(
//           //                   'Try Again ',
//           //                   style: TextStyle(
//           //                       color: Colors.white,
//           //                       fontWeight: FontWeight.bold,
//           //                       fontSize: 18),
//           //                 ),
//           //               ],
//           //             )),
//           //         onTap: ()  {
//           //           controller.failedPaymentUrl.value=false;
//           //           Get.back();
//           //         },
//           //       ))
//         ],
//
//       ),
//     );
//   }
// }
