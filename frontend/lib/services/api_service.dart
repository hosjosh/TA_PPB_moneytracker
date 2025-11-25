import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/transaction_model.dart';
import '../models/ringkasan_model.dart';

class ApiService {
  final SupabaseClient _client = Supabase.instance.client;

  Future<List<TransactionModel>> getTransactions() async {
    final response = await _client
        .from('transaksi')
        .select()
        .order('tanggal', ascending: false)
        .order('id', ascending: false);

    return (response as List)
        .map((json) => TransactionModel.fromJson(json))
        .toList();
  }

  Future<TransactionModel> getTransactionById(int id) async {
    final response = await _client
        .from('transaksi')
        .select()
        .eq('id', id)
        .single();

    return TransactionModel.fromJson(response);
  }

  Future<TransactionModel> createTransaction(TransactionModel transaction) async {
    final response = await _client
        .from('transaksi')
        .insert(transaction.toJson())
        .select()
        .single();

    return TransactionModel.fromJson(response);
  }

  Future<void> deleteTransaction(int id) async {
    await _client.from('transaksi').delete().eq('id', id);
  }

  Future<RingkasanModel> getRingkasan() async {
    final response = await _client.rpc('get_ringkasan');
    return RingkasanModel.fromJson(response);
  }
}