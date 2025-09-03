import 'package:flutter/material.dart';

// Couleurs de ton thème
const Color kGold = Color(0xFFE0C64D);
const Color kLightGray = Color(0xFFC7CFCA);
const Color kOffWhite = Color(0xFFECF2F0);
const Color kSoftGreen = Color(0xFF8BA89A);
const Color kDarkGreen = Color(0xFF2D494C);

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  String email = '';
  String password = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kOffWhite,
      appBar: AppBar(
        title: const Text("Connexion"),
        backgroundColor: kDarkGreen,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),
              TextFormField(
                decoration: InputDecoration(
                  labelText: "Email",
                  labelStyle: const TextStyle(color: kDarkGreen),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) =>
                value!.isEmpty ? "Veuillez entrer un email" : null,
                onSaved: (value) => email = value!,
              ),
              const SizedBox(height: 20),
              TextFormField(
                decoration: InputDecoration(
                  labelText: "Mot de passe",
                  labelStyle: const TextStyle(color: kDarkGreen),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                obscureText: true,
                validator: (value) =>
                value!.isEmpty ? "Veuillez entrer un mot de passe" : null,
                onSaved: (value) => password = value!,
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: kGold,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  textStyle: const TextStyle(fontSize: 18),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    // Ici tu peux ajouter la logique de connexion
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Connexion en cours...")),
                    );
                  }
                },
                child: const Text("Se connecter"),
              ),
              const SizedBox(height: 15),
              TextButton(
                onPressed: () {
                  // Action mot de passe oublié
                },
                child: const Text(
                  "Mot de passe oublié ?",
                  style: TextStyle(color: kSoftGreen),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
