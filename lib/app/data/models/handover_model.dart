import 'handover_info_model.dart';
import 'shop_model.dart';

List<HandoverModel> handoverModelFromJson(dynamic str) => List<HandoverModel>.from((str as List<dynamic>).map((x) => HandoverModel.fromJson(x)));

class HandoverResponse {
  List<HandoverModel>? data;
  Links? links;
  Meta? meta;

  HandoverResponse({
    this.data,
    this.links,
    this.meta,
  });

  factory HandoverResponse.fromJson(Map<String, dynamic> json) => HandoverResponse(
        data: json["data"] == null || json["data"] == [] ? [] : List<HandoverModel>.from(json["data"].map((x) => HandoverModel.fromJson(x))),
        links: Links.fromJson(json["links"]),
        meta: Meta.fromJson(json["meta"]),
      );
}


/*
  "first": "https://market-app.bbvigilancebd.com/api/admin/handover/all-approved-list?page=1",
   "last": "https://market-app.bbvigilancebd.com/api/admin/handover/all-approved-list?page=1",
 */

class HandoverModel {
  int? id;
  String? transferType;
  ShopModel? shop;
  User? currentUser;
  User? requestedUser;
  int? transferAmount;
  String? transferDate;
  String? reason;
  User? requestAcceptBy;
  String? acceptDate;
  String? transferFeePaymentBy;
  String? status;

  HandoverModel({
    this.id,
    this.transferType,
    this.shop,
    this.currentUser,
    this.requestedUser,
    this.transferAmount,
    this.transferDate,
    this.reason,
    this.requestAcceptBy,
    this.acceptDate,
    this.transferFeePaymentBy,
    this.status,
  });

  factory HandoverModel.fromJson(Map<String, dynamic> json) => HandoverModel(
        id: json["id"],
        transferType: json["transfer_type"],
        shop: ShopModel.fromJson(json["shop"]),
        currentUser: User.fromJson(json["current_user"]),
        requestedUser: json["requested_user"] != null ? User.fromJson(json["requested_user"]) : User(),
        transferAmount: json["transfer_amount"],
        transferDate: json["transfer_date"],
        reason: json["reason"],
        requestAcceptBy: json["request_accept_by"] != null ? User.fromJson(json["request_accept_by"]) : User(),
        acceptDate: json["accept_date"],
        transferFeePaymentBy: json["transfer_fee_payment_by"],
        status: json["status"],
      );
}

class Meta {
  int? currentPage;
  int? from;
  int? lastPage;
  String? path;
  Meta({this.currentPage, this.from, this.lastPage, this.path});

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
        currentPage: json["current_page"],
        from: json["from"],
        lastPage: json["last_page"],
        path: json["path"],
      );
}

class Links {
  String? first;
  String? last;
  dynamic prev;
  dynamic next;

  Links({
    this.first,
    this.last,
    this.prev,
    this.next,
  });

  factory Links.fromJson(Map<String, dynamic> json) => Links(
        first: json["first"],
        last: json["last"],
        prev: json["prev"],
        next: json["next"],
      );
}
