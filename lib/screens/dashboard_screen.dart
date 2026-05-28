import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../budget_provider.dart';
import 'tambah_transaksi_screen.dart';

BudgetProvider budgetData = BudgetProvider();

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() =>
      _DashboardScreenState();
}

class _DashboardScreenState
    extends State<DashboardScreen> {

  final currencyFormat =
  NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      const Color(0xFFF5F7FB),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,

        title: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            Text(
              'Halo, ${budgetData.currentUserName} 👋',

              style: const TextStyle(
                color: Colors.black54,
                fontSize: 14,
              ),
            ),

            const Text(
              'Selamat Datang di Budgetin',

              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),

        actions: [

          Container(
            margin:
            const EdgeInsets.only(right: 12),

            decoration: BoxDecoration(
              color: Colors.teal.shade50,

              borderRadius:
              BorderRadius.circular(12),
            ),

            child: IconButton(
              icon: const Icon(
                Icons.person,
                color: Colors.teal,
              ),

              onPressed: () {

                showModalBottomSheet(
                  context: context,

                  builder: (context) {

                    return Padding(
                      padding:
                      const EdgeInsets.all(20),

                      child: Column(
                        mainAxisSize:
                        MainAxisSize.min,

                        children: [

                          const CircleAvatar(
                            radius: 35,
                            backgroundColor:
                            Colors.teal,

                            child: Icon(
                              Icons.person,
                              size: 40,
                              color: Colors.white,
                            ),
                          ),

                          const SizedBox(height: 12),

                          Text(
                            budgetData.currentUserName,

                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 20),

                          ListTile(
                            leading:
                            const Icon(Icons.logout),

                            title:
                            const Text('Logout'),

                            onTap: () {

                              Navigator.pop(context);

                              Navigator.pushReplacementNamed(
                                context,
                                '/login',
                              );
                            },
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            // ================= SALDO CARD =================

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),

              decoration: BoxDecoration(
                borderRadius:
                BorderRadius.circular(28),

                gradient: LinearGradient(
                  colors: [
                    Colors.teal.shade700,
                    Colors.teal.shade400,
                  ],

                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),

                boxShadow: [
                  BoxShadow(
                    color:
                    Colors.teal.withOpacity(0.3),

                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  const Text(
                    'Total Saldo',

                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    currencyFormat.format(
                      budgetData.totalSaldo,
                    ),

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                    children: [

                      Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          const Text(
                            'Pemasukan',

                            style: TextStyle(
                              color: Colors.white70,
                            ),
                          ),

                          Text(
                            currencyFormat.format(
                              budgetData.totalPemasukan,
                            ),

                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          const Text(
                            'Pengeluaran',

                            style: TextStyle(
                              color: Colors.white70,
                            ),
                          ),

                          Text(
                            currencyFormat.format(
                              budgetData.totalPengeluaran,
                            ),

                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // ================= QUICK ACTION =================

            const Text(
              'Quick Actions',

              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,

              physics:
              const NeverScrollableScrollPhysics(),

              mainAxisSpacing: 18,
              crossAxisSpacing: 18,
              childAspectRatio: 1.2,

              children: [

                _buildActionButton(
                  icon: Icons.add,
                  label: 'Pemasukan',
                  color: Colors.green,

                  onTap: () async {

                    await Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (context) =>
                        const TambahTransaksiScreen(
                          type: 'Pemasukan',
                        ),
                      ),
                    );

                    setState(() {});
                  },
                ),

                _buildActionButton(
                  icon: Icons.remove,
                  label: 'Pengeluaran',
                  color: Colors.red,

                  onTap: () async {

                    await Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (context) =>
                        const TambahTransaksiScreen(
                          type: 'Pengeluaran',
                        ),
                      ),
                    );

                    setState(() {});
                  },
                ),
              ],
            ),

            const SizedBox(height: 30),

            // ================= RECENT TRANSACTION =================

            const Text(
              'Transaksi Terbaru',

              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 14),

            if (budgetData.transactions.isEmpty)

              Container(
                padding:
                const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius:
                  BorderRadius.circular(20),
                ),

                child: const Center(
                  child: Text(
                    'Belum ada transaksi',
                  ),
                ),
              ),

            ...budgetData.transactions
                .take(5)
                .map((tx) {

              final isIncome =
                  tx.type == 'Pemasukan';

              return Container(
                margin:
                const EdgeInsets.only(bottom: 14),

                padding:
                const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius:
                  BorderRadius.circular(20),

                  boxShadow: [
                    BoxShadow(
                      color:
                      Colors.black.withOpacity(0.03),

                      blurRadius: 10,
                    ),
                  ],
                ),

                child: Row(
                  children: [

                    CircleAvatar(
                      backgroundColor:
                      isIncome
                          ? Colors.green.shade100
                          : Colors.red.shade100,

                      child: Icon(
                        isIncome
                            ? Icons.arrow_downward
                            : Icons.arrow_upward,

                        color:
                        isIncome
                            ? Colors.green
                            : Colors.red,
                      ),
                    ),

                    const SizedBox(width: 14),

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          Text(
                            tx.title,

                            style: const TextStyle(
                              fontWeight:
                              FontWeight.bold,

                              fontSize: 16,
                            ),
                          ),

                          Text(
                            tx.category,

                            style: const TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Text(
                      currencyFormat.format(
                        tx.amount,
                      ),

                      style: TextStyle(
                        color:
                        isIncome
                            ? Colors.green
                            : Colors.red,

                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {

    return GestureDetector(
      onTap: onTap,

      child: Container(
        padding: const EdgeInsets.all(18),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius:
          BorderRadius.circular(24),

          boxShadow: [
            BoxShadow(
              color:
              Colors.black.withOpacity(0.04),

              blurRadius: 10,
            ),
          ],
        ),

        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Container(
              padding:
              const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color:
                color.withOpacity(0.15),

                shape: BoxShape.circle,
              ),

              child: Icon(
                icon,
                color: color,
                size: 30,
              ),
            ),

            const SizedBox(height: 14),

            Text(
              label,

              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}