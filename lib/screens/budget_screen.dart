// lib/screens/budget_screen.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dashboard_screen.dart';

class BudgetScreen extends StatefulWidget {
  const BudgetScreen({super.key});

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen> {
  final fmt = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
  final _limitController = TextEditingController();

  void _changeLimit() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Ubah Batas Budget Bulanan'),
        content: TextField(
          controller: _limitController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(hintText: 'Masukkan nominal baru'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              final newL = double.tryParse(_limitController.text) ?? 0;
              if (newL > 0) {
                setState(() {
                  budgetData.updateBudgetLimit(newL);
                });
              }
              Navigator.pop(ctx);
            },
            child: const Text('Simpan'),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double persen = budgetData.totalPengeluaran / budgetData.monthlyBudgetLimit;
    if (persen > 1.0) persen = 1.0; // Amankan rasio bar maksimal 100%

    return Scaffold(
      appBar: AppBar(title: const Text('Budget Bulanan'), backgroundColor: Colors.teal),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Batas Pengeluaran Bulan Ini:', style: TextStyle(fontSize: 16)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(fmt.format(budgetData.monthlyBudgetLimit), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.teal)),
                IconButton(icon: const Icon(Icons.edit, color: Colors.teal), onPressed: _changeLimit),
              ],
            ),
            const SizedBox(height: 20),
            Text('Terpakai: ${fmt.format(budgetData.totalPengeluaran)}'),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: persen,
              minHeight: 12,
              backgroundColor: Colors.grey.shade300,
              color: persen >= 0.85 ? Colors.red : Colors.orange,
            ),
            const SizedBox(height: 8),
            Text('Sisa Kuota Anggaran: ${fmt.format(budgetData.sisaBudget)}',
                style: TextStyle(fontWeight: FontWeight.bold, color: budgetData.sisaBudget < 0 ? Colors.red : Colors.black)),
          ],
        ),
      ),
    );
  }
}