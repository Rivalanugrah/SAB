import 'package:flutter/material.dart';
import 'dashboard_screen.dart';

class TambahTransaksiScreen extends StatefulWidget {
  final String type; // 'Pemasukan' atau 'Pengeluaran'

  // Perbaikan constructor: Menggunakan kurung kurawal {} dengan benar
  const TambahTransaksiScreen({super.key, required this.type});

  @override
  State<TambahTransaksiScreen> createState() => _TambahTransaksiScreenState();
}

class _TambahTransaksiScreenState extends State<TambahTransaksiScreen> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  String _selectedCategory = 'Makanan';

  final List<String> _categories = ['Makanan', 'Uang Saku', 'Tempat Tinggal', 'Tugas/Kuliah', 'Hiburan'];

  void _saveData() {
    final title = _titleController.text;
    final amount = double.tryParse(_amountController.text) ?? 0.0;

    if (title.isEmpty || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Mohon isi data dengan benar')));
      return;
    }

    budgetData.addTransaction(title, amount, widget.type, _selectedCategory, DateTime.now());
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tambah ${widget.type}'),
        backgroundColor: widget.type == 'Pemasukan' ? Colors.green : Colors.red,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Catatan / Judul'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _amountController,
              decoration: const InputDecoration(labelText: 'Nominal (Rp)', prefixText: 'Rp '),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _selectedCategory, // Perbaikan: menggunakan initialValue agar tidak deprecated
              items: _categories.map((cat) => DropdownMenuItem(value: cat, child: Text(cat))).toList(),
              onChanged: (val) => setState(() => _selectedCategory = val!),
              decoration: const InputDecoration(labelText: 'Kategori'),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _saveData,
              style: ElevatedButton.styleFrom(
                  backgroundColor: widget.type == 'Pemasukan' ? Colors.green : Colors.red,
                  padding: const EdgeInsets.symmetric(vertical: 16)
              ),
              child: const Text('Simpan Transaksi', style: TextStyle(color: Colors.white)),
            )
          ],
        ),
      ),
    );
  }
}