import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  String? _error;

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      final success = await DatabaseHelper.instance.login(
        _usernameCtrl.text,
        _passwordCtrl.text,
      );
      if (success) {
        Navigator.pushReplacementNamed(context, '/notes');
      } else {
        setState(() {
          _error = "Nom d'utilisateur ou mot de passe incorrect";
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Connexion")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _usernameCtrl,
                decoration: const InputDecoration(labelText: "Nom d’utilisateur"),
                validator: (v) =>
                    v == null || v.isEmpty ? "Entrez votre nom d’utilisateur" : null,
              ),
              TextFormField(
                controller: _passwordCtrl,
                obscureText: true,
                decoration: const InputDecoration(labelText: "Mot de passe"),
                validator: (v) =>
                    v == null || v.isEmpty ? "Entrez votre mot de passe" : null,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _submit,
                child: const Text("Se connecter"),
              ),
              if (_error != null)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    _error!,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              const SizedBox(height: 20),
              const Text("Utilisateur par défaut : admin / admin123"),
            ],
          ),
        ),
      ),
    );
  }
}

