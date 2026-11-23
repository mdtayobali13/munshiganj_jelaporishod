class AboutUsModel {
  int? id;
  String? title;
  String? photo;
  String? text;

  AboutUsModel({this.id, this.title, this.photo, this.text});

  factory AboutUsModel.fromJson(Map<String, dynamic> json) => AboutUsModel(
    id: json["id"] is int ? json["id"] : int.tryParse(json["id"].toString()),
    title: json["title"]?.toString(),
    photo: json["photo"]?.toString(),
    text: json["text"]?.toString(),
  );

  Map<String, dynamic> toJson() => {"id": id, "title": title, "photo": photo, "text": text};
}

List<MarketContactDetail> marketContactDetailFromJson(dynamic str) =>
    List<MarketContactDetail>.from((str as List<dynamic>).map((x) => MarketContactDetail.fromJson(x)));

class MarketContactDetail {
  int? id;
  String? name;
  String? designation;
  String? address;
  String? phone;
  String? email;
  int? status;
  int? priority;
  int? createdBy;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<Market> markets;

  MarketContactDetail({
    this.id,
    this.name,
    this.designation,
    this.address,
    this.phone,
    this.email,
    this.status,
    this.priority,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
    this.markets = const [],
  });

  factory MarketContactDetail.fromJson(Map<String, dynamic> json) => MarketContactDetail(
    id: json["id"],
    name: json["name"],
    designation: json["designation"],
    address: json["address"],
    phone: json["phone"],
    email: json["email"],
    status: json["status"],
    priority: json["priority"],
    createdBy: json["created_by"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    markets: json["markets"] == null ? [] : List<Market>.from(json["markets"]!.map((x) => Market.fromJson(x))),
  );
}

class Market {
  int? id;
  String? marketName;
  Pivot? pivot;

  Market({this.id, this.marketName, this.pivot});

  factory Market.fromJson(Map<String, dynamic> json) => Market(
    id: json["id"],
    marketName: json["market_name"],
    pivot: json["pivot"] == null ? null : Pivot.fromJson(json["pivot"]),
  );

  Map<String, dynamic> toJson() => {"id": id, "market_name": marketName, "pivot": pivot?.toJson()};
}

class Pivot {
  int? contactPagePersonId;
  int? marketId;

  Pivot({this.contactPagePersonId, this.marketId});

  factory Pivot.fromJson(Map<String, dynamic> json) =>
      Pivot(contactPagePersonId: json["contact_page_person_id"], marketId: json["market_id"]);

  Map<String, dynamic> toJson() => {"contact_page_person_id": contactPagePersonId, "market_id": marketId};
}
