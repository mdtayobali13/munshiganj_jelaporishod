class ShopPaymentDetails {
  List<Datum> data;
  String? total;
  String? nagadFee;

  ShopPaymentDetails({
    this.data = const [],
    this.total,
    this.nagadFee,
  });

  factory ShopPaymentDetails.fromJson(Map<String, dynamic> json) {
    return ShopPaymentDetails(
      data: json["data"] == null
          ? []
          : List<Datum>.from(
              json["data"].map((x) => Datum.fromJson(x)),
            ),
      total: json["total"]?.toString(),
      nagadFee: json["nagad_fee"]?.toString(),
    );
  }
}

class Datum {
  String? date;
  double? amount;
  int? monthlyShopRentId;
  double? fineAmount;
  double? itCharge;
  double? vat;

  Datum({
    this.date,
    this.amount,
    this.monthlyShopRentId,
    this.fineAmount,
    this.itCharge,
    this.vat,
  });

  factory Datum.fromJson(Map<String, dynamic> json) {
    return Datum(
      date: json["date"]?.toString(),
      amount: json["amount"] == null ? null : double.tryParse(json["amount"].toString()),
      monthlyShopRentId:
          json["monthly_shop_rent_id"] == null ? null : int.tryParse(json["monthly_shop_rent_id"].toString()),
      fineAmount: json["fine_amount"] == null ? null : double.tryParse(json["fine_amount"].toString()),
      itCharge: json["it_charge"] == null ? null : double.tryParse(json["it_charge"].toString()),
      vat: json["vat"] == null ? null : double.tryParse(json["vat"].toString()),
    );
  }
}
