import 'shop_model.dart';

class AdvancePaymentData {
  bool? status;
  Setting? setting;
  ShopModel? shop;
  List<UserM> users;
  List<String> years;
  Map<String, dynamic> months;

  AdvancePaymentData({
    this.status,
    this.setting,
    this.shop,
    this.users = const [],
    this.years = const [],
    this.months = const {},
  });

  factory AdvancePaymentData.fromJson(Map<String, dynamic> json) => AdvancePaymentData(
        status: json["status"],
        setting: Setting.fromJson(json["setting"]),
        shop: json["shop"] !=null?ShopModel.fromJson(json["shop"]):null,
        users: json["users"] != null ? List<UserM>.from(json["users"].map((x) => UserM.fromJson(x))) : [],
        years: json["years"] == null
            ? []
            : json["years"] is Map<String, dynamic>
                ? []
                : List<String>.from(json["years"].map((x) => x)),
        months: json["months"] == null ? {} : Map.from(json["months"]).map((k, v) => MapEntry<String, String>(k, v)),
      );
}

class Setting {
  int? id;
  String? fineType;
  num? fineRate;
  int? bkashActive;
  num? bkashRate;
  dynamic? bkashNo;
  int? nagadActive;
  num? nagadRate;
  String? nagadNo;
  int? vatActive;
  num? vatRate;
  String? bankName;
  int? bankActive;
  num? bankRate;
  String? bankDraftNo;
  int? itCharge;
  int? lastDayOfPayment;
  int? firstFineMonth;
  int? firstFinePercentage;
  int? secondFineMonth;
  int? secondFinePercentage;
  int? thirdFineMonth;
  int? thirdFinePercentage;
  int? transferAmount;
  int? isActive;

  Setting({
    this.id,
    this.fineType,
    this.fineRate,
    this.bkashActive,
    this.bkashRate,
    this.bkashNo,
    this.nagadActive,
    this.nagadRate,
    this.nagadNo,
    this.vatActive,
    this.vatRate,
    this.bankName,
    this.bankActive,
    this.bankRate,
    this.bankDraftNo,
    this.itCharge,
    this.lastDayOfPayment,
    this.firstFineMonth,
    this.firstFinePercentage,
    this.secondFineMonth,
    this.secondFinePercentage,
    this.thirdFineMonth,
    this.thirdFinePercentage,
    this.transferAmount,
    this.isActive,
  });

  factory Setting.fromJson(Map<String, dynamic> json) => Setting(
        id: json["id"],
        fineType: json["fine_type"],
        fineRate: json["fine_rate"],
        bkashActive: json["bkash_active"],
        bkashRate: json["bkash_rate"],
        bkashNo: json["bkash_no"],
        nagadActive: json["nagad_active"],
        nagadRate: json["nagad_rate"],
        nagadNo: json["nagad_no"],
        vatActive: json["vat_active"],
        vatRate: json["vat_rate"],
        bankName: json["bank_name"],
        bankActive: json["bank_active"],
        bankRate: json["bank_rate"],
        bankDraftNo: json["bank_draft_no"],
        itCharge: json["it_charge"],
        lastDayOfPayment: json["last_day_of_payment"],
        firstFineMonth: json["first_fine_month"],
        firstFinePercentage: json["first_fine_percentage"],
        secondFineMonth: json["second_fine_month"],
        secondFinePercentage: json["second_fine_percentage"],
        thirdFineMonth: json["third_fine_month"],
        thirdFinePercentage: json["third_fine_percentage"],
        transferAmount: json["transfer_amount"],
        isActive: json["is_active"],
      );
}

class UserM {
  int? id;
  String? name;
  String? emal;
  String? phone;
  String? nidNo;

  UserM({
    this.id,
    this.name,
    this.emal,
    this.phone,
    this.nidNo,
  });

  factory UserM.fromJson(Map<String, dynamic> json) => UserM(
        id: json["id"],
        name: json["name"],
        emal: json["emal"],
        phone: json["phone"],
        nidNo: json["nid_no"],
      );
}
