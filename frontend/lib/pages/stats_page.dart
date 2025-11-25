import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/transaction_provider.dart';

class StatsPage extends StatelessWidget {
  const StatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TransactionProvider>();
    final currencyFormat = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

    final incomeTransactions = provider.getByTipe('income');
    final expenseTransactions = provider.getByTipe('expense');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Statistik'),
        centerTitle: true,
      ),
      body: provider.loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Ringkasan Bulan ${provider.ringkasan?.bulan ?? '-'}',
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const Divider(),
                        _buildStatRow(
                          'Total Pemasukan',
                          currencyFormat.format(provider.ringkasan?.totalIncomeBulanIni ?? 0),
                          Colors.green,
                        ),
                        _buildStatRow(
                          'Total Pengeluaran',
                          currencyFormat.format(provider.ringkasan?.totalExpenseBulanIni ?? 0),
                          Colors.red,
                        ),
                        const Divider(),
                        _buildStatRow(
                          'Saldo',
                          currencyFormat.format(provider.ringkasan?.saldo ?? 0),
                          provider.ringkasan != null && provider.ringkasan!.saldo >= 0
                              ? Colors.green
                              : Colors.red,
                          bold: true,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                Row(
                  children: [
                    Expanded(
                      child: Card(
                        color: Colors.blue.shade50,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              Icon(Icons.add_circle, color: Colors.blue.shade700, size: 32),
                              const SizedBox(height: 8),
                              const Text('Pemasukan'),
                              Text(
                                '${incomeTransactions.length} transaksi',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue.shade700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Card(
                        color: Colors.red.shade50,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              Icon(Icons.remove_circle, color: Colors.red.shade700, size: 32),
                              const SizedBox(height: 8),
                              const Text('Pengeluaran'),
                              Text(
                                '${expenseTransactions.length} transaksi',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.red.shade700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Informasi',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Text('Total semua transaksi: ${provider.transactions.length}'),
                        if (provider.transactions.isNotEmpty) ...[
                          Text(
                            'Transaksi terbaru: ${DateFormat('dd MMM yyyy').format(provider.transactions.first.tanggal)}',
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildStatRow(String label, String value, Color color, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}