class MarketSettingViewModel {
  int? id;
  String? fineType;
  int? fineRate;

  int? bkashActive;
  double? bkashRate;
  String? bkashNo;

  int? nagadActive;
  double? nagadRate;
  String? nagadNo;

  int? vatActive;
  double? vatRate;

  String? bankName;
  int? bankActive;
  double? bankRate;
  String? bankDraftNo;

  int? itCharge;

  int? lastDayOfPayment;

  int? firstFineMonth;
  double? firstFinePercentage;

  int? secondFineMonth;
  double? secondFinePercentage;

  int? thirdFineMonth;
  double? thirdFinePercentage;

  double? transferAmount;

  int? isActive;

  String? createdAt;
  String? updatedAt;

  MarketSettingViewModel({
    this.id,
    this.fineType,
    this.fineRate,
    this.bkashActive,
    this.bkashRate,
    this.bkashNo,
    this.nagadActive,
    this.nagadRate,
    this.nagadNo,
    this.vatActive,
    this.vatRate,
    this.bankName,
    this.bankActive,
    this.bankRate,
    this.bankDraftNo,
    this.itCharge,
    this.lastDayOfPayment,
    this.firstFineMonth,
    this.firstFinePercentage,
    this.secondFineMonth,
    this.secondFinePercentage,
    this.thirdFineMonth,
    this.thirdFinePercentage,
    this.transferAmount,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory MarketSettingViewModel.fromJson(Map<String, dynamic> json) {
    double? parseDouble(dynamic value) {
      if (value == null) return null;
      return double.tryParse(value.toString());
    }

    int? parseInt(dynamic value) {
      if (value == null) return null;
      return int.tryParse(value.toString());
    }

    return MarketSettingViewModel(
      id: parseInt(json["id"]),
      fineType: json["fine_type"]?.toString(),
      fineRate: parseInt(json["fine_rate"]),
      bkashActive: parseInt(json["bkash_active"]),
      bkashRate: parseDouble(json["bkash_rate"]),
      bkashNo: json["bkash_no"]?.toString(),
      nagadActive: parseInt(json["nagad_active"]),
      nagadRate: parseDouble(json["nagad_rate"]),
      nagadNo: json["nagad_no"]?.toString(),
      vatActive: parseInt(json["vat_active"]),
      vatRate: parseDouble(json["vat_rate"]),
      bankName: json["bank_name"]?.toString(),
      bankActive: parseInt(json["bank_active"]),
      bankRate: parseDouble(json["bank_rate"]),
      bankDraftNo: json["bank_draft_no"]?.toString(),
      itCharge: parseInt(json["it_charge"]),
      lastDayOfPayment: parseInt(json["last_day_of_payment"]),
      firstFineMonth: parseInt(json["first_fine_month"]),
      firstFinePercentage: parseDouble(json["first_fine_percentage"]),
      secondFineMonth: parseInt(json["second_fine_month"]),
      secondFinePercentage: parseDouble(json["second_fine_percentage"]),
      thirdFineMonth: parseInt(json["third_fine_month"]),
      thirdFinePercentage: parseDouble(json["third_fine_percentage"]),
      transferAmount: parseDouble(json["transfer_amount"]),
      isActive: parseInt(json["is_active"]),
      createdAt: json["created_at"]?.toString(),
      updatedAt: json["updated_at"]?.toString(),
    );
  }
}
