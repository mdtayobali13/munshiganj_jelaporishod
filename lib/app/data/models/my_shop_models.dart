List<MyShopModel> myShopFromJson(dynamic str) =>
    List<MyShopModel>.from((str as List<dynamic>).map((x) => MyShopModel.fromJson(x)));

class MyShopModel {
  int? shopId;
  int? id;
  String? shopName;
  String? shopNumber;
  double? rent;
  String? marketName;
  String? marketAddress;

  MyShopModel({
    this.shopId,
    this.id,
    this.shopName,
    this.shopNumber,
    this.rent,
    this.marketName,
    this.marketAddress,
  });

  factory MyShopModel.fromJson(Map<String, dynamic> json) {
    int? parseInt(dynamic value) {
      if (value == null) return null;
      return int.tryParse(value.toString());
    }

    double? parseDouble(dynamic value) {
      if (value == null) return null;
      return double.tryParse(value.toString());
    }

    return MyShopModel(
      shopId: parseInt(json["shop_id"]),
      id: parseInt(json["id"]),
      shopName: json["shop_name"]?.toString(),
      shopNumber: json["shop_number"]?.toString(),
      rent: parseDouble(json["rent"]),
      marketName: json["market_name"]?.toString(),
      marketAddress: json["market_address"]?.toString(),
    );
  }
}
