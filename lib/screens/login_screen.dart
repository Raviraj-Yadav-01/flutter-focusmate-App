import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/api_service.dart';
import 'task_list_screen.dart';
import 'registration_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _u = TextEditingController(), _p = TextEditingController();
  bool _l = false;

  _login() async {
    setState(() => _l = true);
    try {
      final t = await ApiService().login(_u.text, _p.text);
      (await SharedPreferences.getInstance()).setString("token", t);
      if (mounted) Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const TaskListScreen()));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally { setState(() => _l = false); }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock, size: 80, color: Colors.indigo),
            const SizedBox(height: 20),
            TextField(controller: _u, decoration: const InputDecoration(labelText: "Username", border: OutlineInputBorder())),
            const SizedBox(height: 15),
            TextField(controller: _p, obscureText: true, decoration: const InputDecoration(labelText: "Password", border: OutlineInputBorder())),
            const SizedBox(height: 25),
            _l ? const CircularProgressIndicator() : SizedBox(width: double.infinity, height: 50,
                child: ElevatedButton(onPressed: _login, child: const Text("LOGIN"))),
            TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RegistrationScreen())),
                child: const Text("Register here"))
          ],
        ),
      ),
    );
  }
}