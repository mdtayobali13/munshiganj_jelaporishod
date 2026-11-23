List<ContractModel> contractModelFromJson(dynamic str) =>
    List<ContractModel>.from((str as List<dynamic>).map((x) => ContractModel.fromJson(x)));


List<MarqueModel> marqueModelFromJson(dynamic str) =>
    List<MarqueModel>.from((str as List<dynamic>).map((x) => MarqueModel.fromJson(x)));

class ContractModel {
  int? id;
  String? designation;
  String? address;
  String? phone;
  String? email;
  int? status;

  ContractModel({
    this.id,
    this.designation,
    this.address,
    this.phone,
    this.email,
    this.status,
  });

  factory ContractModel.fromJson(Map<String, dynamic> json) => ContractModel(
        id: json["id"],
        designation: json["designation"],
        address: json["address"],
        phone: json["phone"],
        email: json["email"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "designation": designation,
        "address": address,
        "phone": phone,
        "email": email,
        "status": status,
      };
}






class MarqueModel {
  int? id;
  String? name;
  String? url;
  String? text;
  int? status;

  MarqueModel({
    this.id,
    this.name,
    this.url,
    this.text,
    this.status,
  });

  factory MarqueModel.fromJson(Map<String, dynamic> json) => MarqueModel(
    id: json["id"],
    name: json["name"],
    url: json["url"],
    text: json["text"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "url": url,
    "text": text,
    "status": status,
  };
}

