import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';

import '../../budget_provider.dart';

BudgetProvider budgetData = BudgetProvider();

class GrafikScreen extends StatelessWidget {
  const GrafikScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // ================= REFRESH DATA =================

    budgetData.loadData();

    final currencyFormat = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );

    // ================= AMBIL DATA PENGELUARAN =================

    final pengeluaran = budgetData.transactions
        .where((tx) => tx.type == 'Pengeluaran')
        .toList();

    // ================= KELOMPOKKAN KATEGORI =================

    Map<String, double> kategoriMap = {};

    for (var tx in pengeluaran) {

      if (kategoriMap.containsKey(tx.category)) {

        kategoriMap[tx.category] =
            kategoriMap[tx.category]! + tx.amount;
      }

      else {

        kategoriMap[tx.category] = tx.amount;
      }
    }

    // ================= WARNA =================

    final colors = [

      Colors.orange,
      Colors.blue,
      Colors.purple,
      Colors.green,
      Colors.red,
      Colors.teal,
      Colors.pink,
      Colors.indigo,
      Colors.brown,
    ];

    return Scaffold(

      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        title: const Text(
          'Visualisasi Pengeluaran',
          style: TextStyle(
            color: Colors.white,
          ),
        ),

        backgroundColor: Colors.teal,

        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: kategoriMap.isEmpty

            ? const Center(
          child: Text(
            'Belum ada data pengeluaran',
            style: TextStyle(fontSize: 16),
          ),
        )

            : Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            const Text(
              'Proporsi Pengeluaran',

              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 24),

            // ================= DONUT CHART =================

            Center(
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.7,
                height: MediaQuery.of(context).size.width * 0.7,

                child: PieChart(

                  PieChartData(

                    centerSpaceRadius:
                    MediaQuery.of(context).size.width < 500
                        ? 40
                        : 65,

                    sectionsSpace: 4,

                    sections: List.generate(
                      kategoriMap.length,

                          (index) {

                        final category =
                        kategoriMap.keys.elementAt(index);

                        final value =
                        kategoriMap[category]!;

                        return PieChartSectionData(

                          color:
                          colors[index % colors.length],

                          value: value,

                          title: '',

                          radius:
                          MediaQuery.of(context).size.width < 500
                              ? 70
                              : 95,
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // ================= DETAIL =================

            const Text(
              'Detail Kategori',

              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              flex: 2,

              child: ListView.builder(
                itemCount: kategoriMap.length,

                itemBuilder: (context, index) {

                  final category =
                  kategoriMap.keys.elementAt(index);

                  final value =
                  kategoriMap[category]!;

                  return Container(
                    margin:
                    const EdgeInsets.only(
                      bottom: 12,
                    ),

                    padding:
                    const EdgeInsets.all(16),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius:
                      BorderRadius.circular(18),

                      boxShadow: [
                        BoxShadow(
                          color:
                          Colors.black.withOpacity(
                            0.03,
                          ),

                          blurRadius: 8,
                        ),
                      ],
                    ),

                    child: Row(
                      children: [

                        Container(
                          width: 18,
                          height: 18,

                          decoration: BoxDecoration(
                            color: colors[
                            index % colors.length
                            ],

                            shape: BoxShape.circle,
                          ),
                        ),

                        const SizedBox(width: 14),

                        Expanded(
                          child: Text(
                            category,

                            style: const TextStyle(
                              fontWeight:
                              FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                        ),

                        Text(
                          currencyFormat.format(
                            value,
                          ),

                          style: const TextStyle(
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}