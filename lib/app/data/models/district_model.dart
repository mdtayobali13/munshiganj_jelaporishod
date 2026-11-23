List<DistrictModel> districtModelFromJson(dynamic str) =>
    List<DistrictModel>.from( (str as List<dynamic>).map((x) => DistrictModel.fromJson(x)));

class DistrictModel {
  int? id;
  int? divisionId;
  String? name;
  String? bnName;
  String? lat;
  String? lon;
  String? url;

  DistrictModel({
    this.id,
    this.divisionId,
    this.name,
    this.bnName,
    this.lat,
    this.lon,
    this.url,
  });

  factory DistrictModel.fromJson(Map<String, dynamic> json) => DistrictModel(
        id: json["id"],
        divisionId: json["division_id"],
        name: json["name"],
        bnName: json["bn_name"],
        lat: json["lat"],
        lon: json["lon"],
        url: json["url"],
      );
}
