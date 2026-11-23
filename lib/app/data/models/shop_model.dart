List<ShopModel> shopModelFromJson(dynamic str) =>
    List<ShopModel>.from((str as List<dynamic>).map((x) => ShopModel.fromJson(x)));

class ShopModel {
  int? id;
  String? shopName;
  String? shopNumber;
  String? marketName;
  String? marketAddress;
  String? shopFloor;
  num? shopWidth;
  num? shopLength;
  num? totalVolume;
  String? rentType;
  num? rentAmount;
  num? shopAdvance;
  num? shopTax;
  num? shopVat;
  String? isAllotment;
  String? remark;
  String? description;
  int? isActive;
  String? allotmentStart;
  String? allotmentEnd;
  CurrentRentUser? rentUser;

  ShopModel(
      {this.id,
      this.shopName,
      this.shopNumber,
      this.marketName,
      this.marketAddress,
      this.shopFloor,
      this.shopWidth,
      this.shopLength,
      this.totalVolume,
      this.rentType,
      this.rentAmount,
      this.shopAdvance,
      this.shopTax,
      this.shopVat,
      this.isAllotment,
      this.remark,
      this.description,
      this.isActive,
      this.allotmentEnd,
      this.rentUser,
      this.allotmentStart});

  factory ShopModel.fromJson(Map<String, dynamic> json) => ShopModel(
        id: json["id"],
        shopName: json["shop_name"],
        shopNumber: json["shop_number"],
        marketName: json["market_name"],
        marketAddress: json["market_address"],
        shopFloor: json["shop_floor"],
        shopWidth: json["shop_width"],
        shopLength: json["shop_length"],
        totalVolume: json["total_volume"],
        rentType: json["rent_type"],
        rentAmount: json["rent_amount"],
        shopAdvance: json["shop_advance"],
        shopTax: json["shop_tax"],
        shopVat: json["shop_vat"],
        isAllotment: json["is_allotment"],
        remark: json["remark"],
        description: json["description"],
        isActive: json["is_active"],
        allotmentStart: json["allotment_start"],
        allotmentEnd: json["allotment_end"],
        rentUser: json["rent_user"] != null ? CurrentRentUser.fromJson(json["rent_user"]) : null,
      );
}

class CurrentRentUser {
  int? id;
  int? shopId;
  int? rentUserId;
  String? createDate;
  String? agreementStartDate;
  String? agreementEndDate;
  num? rentAmount;
  num? shopAdvance;
  num? shopTax;
  int? isActive;

  CurrentRentUser({
    this.id,
    this.shopId,
    this.rentUserId,
    this.createDate,
    this.agreementStartDate,
    this.agreementEndDate,
    this.rentAmount,
    this.shopAdvance,
    this.shopTax,
    this.isActive,
  });

  factory CurrentRentUser.fromJson(Map<String, dynamic> json) => CurrentRentUser(
        id: json["id"],
        shopId: json["shop_id"],
        rentUserId: json["rent_user_id"],
        createDate: json["create_date"],
        agreementStartDate: json["agreement_start_date"],
        agreementEndDate: json["agreement_end_date"],
        rentAmount: json["rent_amount"],
        shopAdvance: json["shop_advance"],
        shopTax: json["shop_tax"],
        isActive: json["is_active"],
      );
}
