import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/password_model.dart';
import '../../providers/password_provider.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class AddPasswordScreen extends StatefulWidget {
  final PasswordModel? password;

  const AddPasswordScreen({
    super.key,
    this.password,
  });

  @override
  State<AddPasswordScreen> createState() =>
      _AddPasswordScreenState();
}

class _AddPasswordScreenState
    extends State<AddPasswordScreen> {
  final formKey = GlobalKey<FormState>();

  late TextEditingController title;
  late TextEditingController username;
  late TextEditingController password;
  late TextEditingController website;
  late TextEditingController notes;

  bool loading = false;

  @override
  void initState() {
    super.initState();

    title = TextEditingController(
      text: widget.password?.title ?? "",
    );

    username = TextEditingController(
      text: widget.password?.username ?? "",
    );

    password = TextEditingController(
      text: widget.password?.password ?? "",
    );

    website = TextEditingController(
      text: widget.password?.website ?? "",
    );

    notes = TextEditingController(
      text: widget.password?.notes ?? "",
    );
  }

  @override
  void dispose() {
    title.dispose();
    username.dispose();
    password.dispose();
    website.dispose();
    notes.dispose();

    super.dispose();
  }

  Future<void> savePassword() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      loading = true;
    });

    final provider = context.read<PasswordProvider>();

    final model = PasswordModel(
      id: widget.password?.id ?? "",
      title: title.text.trim(),
      username: username.text.trim(),
      password: password.text.trim(),
      website: website.text.trim(),
      notes: notes.text.trim(),
    );

    bool success;

    if (widget.password == null) {
      success = await provider.addPassword(model);
    } else {
      success = await provider.updatePassword(
        widget.password!.id,
        model,
      );
    }

    setState(() {
      loading = false;
    });

    if (!mounted) return;

    if (success) {
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Operation failed"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.password != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          editing
              ? "Edit Password"
              : "Add Password",
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              CustomTextField(
                label: "Title",
                icon: Icons.title,
                controller: title,
                validator: (v) =>
                    v == null || v.isEmpty
                        ? "Required"
                        : null,
              ),

              const SizedBox(height: 16),

              CustomTextField(
                label: "Username / Email",
                icon: Icons.person,
                controller: username,
                validator: (v) =>
                    v == null || v.isEmpty
                        ? "Required"
                        : null,
              ),

              const SizedBox(height: 16),

              CustomTextField(
                label: "Password",
                icon: Icons.lock,
                controller: password,
                isPassword: true,
                validator: (v) =>
                    v == null || v.isEmpty
                        ? "Required"
                        : null,
              ),

              const SizedBox(height: 16),

              CustomTextField(
                label: "Website",
                icon: Icons.language,
                controller: website,
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: notes,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: "Notes",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 30),

              loading
                  ? const CircularProgressIndicator()
                  : CustomButton(
                      text: editing
                          ? "Update"
                          : "Save",
                      onPressed: savePassword,
                    ),
            ],
          ),
        ),
      ),
    );
  }
}