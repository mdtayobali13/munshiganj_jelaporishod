// To parse this JSON data, do
//
//     final invoiceModel = invoiceModelFromJson(jsonString);

import 'dart:convert';
import 'package:market_app/app/data/models/district_model.dart';
import 'package:market_app/app/data/models/division_model.dart';
import 'package:market_app/app/data/models/shop_details_model.dart';
import 'package:market_app/app/data/models/subdistrict_model.dart';

InvoiceModel invoiceModelFromJson(String str) => InvoiceModel.fromJson(json.decode(str));

class InvoiceModel {
  int? id;
  int? shopRentPaymentId;
  int? shopId;
  int? rentUserId;
  String ?rentMonth;
  String? rentYear;
  dynamic paymentDate;
  int ?type;
  int ?amount;
  String? status;
  dynamic paidTo;
  int ?fineAmount;
  double? itCharge;
  double? vatAmount;
  String? nagadFee;
  PaymentDetails? paymentDetails;
  Shop ?shop;
  InvoiceModelRentUser? rentUser;

  InvoiceModel({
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
    this.paidTo,
    this.fineAmount,
    this.itCharge,
    this.vatAmount,
    this.nagadFee,
    this.paymentDetails,
    this.shop,
    this.rentUser,
  });

  factory InvoiceModel.fromJson(Map<String, dynamic> json) => InvoiceModel(
    id: json["id"],
    shopRentPaymentId: json["shop_rent_payment_id"],
    shopId: json["shop_id"],
    rentUserId: json["rent_user_id"],
    rentMonth: json["rent_month"],
    rentYear: json["rent_year"],
    paymentDate: json["payment_date"],
    type: json["type"],
    amount: json["amount"],
    status: json["status"],
    paidTo: json["paid_to"],
    fineAmount: json["fine_amount"],
    itCharge: json["it_charge"].toDouble(),
    vatAmount: json["vat_amount"].toDouble(),
    nagadFee: json["nagad_fee"],
    paymentDetails: PaymentDetails.fromJson(json["payment_details"]),
    shop: Shop.fromJson(json["shop"]),
    rentUser: InvoiceModelRentUser.fromJson(json["rent_user"]),
  );


}

class PaymentDetails {
  int? id;
  String? paymentMethod;
  dynamic payOrderNo;
  dynamic bankName;
  dynamic branchName;
  dynamic payOrderImage;
  dynamic mfsNumber;
  dynamic mfsTransactionId;
  dynamic mfsReference;
  dynamic receiptNo;
  String? date;
  double? amount;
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
    date:json["date"],
    amount: json["amount"].toDouble(),
    status: json["status"],
  );


}

class InvoiceModelRentUser {
  int? id;
  String? name;
  String ?emal;
  String ?phone;
  String ?nidNo;
  String ?nidImage;
  String? photo;
  dynamic passportNo;
  String ?birthCertificateNo;
  DateTime? dateOfBirth;
  String ?fatherName;
  int ?fatherOrHusband;
  String? motherName;
  String? gender;
  dynamic designation;
  dynamic signature;
  dynamic religion;
  DivisionModel? preDivision;
  DistrictModel? preDistrict;
  SubDistrictModel? preUpazila;
  String ?preAddress;
  DivisionModel? perDivision;
  DistrictModel? perDistrict;
  SubDistrictModel ?perUpazila;
  String ?perAddress;
  int ?isActive;

  InvoiceModelRentUser({
    this.id,
    this.name,
    this.emal,
    this.phone,
    this.nidNo,
    this.nidImage,
    this.photo,
    this.passportNo,
    this.birthCertificateNo,
    this.dateOfBirth,
    this.fatherName,
    this.fatherOrHusband,
    this.motherName,
    this.gender,
    this.designation,
    this.signature,
    this.religion,
    this.preDivision,
    this.preDistrict,
    this.preUpazila,
    this.preAddress,
    this.perDivision,
    this.perDistrict,
    this.perUpazila,
    this.perAddress,
    this.isActive,
  });

  factory InvoiceModelRentUser.fromJson(Map<String, dynamic> json) => InvoiceModelRentUser(
    id: json["id"],
    name: json["name"],
    emal: json["emal"],
    phone: json["phone"],
    nidNo: json["nid_no"],
    nidImage: json["nid_image"],
    photo: json["photo"],
    passportNo: json["passport_no"],
    birthCertificateNo: json["birth_certificate_no"],
    dateOfBirth: DateTime.parse(json["date_of_birth"]),
    fatherName: json["father_name"],
    fatherOrHusband: json["father_or_husband"],
    motherName: json["mother_name"],
    gender: json["gender"],
    designation: json["designation"],
    signature: json["signature"],
    religion: json["religion"],
    preDivision: DivisionModel.fromJson(json["pre_division"]),
    preDistrict: DistrictModel.fromJson(json["pre_district"]),
    preUpazila: SubDistrictModel.fromJson(json["pre_upazila"]),
    preAddress: json["pre_address"],
    perDivision: DivisionModel.fromJson(json["per_division"]),
    perDistrict: DistrictModel.fromJson(json["per_district"]),
    perUpazila: SubDistrictModel.fromJson(json["per_upazila"]),
    perAddress: json["per_address"],
    isActive: json["is_active"],
  );


}



class ShopRentUser {
  int ?id;
  int? shopId;
  String ?userName;
  String ?createDate;
  String? agreementStartDate;
  String? agreementEndDate;
  int ?rentAmount;
  int? isActive;

  ShopRentUser({
    this.id,
    this.shopId,
    this.userName,
    this.createDate,
    this.agreementStartDate,
    this.agreementEndDate,
    this.rentAmount,
    this.isActive,
  });

  factory ShopRentUser.fromJson(Map<String, dynamic> json) => ShopRentUser(
    id: json["id"],
    shopId: json["shop_id"],
    userName: json["user_name"],
    createDate: json["create_date"],
    agreementStartDate: json["agreement_start_date"],
    agreementEndDate:json["agreement_end_date"],
    rentAmount: json["rent_amount"],
    isActive: json["is_active"],
  );


}
