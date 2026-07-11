import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../../providers/password_provider.dart';
import '../../widgets/password_card.dart';
import '../add_password/add_password_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<PasswordProvider>().loadPasswords();
    });
  }

  Future<void> _refresh() async {
    await context.read<PasswordProvider>().loadPasswords();
  }

  @override
  Widget build(BuildContext context) {

    final provider = context.watch<PasswordProvider>();

    return Scaffold(

      appBar: AppBar(
        title: const Text("Password Vault"),

        actions: [

          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refresh,
          ),

          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {

              await context.read<AuthProvider>().logout();

              if (!mounted) return;

              Navigator.pushNamedAndRemoveUntil(
                context,
                "/login",
                (route) => false,
              );
            },
          ),

        ],
      ),

      body: provider.loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : provider.passwords.isEmpty
              ? const Center(
                  child: Text(
                    "No Passwords Saved",
                    style: TextStyle(fontSize: 18),
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _refresh,
                  child: ListView.builder(
                    itemCount: provider.passwords.length,
                    itemBuilder: (context, index) {

                      final password = provider.passwords[index];

                      return PasswordCard(

                        password: password,

                        onEdit: () {

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AddPasswordScreen(
                                password: password,
                              ),
                            ),
                          ).then((_) => _refresh());

                        },

                        onDelete: () async {

                          final delete = await showDialog<bool>(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: const Text("Delete"),
                              content: const Text(
                                "Delete this password?",
                              ),
                              actions: [

                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, false),
                                  child: const Text("Cancel"),
                                ),

                                ElevatedButton(
                                  onPressed: () =>
                                      Navigator.pop(context, true),
                                  child: const Text("Delete"),
                                ),

                              ],
                            ),
                          );

                          if (delete == true) {
                            await provider.deletePassword(password.id);
                          }
                        },
                      );
                    },
                  ),
                ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),

        onPressed: () {

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddPasswordScreen(),
            ),
          ).then((_) => _refresh());

        },
      ),
    );
  }
}