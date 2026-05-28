// test/widget_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:budgetin/main.dart'; // Pastikan nama package sesuai dengan nama proyek Anda

void main() {
  testWidgets('Counter value smoke test', (WidgetTester tester) async {
    // Perbaikan: Mengubah MyApp() menjadi BudgetinApp()
    await tester.pumpWidget(const BudgetinApp());

    // Memastikan halaman awal (Splash Screen) berhasil dimuat tanpa crash
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}