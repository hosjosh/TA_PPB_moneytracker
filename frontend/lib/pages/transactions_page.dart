import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/transaction_provider.dart';
import 'transaction_detail_page.dart';

class TransactionsPage extends StatefulWidget {
  const TransactionsPage({super.key});

  @override
  State<TransactionsPage> createState() => _TransactionsPageState();
}

class _TransactionsPageState extends State<TransactionsPage> {
  String _filter = 'all'; // all, income, expense

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TransactionProvider>();
    final currencyFormat = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

    final filteredTransactions = _filter == 'all'
        ? provider.transactions
        : provider.transactions.where((t) => t.tipe == _filter).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Semua Transaksi'),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'all', label: Text('Semua'), icon: Icon(Icons.list)),
                ButtonSegment(value: 'income', label: Text('Masuk'), icon: Icon(Icons.add)),
                ButtonSegment(value: 'expense', label: Text('Keluar'), icon: Icon(Icons.remove)),
              ],
              selected: {_filter},
              onSelectionChanged: (Set<String> selected) {
                setState(() {
                  _filter = selected.first;
                });
              },
            ),
          ),
        ),
      ),
      body: provider.loading
          ? const Center(child: CircularProgressIndicator())
          : filteredTransactions.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.inbox, size: 64, color: Colors.grey.shade400),
                      const SizedBox(height: 16),
                      Text(
                        'Belum ada transaksi',
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: provider.fetchAll,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredTransactions.length,
                    itemBuilder: (context, index) {
                      final tx = filteredTransactions[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => TransactionDetailPage(transaction: tx),
                              ),
                            );
                          },
                          leading: CircleAvatar(
                            backgroundColor: tx.isIncome ? Colors.green.shade100 : Colors.red.shade100,
                            child: Icon(
                              tx.isIncome ? Icons.add : Icons.remove,
                              color: tx.isIncome ? Colors.green.shade700 : Colors.red.shade700,
                            ),
                          ),
                          title: Text(tx.judul),
                          subtitle: Text(
                            '${tx.kategori ?? 'Tanpa kategori'} • ${DateFormat('dd MMM yyyy').format(tx.tanggal)}',
                          ),
                          trailing: Text(
                            currencyFormat.format(tx.jumlah),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: tx.isIncome ? Colors.green.shade700 : Colors.red.shade700,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}