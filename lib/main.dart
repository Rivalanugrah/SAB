import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';

Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();

  // ================= INIT HIVE =================

  await Hive.initFlutter();

  // ================= OPEN BOX =================

  await Hive.openBox('budgetBox');

  runApp(const BudgetinApp());
}

class BudgetinApp extends StatelessWidget {
  const BudgetinApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Budgetin',

      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: true,
      ),

      home: const SplashScreen(),

      routes: {
        '/login': (context) =>
        const LoginScreen(),
      },
    );
  }
}