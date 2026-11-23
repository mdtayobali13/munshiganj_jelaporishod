import 'dart:async';
import 'dart:developer';
import 'dart:ui';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PaymentController extends GetxController {
  late final WebViewController webViewController;
  late final WebViewController webViewController2;

  final Completer<WebViewController> webController = Completer<WebViewController>();
  late WebResourceError webResourceError;
  var loadingPayment = true.obs;
  var successPaymentUrl = false.obs;
  var failedPaymentUrl = false.obs;
  var initialUrl = "".obs;
  int count = 0;
  @override
  void onInit() {
    super.onInit();
    log(Get.arguments.toString());
    count = 0;
    initialUrl.value = Get.arguments;
    print(initialUrl.value);
    // initializeWebViewController(Get.arguments);
    advanceViewController();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
    count = 0;
    webViewController.loadRequest(Uri.parse('about:blank'));
  }

  void advanceViewController() {
    loadingPayment.value = true;
    log("initial lunch url => : $initialUrl");
    webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {},
          onPageStarted: (String url) {
            log("start url:$url");
          },
          onPageFinished: (String url) {
            loadingPayment.value = false;
            log("finish url Link : $url");
            if (count < 4 && url.contains('&status=Success&')) {
              count++;
              print('i am ok success now realoding ');
              Future.delayed(const Duration(milliseconds: 500)).then((value) {
                webViewController.loadRequest(Uri.parse(url.toString()));
                successPaymentUrl.value = true;
                failedPaymentUrl.value = false;
              });
            } else if (count < 4 && url.contains("&status=Aborted&")) {
              count++;
              print('i am not ok realoding ');
              Future.delayed(const Duration(milliseconds: 500)).then((value) {
                webViewController.loadRequest(Uri.parse(url.toString()));
                successPaymentUrl.value = false;
                failedPaymentUrl.value = true;
              });
            } else {
              count = 0;
            }
          },
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            log("navigation url ${request.url.toString()}");
            if (request.url.startsWith('https://zpbbariamarket.freelanceritbd.com/')) {
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(initialUrl.value));
  }

  void initializeWebViewController(String url) {
    loadingPayment.value = true;
    log("message : $url");
    webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {},
          onPageStarted: (String url) {
            log("url lanceh : $url");
          },
          onPageFinished: (String url) {
            loadingPayment.value = false;
            log("finish url Link : $url");
            if (url.contains('&status=Success&')) {
              print('i am ok success ');
              successPaymentUrl.value = true;
              failedPaymentUrl.value = false;
              // controller.getData();
            } else if (url.contains("&status=Aborted&")) {
              successPaymentUrl.value = false;
              failedPaymentUrl.value = true;
            }
          },
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            if (request.url.startsWith('https://zpbbariamarket.freelanceritbd.com/')) {
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(url));
    // ..loadRequest(
    //     Uri.parse('https://payment.mynagad.com:30000/check-out/MTIzMDIyMjAzNTk2OC42ODc3NzAwMTgzNTUzOTkuSU5OMTAuMmM0Mjg1YTY2OTZhZTRkYWE2NDU'));
  }
}
