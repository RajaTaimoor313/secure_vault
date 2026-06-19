import 'package:flutter/material.dart';

import 'password_generator_screen.dart';
import '../widgets/password_details_dialog.dart';
import '../services/vault_service.dart';
import 'add_password_screen.dart';

class DashboardScreen extends StatefulWidget {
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

  List filteredPasswords = [];

  bool loading = true;

  final searchController =
      TextEditingController();

  @override
  void initState() {
    super.initState();

    loadPasswords();
  }

  Future<void> loadPasswords() async {
    final data =
        await VaultService()
            .getPasswords();

    setState(() {
      passwords = data;

      filteredPasswords = data;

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

  void searchPasswords(
      String query) {
    if (query.isEmpty) {
      setState(() {
        filteredPasswords =
            passwords;
      });

      return;
    }

    final results =
        passwords.where(
      (item) {
        final site =
            item['site_name']
                .toString()
                .toLowerCase();

        final username =
            item['username']
                .toString()
                .toLowerCase();

        return site.contains(
                query.toLowerCase()) ||
            username.contains(
                query.toLowerCase());
      },
    ).toList();

    setState(() {
      filteredPasswords =
          results;
    });
  }

  void showPasswordDialog(
      Map item) {
    showDialog(
      context: context,
      builder: (_) =>
          PasswordDetailsDialog(
        item: item,
      ),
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
  actions: [
    IconButton(
      icon: const Icon(
        Icons.password,
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                const PasswordGeneratorScreen(),
          ),
        );
      },
    ),
  ],
),
      body: loading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : RefreshIndicator(
              onRefresh:
                  loadPasswords,
              child: Column(
                children: [
                  Padding(
                    padding:
                        const EdgeInsets.all(
                            12),
                    child: TextField(
                      controller:
                          searchController,
                      onChanged:
                          searchPasswords,
                      decoration:
                          InputDecoration(
                        hintText:
                            'Search Passwords...',
                        prefixIcon:
                            const Icon(
                          Icons.search,
                        ),
                        border:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius
                                  .circular(
                            12,
                          ),
                        ),
                      ),
                    ),
                  ),

                  Expanded(
                    child:
                        filteredPasswords
                                .isEmpty
                            ? ListView(
                                children:
                                    const [
                                  SizedBox(
                                    height:
                                        250,
                                  ),
                                  Center(
                                    child:
                                        Text(
                                      'No Passwords Found',
                                    ),
                                  ),
                                ],
                              )
                            : ListView
                                .builder(
                                itemCount:
                                    filteredPasswords
                                        .length,
                                itemBuilder:
                                    (
                                  context,
                                  index,
                                ) {
                                  final item =
                                      filteredPasswords[
                                          index];

                                  return Card(
                                    margin:
                                        const EdgeInsets
                                            .all(
                                      10,
                                    ),
                                    child:
                                        ListTile(
                                      onTap:
                                          () {
                                        showPasswordDialog(
                                          item,
                                        );
                                      },
                                      title:
                                          Text(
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
                ],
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