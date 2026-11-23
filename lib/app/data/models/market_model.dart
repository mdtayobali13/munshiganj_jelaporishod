List<MarketModel> marketModelFromJson(dynamic str) =>
    List<MarketModel>.from((str as List<dynamic>).map((x) => MarketModel.fromJson(x)));

class MarketModel {
  int? id;
  String? marketName;
  String? marketAddress;
  String? marketType;
  String? founderYear;
  int? howMuchFloor;
  int? howMuchShop;
  String? mouza;
  String? dagNumber;
  String? khatian;
  String? fullVolume;
  String? isUnderGround;
  String? isAllotment;
  String? isParking;
  int? isActive;
  int? rentIncrementYear;
  int? rentIncrementPercentage;
  String? remark;
  String? marketDescription;

  MarketModel({
    this.id,
    this.marketName,
    this.marketAddress,
    this.marketType,
    this.founderYear,
    this.howMuchFloor,
    this.howMuchShop,
    this.mouza,
    this.dagNumber,
    this.khatian,
    this.fullVolume,
    this.isUnderGround,
    this.isAllotment,
    this.isParking,
    this.isActive,
    this.rentIncrementYear,
    this.rentIncrementPercentage,
    this.remark,
    this.marketDescription,
  });

  factory MarketModel.fromJson(Map<String, dynamic> json) => MarketModel(
        id: json["id"] is int ? json["id"] : int.tryParse(json["id"].toString()),
        marketName: json["market_name"],
        marketAddress: json["market_address"],
        marketType: json["market_type"],
        founderYear: json["founder_year"]?.toString(),
        howMuchFloor: int.tryParse(json["how_much_floor"].toString()),
        howMuchShop: int.tryParse(json["how_much_shop"].toString()),
        mouza: json["mouza"]?.toString(),
        dagNumber: json["dag_number"]?.toString(),
        khatian: json["khatian"]?.toString(),
        fullVolume: json["full_volume"]?.toString(),
        isUnderGround: json["is_under_ground"]?.toString(),
        isAllotment: json["is_allotment"]?.toString(),
        isParking: json["is_parking"]?.toString(),
        isActive: int.tryParse(json["is_active"].toString()),
        rentIncrementYear:
            json["rent_increment_year"] == null ? null : int.tryParse(json["rent_increment_year"].toString()),
        rentIncrementPercentage: json["rent_increment_percentage"] == null
            ? null
            : int.tryParse(json["rent_increment_percentage"].toString()),
        remark: json["remark"]?.toString(),
        marketDescription: json["market_description"]?.toString(),
      );
}
