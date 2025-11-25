import 'package:flutter/foundation.dart';
import '../models/transaction_model.dart';
import '../models/ringkasan_model.dart';
import '../services/api_service.dart';

class TransactionProvider extends ChangeNotifier {
  final ApiService _api = ApiService();

  List<TransactionModel> _transactions = [];
  RingkasanModel? _ringkasan;
  bool _loading = false;
  String? _error;

  List<TransactionModel> get transactions => _transactions;
  RingkasanModel? get ringkasan => _ringkasan;
  bool get loading => _loading;
  String? get error => _error;

  // Fetch semua data
  Future<void> fetchAll() async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      _transactions = await _api.getTransactions();
      _ringkasan = await _api.getRingkasan();
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  // Tambah transaksi
  Future<void> addTransaction(TransactionModel transaction) async {
    try {
      final newTransaction = await _api.createTransaction(transaction);
      _transactions.insert(0, newTransaction);
      _ringkasan = await _api.getRingkasan();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  // Hapus transaksi
  Future<void> deleteTransaction(int id) async {
    try {
      await _api.deleteTransaction(id);
      _transactions.removeWhere((t) => t.id == id);
      _ringkasan = await _api.getRingkasan();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  // Filter transaksi by tipe
  List<TransactionModel> getByTipe(String tipe) {
    return _transactions.where((t) => t.tipe == tipe).toList();
  }
}