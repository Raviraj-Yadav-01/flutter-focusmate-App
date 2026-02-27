import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'login_screen.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});
  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _u = TextEditingController(), _p = TextEditingController();
  bool _l = false;

  _reg() async {
    setState(() => _l = true);
    try {
      await ApiService().register(_u.text, _p.text);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Success! Please Login")));
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginScreen()),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      setState(() => _l = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Register")),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            TextField(
              controller: _u,
              decoration: const InputDecoration(labelText: "New Username"),
            ),
            TextField(
              controller: _p,
              obscureText: true,
              decoration: const InputDecoration(labelText: "New Password"),
            ),
            const SizedBox(height: 20),
            _l
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: _reg,
                    child: const Text("REGISTER"),
                  ),
          ],
        ),
      ),
    );
  }
}
