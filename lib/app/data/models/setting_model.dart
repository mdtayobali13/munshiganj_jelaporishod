class MarketView {
  int? id;
  String? name;
  String? slogan;
  String? eshtablished;
  String? licensecode;
  String? logo;
  String? bannar;
  String? headerurl;
  String? phone;
  String? email;
  String? address;
  String? website;
  String? metaTitle;
  String? metaDescription;
  String? metaKeywords;
  String? facebookPageUrl;
  String? favicon;
  String? timezone;
  String? road;
  String? wardNo;
  String? postOffice;
  String? upazilla;
  String? district;
  int? splashCount;

  MarketView({
    this.id,
    this.name,
    this.slogan,
    this.eshtablished,
    this.licensecode,
    this.logo,
    this.bannar,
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
    this.splashCount,
  });

  factory MarketView.fromJson(Map<String, dynamic> json) {
    int? parseInt(dynamic value) {
      if (value == null) return null;
      if (value is int) return value;
      return int.tryParse(value.toString());
    }

    return MarketView(
      id: parseInt(json["id"]),
      name: json["name"]?.toString(),
      slogan: json["slogan"]?.toString(),
      eshtablished: json["eshtablished"]?.toString(),
      licensecode: json["licensecode"]?.toString(),
      logo: json["logo"]?.toString(),
      bannar: json["bannar"]?.toString(),
      headerurl: json["headerurl"]?.toString(),
      phone: json["phone"]?.toString(),
      email: json["email"]?.toString(),
      address: json["address"]?.toString(),
      website: json["website"]?.toString(),
      metaTitle: json["meta_title"]?.toString(),
      metaDescription: json["meta_description"]?.toString(),
      metaKeywords: json["meta_keywords"]?.toString(),
      facebookPageUrl: json["facebook_page_url"]?.toString(),
      favicon: json["favicon"]?.toString(),
      timezone: json["timezone"]?.toString(),
      road: json["road"]?.toString(),
      wardNo: json["ward_no"]?.toString(),
      postOffice: json["post_office"]?.toString(),
      upazilla: json["upazilla"]?.toString(),
      district: json["district"]?.toString(),
      splashCount: parseInt(json["splash_count"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "slogan": slogan,
        "eshtablished": eshtablished,
        "licensecode": licensecode,
        "logo": logo,
        "bannar": bannar,
        "headerurl": headerurl,
        "phone": phone,
        "email": email,
        "address": address,
        "website": website,
        "meta_title": metaTitle,
        "meta_description": metaDescription,
        "meta_keywords": metaKeywords,
        "facebook_page_url": facebookPageUrl,
        "favicon": favicon,
        "timezone": timezone,
        "road": road,
        "ward_no": wardNo,
        "post_office": postOffice,
        "upazilla": upazilla,
        "district": district,
        "splash_count": splashCount,
      };
}
