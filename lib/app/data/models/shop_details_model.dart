import 'dart:convert';
import 'advance_payment_data.dart';
import 'market_setting_model.dart';

ShopDetails shopDetailsFromJson(dynamic str) => ShopDetails.fromJson(json.decode(str));

class ShopDetails {
  bool? status;
  List<Rent> rents;
  Shop? shop;
  MarketSettingViewModel? setting;

  ShopDetails({
    this.status,
    this.rents = const [],
    this.shop,
    this.setting,
  });
  factory ShopDetails.fromJson(Map<String, dynamic> json) => ShopDetails(
        status: json["status"],
        rents: json["rents"] == null ? [] : List<Rent>.from(json["rents"].map((x) => Rent.fromJson(x))),
        shop: json["shop"] == null ? null : Shop.fromJson(json["shop"]),
        setting: json["setting"] == null ? null : MarketSettingViewModel.fromJson(json["setting"]),
      );
}

class Rent {
  int? id;
  int? shopRentPaymentId;
  int? shopId;
  int? rentUserId;
  String? rentMonth;
  String? rentYear;
  String? paymentDate;
  int? type;
  num? amount;
  String? status;
  num? fineAmount;
  double? itCharge;
  double? vatAmount;
  double? nagadFee;
  String? paymentDetails;
  Shop? shop;

  Rent({
    this.id,
    this.shopRentPaymentId,
    this.shopId,
    this.rentUserId,
    this.rentMonth,
    this.rentYear,
    this.paymentDate,
    this.type,
    this.amount,
    this.status,
    this.fineAmount,
    this.itCharge,
    this.vatAmount,
    this.nagadFee,
    this.paymentDetails,
    this.shop,
  });

  factory Rent.fromJson(Map<String, dynamic> json) {
    int? parseInt(dynamic value) => value == null ? null : int.tryParse(value.toString());

    double? parseDouble(dynamic value) => value == null ? null : double.tryParse(value.toString());

    num? parseNum(dynamic value) => value == null ? null : num.tryParse(value.toString());

    return Rent(
      id: parseInt(json["id"]),
      shopRentPaymentId: parseInt(json["shop_rent_payment_id"]),
      shopId: parseInt(json["shop_id"]),
      rentUserId: parseInt(json["rent_user_id"]),
      rentMonth: json["rent_month"]?.toString(),
      rentYear: json["rent_year"]?.toString(),
      paymentDate: json["payment_date"]?.toString(),
      type: parseInt(json["type"]),
      amount: parseNum(json["amount"]),
      status: json["status"]?.toString(),
      fineAmount: parseNum(json["fine_amount"]),
      itCharge: parseDouble(json["it_charge"]),
      vatAmount: parseDouble(json["vat_amount"]),
      nagadFee: parseDouble(json["nagad_fee"]),
      paymentDetails: json["payment_details"]?.toString(),
      shop: json["shop"] == null ? null : Shop.fromJson(json["shop"]),
    );
  }
}

class RentUser {
  int? id;
  int? shopId;
  String? userName;
  String? createDate;
  String? agreementStartDate;
  String? agreementEndDate;
  double? rentAmount;
  int? isActive; // <-- changed

  RentUser({
    this.id,
    this.shopId,
    this.userName,
    this.createDate,
    this.agreementStartDate,
    this.agreementEndDate,
    this.rentAmount,
    this.isActive,
  });

  factory RentUser.fromJson(Map<String, dynamic> json) {
    int? parseInt(dynamic value) => value == null ? null : int.tryParse(value.toString());

    double? parseDouble(dynamic value) => value == null ? null : double.tryParse(value.toString());

    return RentUser(
      id: parseInt(json["id"]),
      shopId: parseInt(json["shop_id"]),
      userName: json["user_name"]?.toString(),
      createDate: json["create_date"]?.toString(),
      agreementStartDate: json["agreement_start_date"]?.toString(),
      agreementEndDate: json["agreement_end_date"]?.toString(),
      rentAmount: parseDouble(json["rent_amount"]),
      isActive: parseInt(json["is_active"]),
    );
  }
}

class Shop {
  int? id;
  String? shopName;
  String? shopNumber;
  String? marketName;
  String? marketAddress;

  int? shopFloor;

  double? shopWidth;
  double? shopLength;
  double? totalVolume;

  String? rentType;
  double? rentAmount;
  double? shopAdvance;
  double? shopTax;
  double? shopVat;

  String? isAllotment;

  String? allotmentStart;
  String? allotmentEnd;

  String? createDate;

  dynamic remark;
  String? description;

  int? isActive;

  RentUser? rentUser;

  Shop({
    this.id,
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
    this.allotmentStart,
    this.allotmentEnd,
    this.createDate,
    this.remark,
    this.description,
    this.isActive,
    this.rentUser,
  });

  factory Shop.fromJson(Map<String, dynamic> json) {
    int? parseInt(dynamic value) => value == null ? null : int.tryParse(value.toString());

    double? parseDouble(dynamic value) => value == null ? null : double.tryParse(value.toString());

    return Shop(
      id: parseInt(json["id"]),
      shopName: json["shop_name"]?.toString(),
      shopNumber: json["shop_number"]?.toString(),
      marketName: json["market_name"]?.toString(),
      marketAddress: json["market_address"]?.toString(),
      shopFloor: parseInt(json["shop_floor"]),
      shopWidth: parseDouble(json["shop_width"]),
      shopLength: parseDouble(json["shop_length"]),
      totalVolume: parseDouble(json["total_volume"]),
      rentType: json["rent_type"]?.toString(),
      rentAmount: parseDouble(json["rent_amount"]),
      shopAdvance: parseDouble(json["shop_advance"]),
      shopTax: parseDouble(json["shop_tax"]),
      shopVat: parseDouble(json["shop_vat"]),
      isAllotment: json["is_allotment"]?.toString(),
      allotmentStart: json["allotment_start"]?.toString(),
      allotmentEnd: json["allotment_end"]?.toString(),
      createDate: json["create_date"]?.toString(),
      remark: json["remark"],
      description: json["description"]?.toString(),
      isActive: parseInt(json["is_active"]),
      //rentUser: json["rent_user"] == null ? null : RentUser.fromJson(json["rent_user"]),
    );
  }
}
