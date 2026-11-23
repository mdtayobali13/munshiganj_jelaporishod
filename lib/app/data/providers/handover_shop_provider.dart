import 'dart:io';
import 'package:get/get.dart';
import 'package:market_app/app/data/api_confiq.dart';
import 'package:market_app/app/data/models/handover_model.dart';
import 'package:path_provider/path_provider.dart';
import '../../../main.dart';
import 'package:http/http.dart' as http;

class HandoverShopProvider extends GetConnect {
  late Map<String, String> headerData = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'Authorization': 'Bearer ${pref.getString('user_token')}',
  };

  @override
  void onInit() async {
    httpClient.baseUrl = 'YOUR-API-URL';
  }

  Future<List<HandoverModel>> getAllHandoverData(String url) async {
    print(url);
    try {
      Response response = await get(url, headers: headerData);
      print(response.body);
      if (response.statusCode == 200) {
        // return handoverModelFromJson(response.body["data"]);
        return handoverModelFromJson(response.body["data"]);
      }
    } catch (exception) {
      print('$exception');
    }
    return [];
  }

  Future<HandoverResponse?> getHandoverResponse(String url) async {
    print(url);
    try {
      Response response = await get(url, headers: headerData);
      print(response.body);
      if (response.statusCode == 200) {
        // return handoverModelFromJson(response.body["data"]);
        return HandoverResponse.fromJson(response.body);
      }
    } catch (exception) {
      print('$exception');
    }
    return null;
  }

  Future<String> downloadFile({required int id, required String name}) async {
    String getUrl = "${ApiConfig.warishHandoverPdf}$id/pdf";
    print(getUrl);
    try {
      final response = await http.get(Uri.parse(getUrl), headers: {'Authorization': 'Bearer ${pref.getString('user_token')}'});

      if (response.statusCode == 200) {
        final bytes = response.bodyBytes;
        final dir = await getDownloadPath();
        final file = File('${dir?.path}/warish_$name.pdf');
        await file.writeAsBytes(bytes);
        //Helpers.showMessage(title: 'Successfully Downloaded', message: 'File saved to Download/warish_$name.pdf', duration: 4);
        print('file saved Download/warish_$name.pdf');

        // OpenFile.open('${dir?.path}/warish_$name.pdf');
        return '${dir?.path}/warish_$name.pdf';
      } else {
        print('can not access');
      }
    } catch (exception) {
      print('$exception');
      //return false;
    }
    return " ";
  }

  Future<Directory?> getDownloadPath() async {
    Directory? directory;
    try {
      if (Platform.isIOS) {
        directory = await getApplicationDocumentsDirectory();
      } else {
        directory = Directory('/storage/emulated/0/Download');
        if (!await directory.exists()) {
          directory = await getExternalStorageDirectory();
        }
      }
    } catch (err) {
      print("Cannot get download folder path");
    }
    return directory;
  }
}
