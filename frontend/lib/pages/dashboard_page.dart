import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/transaction_provider.dart';
import 'transaction_detail_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TransactionProvider>().fetchAll();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TransactionProvider>();
    final currencyFormat = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        centerTitle: true,
      ),
      body: provider.loading
          ? const Center(child: CircularProgressIndicator())
          : provider.error != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline, size: 48, color: Colors.red),
                      const SizedBox(height: 16),
                      Text('Error: ${provider.error}'),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () => provider.fetchAll(),
                        child: const Text('Coba Lagi'),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: provider.fetchAll,
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      // Card Saldo
                      Card(
                        color: Colors.green.shade700,
                        elevation: 4,
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            children: [
                              const Text(
                                'Total Saldo',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                currencyFormat.format(provider.ringkasan?.saldo ?? 0),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 36,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Bulan ${provider.ringkasan?.bulan ?? '-'}',
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Card Income & Expense Bulan Ini
                      Row(
                        children: [
                          Expanded(
                            child: Card(
                              color: Colors.blue.shade50,
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  children: [
                                    Icon(Icons.arrow_downward, color: Colors.blue.shade700, size: 32),
                                    const SizedBox(height: 8),
                                    const Text('Pemasukan', style: TextStyle(fontSize: 12)),
                                    const SizedBox(height: 4),
                                    Text(
                                      currencyFormat.format(provider.ringkasan?.totalIncomeBulanIni ?? 0),
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.blue.shade700,
                                        fontSize: 16,
                                      ),
                                      textAlign: TextAlign.center,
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
                                    Icon(Icons.arrow_upward, color: Colors.red.shade700, size: 32),
                                    const SizedBox(height: 8),
                                    const Text('Pengeluaran', style: TextStyle(fontSize: 12)),
                                    const SizedBox(height: 4),
                                    Text(
                                      currencyFormat.format(provider.ringkasan?.totalExpenseBulanIni ?? 0),
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.red.shade700,
                                        fontSize: 16,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),
                      const Text(
                        'Transaksi Terbaru',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),

                      // List 5 transaksi terbaru
                      if (provider.transactions.isEmpty)
                        const Center(
                          child: Padding(
                            padding: EdgeInsets.all(32.0),
                            child: Text('Belum ada transaksi'),
                          ),
                        )
                      else
                        ...provider.transactions.take(5).map((tx) {
                          return Card(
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
                        }).toList(),
                    ],
                  ),
                ),
    );
  }
}