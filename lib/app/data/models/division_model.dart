
List<DivisionModel> divisionModelFromJson(dynamic str) => List<DivisionModel>.from(
    (str as List<dynamic>).map((x) => DivisionModel.fromJson(x)));

class DivisionModel {
  int? id;
  String? name;
  String? bnName;
  String? url;

  DivisionModel({
    this.id,
    this.name,
    this.bnName,
    this.url,
  });

  factory DivisionModel.fromJson(Map<String, dynamic> json) => DivisionModel(
    id: json["id"],
    name: json["name"],
    bnName: json["bn_name"],
    url: json["url"],
  );

}
