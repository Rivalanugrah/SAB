import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class Transaction {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final String type;
  final String category;

  Transaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.type,
    required this.category,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'date': date.toIso8601String(),
      'type': type,
      'category': category,
    };
  }

  factory Transaction.fromMap(Map map) {
    return Transaction(
      id: map['id'],
      title: map['title'],
      amount: map['amount'],
      date: DateTime.parse(map['date']),
      type: map['type'],
      category: map['category'],
    );
  }
}

class BudgetProvider extends ChangeNotifier {

  final Box box = Hive.box('budgetBox');

  List<Transaction> _transactions = [];

  double _monthlyBudgetLimit = 2000000;

  String currentUserName = 'User';

  BudgetProvider() {
    loadData();
  }

  List<Transaction> get transactions => [..._transactions];

  double get monthlyBudgetLimit =>
      _monthlyBudgetLimit;

  double get totalPemasukan {

    return _transactions
        .where((tx) =>
    tx.type == 'Pemasukan')
        .fold(
      0.0,
          (sum, tx) => sum + tx.amount,
    );
  }

  double get totalPengeluaran {

    return _transactions
        .where((tx) =>
    tx.type == 'Pengeluaran')
        .fold(
      0.0,
          (sum, tx) => sum + tx.amount,
    );
  }

  double get totalSaldo =>
      totalPemasukan - totalPengeluaran;

  double get sisaBudget =>
      _monthlyBudgetLimit - totalPengeluaran;

  // ================= LOAD DATA =================

  void loadData() {

    final savedTransactions =
    box.get('transactions');

    if (savedTransactions != null) {

      _transactions = (savedTransactions as List)

          .map(
            (e) => Transaction.fromMap(
          Map<String, dynamic>.from(e),
        ),
      )

          .toList();
    }

    _monthlyBudgetLimit = box.get(
      'budgetLimit',
      defaultValue: 2000000,
    );

    final currentUser =
    box.get('currentUser');

    if (currentUser != null) {

      currentUserName =
      currentUser['name'];
    }

    notifyListeners();
  }

  // ================= SAVE DATA =================

  void saveData() {

    box.put(
      'transactions',

      _transactions
          .map((tx) => tx.toMap())
          .toList(),
    );

    box.put(
      'budgetLimit',
      _monthlyBudgetLimit,
    );
  }

  // ================= ADD TRANSACTION =================

  void addTransaction(
      String title,
      double amount,
      String type,
      String category,
      DateTime date,
      ) {

    final newTx = Transaction(
      id: DateTime.now().toString(),
      title: title,
      amount: amount,
      date: date,
      type: type,
      category: category,
    );

    _transactions.insert(0, newTx);

    saveData();

    notifyListeners();
  }

  // ================= DELETE TRANSACTION =================

  void deleteTransaction(String id) {

    _transactions.removeWhere(
          (tx) => tx.id == id,
    );

    saveData();

    notifyListeners();
  }

  // ================= UPDATE LIMIT =================

  void updateBudgetLimit(
      double newLimit,
      ) {

    _monthlyBudgetLimit = newLimit;

    saveData();

    notifyListeners();
  }
}