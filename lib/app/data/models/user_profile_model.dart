List<UserProfile> userModelFromJson(dynamic str) =>
    List<UserProfile>.from((str as List<dynamic>).map((x) => UserProfile.fromJson(x)));

class UserProfile {
  int? id;
  String? name;
  String? emal;
  String? phone;
  String? nidNo;
  String? nidImage;
  String? photo;
  String? passportNo;
  String? birthCertificateNo;
  String? dateOfBirth;
  String? fatherName;
  int? fatherOrHusband;
  String? motherName;
  String? gender;
  String? designation;
  String? signature;
  String? religion;
  PerDivision? preDivision;
  District? preDistrict;
  PreUpazila? preUpazila;
  String? preAddress;
  PerDivision? perDivision;
  District? perDistrict;
  PerDivision? perUpazila;
  String? perAddress;
  int? isActive;
  UserProfile({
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

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
        id: json["id"],
        name: json["name"],
        emal: json["emal"],
        phone: json["phone"],
        nidNo: json["nid_no"],
        nidImage: json["nid_image"],
        photo: json["photo"],
        passportNo: json["passport_no"]?.toString(),
        birthCertificateNo: json["birth_certificate_no"],
        dateOfBirth: json["date_of_birth"],
        fatherName: json["father_name"],
        fatherOrHusband: json["father_or_husband"] != null ? int.tryParse(json["father_or_husband"].toString()) : null,
        motherName: json["mother_name"],
        gender: json["gender"],
        designation: json["designation"],
        signature: json["signature"],
        religion: json["religion"],

        // Fixing correct null checks for nested objects
        preDivision: json["pre_division"] != null ? PerDivision.fromJson(json["pre_division"]) : null,
        preDistrict: json["pre_district"] != null ? District.fromJson(json["pre_district"]) : null,
        preUpazila: json["pre_upazila"] != null ? PreUpazila.fromJson(json["pre_upazila"]) : null,
        preAddress: json["pre_address"],

        perDivision: json["per_division"] != null ? PerDivision.fromJson(json["per_division"]) : null,
        perDistrict: json["per_district"] != null ? District.fromJson(json["per_district"]) : null,
        perUpazila: json["per_upazila"] != null ? PerDivision.fromJson(json["per_upazila"]) : null,
        perAddress: json["per_address"],

        isActive: json["is_active"] != null ? int.tryParse(json["is_active"].toString()) : null,
      );
}

class District {
  int? id;
  int? divisionId;
  String? name;
  String? bnName;
  String? url;

  District({
    this.id,
    this.divisionId,
    this.name,
    this.bnName,
    this.url,
  });

  factory District.fromJson(Map<String, dynamic> json) => District(
        id: json["id"],
        divisionId: json["division_id"],
        name: json["name"],
        bnName: json["bn_name"],
        url: json["url"],
      );
}

class PerDivision {
  int? id;
  String? name;
  String? bnName;
  String? url;
  int? districtId;

  PerDivision({
    this.id,
    this.name,
    this.bnName,
    this.url,
    this.districtId,
  });

  factory PerDivision.fromJson(Map<String, dynamic> json) => PerDivision(
        id: json["id"],
        name: json["name"],
        bnName: json["bn_name"],
        url: json["url"],
        districtId: json["district_id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "bn_name": bnName,
        "url": url,
        "district_id": districtId,
      };
}

class PreUpazila {
  int? id;
  int? districtId;
  String? name;
  String? bnName;
  String? url;

  PreUpazila({
    this.id,
    this.districtId,
    this.name,
    this.bnName,
    this.url,
  });

  factory PreUpazila.fromJson(Map<String, dynamic> json) => PreUpazila(
        id: json["id"],
        districtId: json["district_id"],
        name: json["name"],
        bnName: json["bn_name"],
        url: json["url"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "district_id": districtId,
        "name": name,
        "bn_name": bnName,
        "url": url,
      };
}
