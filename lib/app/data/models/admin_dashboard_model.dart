
class AdminDashboardModel {
  bool? status;
  int? totalMarket;
  int? totalShop;
  num ?totalIncomeMonthly;
  num ?totalExpenseMonthly;
  int? totalUser;

  AdminDashboardModel({
    this.status,
    this.totalMarket,
    this.totalShop,
    this.totalUser,
    this.totalIncomeMonthly,
    this.totalExpenseMonthly,
  });

  factory AdminDashboardModel.fromJson(Map<String, dynamic> json) => AdminDashboardModel(
    status: json["status"],
    totalMarket: json["total_market"],
    totalShop: json["total_shop"],
    totalIncomeMonthly: json["total_income_monthly"],
    totalExpenseMonthly: json["total_expense_monthly"],
    totalUser: int.tryParse(json["total_user"].toString())??0,
  );

}
