class TransactionModel {
  final int id;
  final String tipe;
  final String judul;
  final String? deskripsi;
  final int jumlah;
  final DateTime tanggal;
  final String? kategori;
  final DateTime dibuatAt;

  TransactionModel({
    required this.id,
    required this.tipe,
    required this.judul,
    this.deskripsi,
    required this.jumlah,
    required this.tanggal,
    this.kategori,
    required this.dibuatAt,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'],
      tipe: json['tipe'],
      judul: json['judul'],
      deskripsi: json['deskripsi'],
      jumlah: json['jumlah'],
      tanggal: DateTime.parse(json['tanggal']),
      kategori: json['kategori'],
      dibuatAt: DateTime.parse(json['dibuat_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'tipe': tipe,
      'judul': judul,
      'deskripsi': deskripsi ?? '',
      'jumlah': jumlah,
      'tanggal': tanggal.toIso8601String().split('T')[0],
      'kategori': kategori ?? '',
    };
  }

  bool get isIncome => tipe == 'income';
  bool get isExpense => tipe == 'expense';
}