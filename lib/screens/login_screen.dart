import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import 'main_navigation.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isLogin = true;

  final Box userBox = Hive.box('budgetBox');

  void _submit() {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Harap isi semua data'),
        ),
      );
      return;
    }

    List users = userBox.get('users', defaultValue: []);

    // ================= LOGIN =================

    if (_isLogin) {
      bool found = false;
      Map? loggedUser;

      for (var user in users) {
        if (user['email'] == email &&
            user['password'] == password) {
          found = true;
          loggedUser = user;
          break;
        }
      }

      if (found) {

        // Simpan session user login
        userBox.put('currentUser', loggedUser);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Login berhasil'),
          ),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) =>
            const MainNavigation(),
          ),
        );
      }

      else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Email atau password salah',
            ),
          ),
        );
      }
    }

    // ================= REGISTER =================

    else {

      if (name.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Nama wajib diisi'),
          ),
        );
        return;
      }

      bool emailSudahAda = false;

      for (var user in users) {
        if (user['email'] == email) {
          emailSudahAda = true;
          break;
        }
      }

      if (emailSudahAda) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Email sudah terdaftar'),
          ),
        );
      }

      else {

        users.add({
          'name': name,
          'email': email,
          'password': password,
        });

        userBox.put('users', users);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Registrasi berhasil'),
          ),
        );

        setState(() {
          _isLogin = true;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: const Color(0xFFF5F7FB),

      body: Padding(
        padding: const EdgeInsets.all(24.0),

        child: Center(
          child: SingleChildScrollView(

            child: Column(
              mainAxisAlignment:
              MainAxisAlignment.center,

              crossAxisAlignment:
              CrossAxisAlignment.stretch,

              children: [

                const Icon(
                  Icons.savings,
                  size: 90,
                  color: Colors.teal,
                ),

                const SizedBox(height: 20),

                Text(
                  _isLogin
                      ? 'Selamat Datang di Budgetin'
                      : 'Daftar Akun Baru',

                  textAlign: TextAlign.center,

                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 36),

                // ================= NAMA =================

                if (!_isLogin)

                  Column(
                    children: [

                      TextField(
                        controller: _nameController,

                        decoration: InputDecoration(
                          labelText: 'Nama',

                          filled: true,
                          fillColor: Colors.white,

                          border: OutlineInputBorder(
                            borderRadius:
                            BorderRadius.circular(16),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),
                    ],
                  ),

                // ================= EMAIL =================

                TextField(
                  controller: _emailController,

                  decoration: InputDecoration(
                    labelText: 'Email',

                    filled: true,
                    fillColor: Colors.white,

                    border: OutlineInputBorder(
                      borderRadius:
                      BorderRadius.circular(16),
                    ),
                  ),

                  keyboardType:
                  TextInputType.emailAddress,
                ),

                const SizedBox(height: 16),

                // ================= PASSWORD =================

                TextField(
                  controller: _passwordController,

                  decoration: InputDecoration(
                    labelText: 'Password',

                    filled: true,
                    fillColor: Colors.white,

                    border: OutlineInputBorder(
                      borderRadius:
                      BorderRadius.circular(16),
                    ),
                  ),

                  obscureText: true,
                ),

                const SizedBox(height: 28),

                ElevatedButton(
                  onPressed: _submit,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,

                    padding:
                    const EdgeInsets.symmetric(
                      vertical: 16,
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(16),
                    ),
                  ),

                  child: Text(
                    _isLogin ? 'Login' : 'Daftar',

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                TextButton(
                  onPressed: () {

                    setState(() {
                      _isLogin = !_isLogin;
                    });
                  },

                  child: Text(
                    _isLogin
                        ? 'Belum punya akun? Daftar disini'
                        : 'Sudah punya akun? Login disini',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}