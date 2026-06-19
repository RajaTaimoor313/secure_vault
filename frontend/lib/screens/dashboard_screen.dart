import 'package:flutter/material.dart';

import 'package:flutter/services.dart';

import '../services/vault_service.dart';

import 'add_password_screen.dart';

class DashboardScreen
    extends StatefulWidget {

  const DashboardScreen({
    super.key,
  });

  @override
  State<DashboardScreen> createState() =>
      _DashboardScreenState();
}

class _DashboardScreenState
    extends State<DashboardScreen> {

  List passwords = [];

  bool loading = true;

  @override
  void initState() {

    super.initState();

    loadPasswords();
  }

  Future<void> loadPasswords()
  async {

    final data =
        await VaultService()
            .getPasswords();

    setState(() {

      passwords = data;

      loading = false;
    });
  }

  Future<void> deletePassword(
      int id) async {

    final success =
        await VaultService()
            .deletePassword(id);

    if (success) {

      await loadPasswords();
    }
  }

  void showPasswordDialog(
    Map item) {

  showDialog(
    context: context,
    builder: (_) {

      return AlertDialog(
        title: Text(
          item['site_name'],
        ),

        content: Column(
          mainAxisSize:
              MainAxisSize.min,
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            Text(
              'Username: ${item['username']}',
            ),

            const SizedBox(
              height: 10,
            ),

            Text(
              'Email: ${item['email']}',
            ),

            const SizedBox(
              height: 10,
            ),

            Text(
              'Password: ${item['password']}',
            ),
          ],
        ),

        actions: [

          TextButton(
            onPressed: () async {

              await Clipboard
                  .setData(
                ClipboardData(
                  text: item[
                      'password'],
                ),
              );

              if (!mounted) return;

              Navigator.pop(
                context,
              );

              ScaffoldMessenger.of(
                context,
              ).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Password Copied',
                  ),
                ),
              );
            },
            child: const Text(
              'COPY',
            ),
          ),

          TextButton(
            onPressed: () {

              Navigator.pop(
                context,
              );
            },
            child: const Text(
              'CLOSE',
            ),
          )
        ],
      );
    },
  );
}

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Secure Vault',
        ),
      ),

      body: loading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : RefreshIndicator(
              onRefresh:
                  loadPasswords,
              child:
                  passwords.isEmpty
                      ? ListView(
                          children: const [
                            SizedBox(
                              height:
                                  300,
                            ),
                            Center(
                              child: Text(
                                'No Passwords Saved',
                              ),
                            ),
                          ],
                        )
                      : ListView.builder(
                          itemCount:
                              passwords.length,
                          itemBuilder:
                              (
                            context,
                            index,
                          ) {

                            final item =
                                passwords[
                                    index];

                            return Card(
                              margin:
                                  const EdgeInsets.all(
                                10,
                              ),
                              child:
                                  ListTile(
                                     onTap: () {
    showPasswordDialog(item);
  },
                                title: Text(
                                  item[
                                      'site_name'],
                                ),

                                subtitle:
                                    Text(
                                  item[
                                      'username'],
                                ),

                                trailing:
                                    IconButton(
                                  icon:
                                      const Icon(
                                    Icons
                                        .delete,
                                  ),
                                  onPressed:
                                      () {

                                    deletePassword(
                                      item[
                                          'id'],
                                    );
                                  },
                                ),
                              ),
                            );
                          },
                        ),
            ),

      floatingActionButton:
          FloatingActionButton(
        onPressed: () async {

          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const AddPasswordScreen(),
            ),
          );

          loadPasswords();
        },
        child: const Icon(
          Icons.add,
        ),
      ),
    );
  }
}