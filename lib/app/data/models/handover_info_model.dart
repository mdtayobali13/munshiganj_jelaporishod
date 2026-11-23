import 'package:market_app/app/data/models/shop_details_model.dart';
import 'my_shop_models.dart';
import 'market_setting_model.dart';
List<User>userallList(dynamic s)=>List.from((s as List<dynamic>).map((e) => User.fromJson(e)));
class HandoverInfo {
  bool? status;
  MyShopModel? details;
  List<User>? users;
  MarketSettingViewModel? setting;

  HandoverInfo({
    this.status,
    this.details,
    this.users,
    this.setting,
  });

  factory HandoverInfo.fromJson(Map<String, dynamic> json) => HandoverInfo(
        status: json["status"],
        details: json["details"] == null ? null : MyShopModel.fromJson(json["details"]),
        users: List<User>.from(json["users"].map((x) => User.fromJson(x))),
        setting: json["setting"] == null ? null : MarketSettingViewModel.fromJson(json["setting"]),
      );
}

class User {
  int? id;
  String? name;
  String? phone;
  String? photo;

  User({this.id, this.name,  this.phone, this.photo});

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        name: json["name"],
        phone: json["phone"],
        photo: json["photo"],
      );
}
