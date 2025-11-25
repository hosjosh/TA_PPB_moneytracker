class RingkasanModel {
  final int saldo;
  final String bulan;
  final int totalIncomeBulanIni;
  final int totalExpenseBulanIni;

  RingkasanModel({
    required this.saldo,
    required this.bulan,
    required this.totalIncomeBulanIni,
    required this.totalExpenseBulanIni,
  });

  factory RingkasanModel.fromJson(Map<String, dynamic> json) {
    return RingkasanModel(
      saldo: json['saldo'] ?? 0,
      bulan: json['bulan'] ?? '',
      totalIncomeBulanIni: json['total_income_bulan_ini'] ?? 0,
      totalExpenseBulanIni: json['total_expense_bulan_ini'] ?? 0,
    );
  }
}