import 'package:get_storage/get_storage.dart';
import 'package:market_app/app/data/models/admin_dashboard_model.dart';

class LocalCashing {
  final box = GetStorage();
  Future<void> storeMarketData(dynamic data) async {
    await box.write("market_data", data);
  }

  Future<void> deleteMarketData() async {
    await box.remove("market_data");
  }

  Future<dynamic> readMarketData() async {
    var x = await box.read("market_data");
    return x;
  }

  Future<void> storeDashboardData(dynamic data) async {
    print(data);
    await box.write("dash_data", data);
  }

  Future<void> deleteDashboardData() async {
    await box.remove("dash_data");
  }

  Future<dynamic> readDashboardData() async {
    var x = await box.read("dash_data");
    return x;
  }
}
