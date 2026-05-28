// lib/screens/riwayat_screen.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dashboard_screen.dart';

class RiwayatScreen extends StatefulWidget {
  const RiwayatScreen({super.key});

  @override
  State<RiwayatScreen> createState() => _RiwayatScreenState();
}

class _RiwayatScreenState extends State<RiwayatScreen> {
  final formatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

  @override
  Widget build(BuildContext context) {
    final listTx = budgetData.transactions;

    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Transaksi'), backgroundColor: Colors.teal),
      body: listTx.isEmpty
          ? const Center(child: Text('Belum ada transaksi recorded.'))
          : ListView.builder(
        itemCount: listTx.length,
        itemBuilder: (ctx, i) {
          final item = listTx[i];
          return Dismissible(
            key: Key(item.id),
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            direction: DismissDirection.endToStart,
            onDismissed: (direction) {
              setState(() {
                budgetData.deleteTransaction(item.id);
              });
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Transaksi dihapus')));
            },
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: item.type == 'Pemasukan' ? Colors.green.shade100 : Colors.red.shade100,
                child: Icon(item.type == 'Pemasukan' ? Icons.arrow_downward : Icons.arrow_upward,
                    color: item.type == 'Pemasukan' ? Colors.green : Colors.red),
              ),
              title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${item.category} • ${DateFormat('dd MMM yyyy').format(item.date)}'),
              trailing: Text(
                '${item.type == 'Pemasukan' ? "+" : "-"}${formatter.format(item.amount)}',
                style: TextStyle(color: item.type == 'Pemasukan' ? Colors.green : Colors.red, fontWeight: FontWeight.bold),
              ),
            ),
          );
        },
      ),
    );
  }
}