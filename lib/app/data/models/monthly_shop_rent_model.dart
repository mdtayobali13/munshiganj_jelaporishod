import 'package:market_app/app/data/models/shop_details_model.dart';
import 'handover_info_model.dart';
import 'handover_model.dart';

List<MonthlyShopRentModel> monthlyShopRentModelFromJson(dynamic str) => List<MonthlyShopRentModel>.from((str as List<dynamic>).map((x) => MonthlyShopRentModel.fromJson(x)));

class RentResponse {
  List<MonthlyShopRentModel>? data;
  Links? links;
  Meta? meta;

  RentResponse({
    this.data,
    this.links,
    this.meta,
  });

  factory RentResponse.fromJson(Map<String, dynamic> json) => RentResponse(
        data: json["data"] == null || json["data"] == [] ? [] : List<MonthlyShopRentModel>.from(json["data"].map((x) => MonthlyShopRentModel.fromJson(x))),
        links: Links.fromJson(json["links"]),
        meta: Meta.fromJson(json["meta"]),
      );
}

class MonthlyShopRentModel {
  int? id;
  dynamic shopRentPaymentId;
  int? shopId;
  int? rentUserId;
  String? rentMonth;
  String? rentYear;
  String? paymentDate;
  int? type;
  num? amount;
  String? status;
  User? paidTo;
  num? fineAmount;
  num? itCharge;
  num? vatAmount;
  PaymentDetails? paymentDetails;
  Shop? shop;
  User? rentUser;

  MonthlyShopRentModel({
    this.id,
    this.shopRentPaymentId,
    this.shopId,
    this.rentUserId,
    this.rentMonth,
    this.vatAmount,
    this.rentYear,
    this.paymentDate,
    this.type,
    this.amount,
    this.status,
    this.paidTo,
    this.fineAmount,
    this.itCharge,
    this.paymentDetails,
    this.shop,
    this.rentUser,
  });

  factory MonthlyShopRentModel.fromJson(Map<String, dynamic> json) => MonthlyShopRentModel(
        id: json["id"],
        shopRentPaymentId: json["shop_rent_payment_id"],
        shopId: json["shop_id"],
        rentUserId: json["rent_user_id"],
        rentMonth: json["rent_month"],
        rentYear: json["rent_year"],
        paymentDate: json["payment_date"],
        vatAmount: json["vat_amount"],
        type: json["type"],
        amount: json["amount"],
        status: json["status"],
        paidTo: json["paid_to"] != null ? User.fromJson(json["paid_to"]) : User(), //json["paid_to"],
        fineAmount: json["fine_amount"],
        itCharge: json["it_charge"],
        paymentDetails: json["payment_details"] == null ? PaymentDetails() : PaymentDetails.fromJson(json["payment_details"]),
        shop: Shop.fromJson(json["shop"]),
        rentUser: User.fromJson(json["rent_user"]),
      );
}

class PaymentDetails {
  int? id;
  String? paymentMethod;
  String? payOrderNo;
  String? bankName;
  String? branchName;
  String? payOrderImage;
  String? mfsNumber;
  String? mfsTransactionId;
  String? mfsReference;
  String? receiptNo;
  String? date;
  num? amount;
  int? status;

  PaymentDetails({
    this.id,
    this.paymentMethod,
    this.payOrderNo,
    this.bankName,
    this.branchName,
    this.payOrderImage,
    this.mfsNumber,
    this.mfsTransactionId,
    this.mfsReference,
    this.receiptNo,
    this.date,
    this.amount,
    this.status,
  });

  factory PaymentDetails.fromJson(Map<String, dynamic> json) => PaymentDetails(
        id: json["id"],
        paymentMethod: json["payment_method"],
        payOrderNo: json["pay_order_no"],
        bankName: json["bank_name"],
        branchName: json["branch_name"],
        payOrderImage: json["pay_order_image"],
        mfsNumber: json["mfs_number"],
        mfsTransactionId: json["mfs_transaction_id"],
        mfsReference: json["mfs_reference"],
        receiptNo: json["receipt_no"],
        date: json["date"],
        amount: json["amount"],
        status: json["status"],
      );
}
