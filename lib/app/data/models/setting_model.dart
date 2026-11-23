

class MarketView {
  int? id;
  String ?name;
  String ?slogan;
  String ?eshtablished;
  String ?licensecode;
  String? logo;
  String? headerurl;
  String? phone;
  String ?email;
  String? address;
  String ?website;
  String? metaTitle;
  String? metaDescription;
  String ?metaKeywords;
  String ?facebookPageUrl;
  String ?favicon;
  String ?timezone;
  String ?road;
  String? wardNo;
  String? postOffice;
  String? upazilla;
  String? district;


  MarketView({
    this.id,
    this.name,
    this.slogan,
    this.eshtablished,
    this.licensecode,
    this.logo,
    this.headerurl,
    this.phone,
    this.email,
    this.address,
    this.website,
    this.metaTitle,
    this.metaDescription,
    this.metaKeywords,
    this.facebookPageUrl,
    this.favicon,
    this.timezone,
    this.road,
    this.wardNo,
    this.postOffice,
    this.upazilla,
    this.district,

  });

  factory MarketView.fromJson(Map<String, dynamic> json) => MarketView(
    id: json["id"],
    name: json["name"],
    slogan: json["slogan"],
    eshtablished: json["eshtablished"],
    licensecode: json["licensecode"],
    logo: json["logo"],
    headerurl: json["headerurl"],
    phone: json["phone"],
    email: json["email"],
    address: json["address"],
    website: json["website"],
    metaTitle: json["meta_title"],
    metaDescription: json["meta_description"],
    metaKeywords: json["meta_keywords"],
    facebookPageUrl: json["facebook_page_url"],
    favicon: json["favicon"],
    timezone: json["timezone"],
    road: json["road"],
    wardNo: json["ward_no"],
    postOffice: json["post_office"],
    upazilla: json["upazilla"],
    district: json["district"],

  );
}
