import 'package:flutter/material.dart';

import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();

  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    password.dispose();
    super.dispose();
  }

  void register() {
    if (formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Registration successful (UI only)"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Register")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              CustomTextField(
                label: "Full Name",
                icon: Icons.person,
                controller: name,
                validator: (value) =>
                    value == null || value.isEmpty ? "Enter your name" : null,
              ),
              const SizedBox(height: 20),
              CustomTextField(
                label: "Email",
                icon: Icons.email,
                controller: email,
                validator: (value) =>
                    value == null || value.isEmpty ? "Enter your email" : null,
              ),
              const SizedBox(height: 20),
              CustomTextField(
                label: "Password",
                icon: Icons.lock,
                controller: password,
                isPassword: true,
                validator: (value) => value != null && value.length < 6
                    ? "Minimum 6 characters"
                    : null,
              ),
              const SizedBox(height: 30),
              CustomButton(
                text: "Register",
                onPressed: register,
              ),
            ],
          ),
        ),
      ),
    );
  }
}