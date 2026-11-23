List<SubDistrictModel> subDistrictModelFromJson(dynamic str) =>
    List<SubDistrictModel>.from((str as List<dynamic>).map((x) => SubDistrictModel.fromJson(x)));

class SubDistrictModel {
  int? id;
  int? districtId;
  String? name;
  String? bnName;
  String? url;

  SubDistrictModel({
    this.id,
    this.districtId,
    this.name,
    this.bnName,
    this.url,
  });

  factory SubDistrictModel.fromJson(Map<String, dynamic> json) => SubDistrictModel(
        id: json["id"],
        districtId: json["district_id"],
        name: json["name"],
        bnName: json["bn_name"],
        url: json["url"],
      );
}
