
import 'package:absensi_flutter/screens/ceo%20screen/ceo_dashboard.dart';
import 'package:absensi_flutter/user%20screen/home_screen.dart';
import 'package:flutter/material.dart';
import '../services/api_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool loading = false;

  void _login() async {
    setState(() => loading = true);
    final result = await ApiService.login(
      emailController.text,
      passwordController.text,
    );
    setState(() => loading = false);

    if (result['success']) {
  final role = result['user']['role'];  
  final token = result['token'];

  if (role == 'karyawan') {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => HomeScreen(token: token),
      ),
    );
  } else if (role == 'Ceo') {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => CEODashboard(token: token), // <- wajib kirim token
      ),
    );
    }

  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(result['message'] ?? 'Login gagal')),
    );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login Karyawan')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            TextField(
              controller: passwordController,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            loading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: _login,
                    child: const Text('Login'),
                  ),
          ],
        ),
      ),
    );
  }
}
