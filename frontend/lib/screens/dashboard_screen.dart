import 'package:flutter/material.dart';
import '../services/export_service.dart';
import 'password_generator_screen.dart';
import '../services/inactivity_service.dart';
import 'login_screen.dart';
import '../widgets/security_score_card.dart';
import '../widgets/password_details_dialog.dart';
import '../widgets/reused_password_alert.dart';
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

      int securityScore = 100;

int weakPasswords = 0;

int strongPasswords = 0;

int uniquePasswords = 0;
  List passwords = [];

  List filteredPasswords = [];

  List<Map<String, dynamic>>
      reusedPasswords = [];

  bool loading = true;

  final searchController =
      TextEditingController();

@override
void initState() {
  super.initState();

  loadPasswords();

  setupAutoLock();
}

Future<void> exportCsv() async {

  try {

    final path =
        await ExportService()
            .exportPasswords(
      passwords,
    );

    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(
      SnackBar(
        content: Text(
          'CSV Exported:\n$path',
        ),
        duration:
            const Duration(
          seconds: 5,
        ),
      ),
    );

  } catch (e) {

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(
      SnackBar(
        content: Text(
          'Export Failed: $e',
        ),
      ),
    );
  }
}

void registerActivity() {
  InactivityService().resetTimer();
}

void detectReusedPasswords() {

  Map<String, List<String>>
      passwordGroups = {};

  for (var item in passwords) {

    final password =
        item['password']
            .toString();

    final site =
        item['site_name']
            .toString();

    if (!passwordGroups
        .containsKey(password)) {

      passwordGroups[
          password] = [];
    }

    passwordGroups[
            password]!
        .add(site);
  }

  List<Map<String, dynamic>>
      results = [];

  passwordGroups.forEach(
    (password, sites) {

      if (sites.length > 1) {

        results.add({
          'password': password,
          'count': sites.length,
          'sites': sites,
        });
      }
    },
  );

  reusedPasswords = results;
}

void setupAutoLock() {

  InactivityService().onTimeout = () {

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const LoginScreen(),
      ),
      (route) => false,
    );

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(
      const SnackBar(
        content: Text(
          'Session expired. Please login again.',
        ),
      ),
    );
  };

  InactivityService().startTimer();
}

void calculateSecurityScore() {

  int score = 100;

  int weak = 0;

  int strong = 0;

  Set<String> unique = {};

  for (var item in passwords) {

    final password =
        item['password']
            .toString();

    unique.add(password);

    int strengthScore = 0;

    if (password.length >= 8) {
      strengthScore++;
    }

    if (password.length >= 12) {
      strengthScore++;
    }

    if (RegExp(r'[A-Z]')
        .hasMatch(password)) {
      strengthScore++;
    }

    if (RegExp(r'[a-z]')
        .hasMatch(password)) {
      strengthScore++;
    }

    if (RegExp(r'[0-9]')
        .hasMatch(password)) {
      strengthScore++;
    }

    if (RegExp(
      r'[!@#\$%^&*(),.?":{}|<>]',
    ).hasMatch(password)) {
      strengthScore++;
    }

    if (strengthScore <= 2) {

      weak++;

      score -= 15;

    } else if (strengthScore <= 4) {

      weak++;

      score -= 5;

    } else {

      strong++;
    }
  }

  score -=
      reusedPasswords.length *
          20;

  if (score < 0) {
    score = 0;
  }

  securityScore =
      score;

  weakPasswords =
      weak;

  strongPasswords =
      strong;

  uniquePasswords =
      unique.length;
}

  Future<void> loadPasswords() async {

    final data =
        await VaultService()
            .getPasswords();

    passwords = data;

    filteredPasswords = data;

    detectReusedPasswords();

    calculateSecurityScore();

    setState(() {
      loading = false;
    });
  }

  Future<void> deletePassword(
      int id) async {

    final success =
        await VaultService()
            .deletePassword(id);

    if (!mounted) return;

    if (success) {

      await loadPasswords();

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(
        const SnackBar(
          content: Text(
            'Password Deleted',
          ),
        ),
      );

    } else {

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(
        const SnackBar(
          content: Text(
            'Failed To Delete Password',
          ),
        ),
      );
    }
  }

  Future<void> showDeleteDialog(
      Map item) async {

    final result =
        await showDialog<bool>(
      context: context,
      builder: (context) {

        return AlertDialog(
          title: const Text(
            'Delete Password?',
          ),
          content: Column(
            mainAxisSize:
                MainAxisSize.min,
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [

              Text(
                'Site: ${item['site_name']}',
              ),

              const SizedBox(
                height: 10,
              ),

              const Text(
                'This action cannot be undone.',
              ),
            ],
          ),
          actions: [

            TextButton(
              onPressed: () {

                Navigator.pop(
                  context,
                  false,
                );
              },
              child: const Text(
                'Cancel',
              ),
            ),

            ElevatedButton(
              onPressed: () {

                Navigator.pop(
                  context,
                  true,
                );
              },
              child: const Text(
                'Delete',
              ),
            ),
          ],
        );
      },
    );

    if (result == true) {

      await deletePassword(
        item['id'],
      );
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

return MouseRegion(
  onHover: (_) {
    registerActivity();
  },
  child: Listener(
    onPointerDown: (_) {
      registerActivity();
    },
    child: Scaffold(
      appBar: AppBar(
        title: const Text(
          'Secure Vault',
        ),
        actions: [
IconButton(
  icon: const Icon(
    Icons.download,
  ),
  tooltip: 'Export CSV',
  onPressed: exportCsv,
),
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

                  SecurityScoreCard(
  score: securityScore,
  weakPasswords:
      weakPasswords,
  reusedPasswords:
      reusedPasswords.length,
  strongPasswords:
      strongPasswords,
  uniquePasswords:
      uniquePasswords,
),

                  ReusedPasswordAlert(
                    reusedPasswords:
                        reusedPasswords,
                  ),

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

                                          showDeleteDialog(
                                            item,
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

          await loadPasswords();
        },
        child: const Icon(
          Icons.add,
        ),
      ),
    ),
  ),
    );
  }
  @override
void dispose() {

  InactivityService().stopTimer();

  searchController.dispose();

  super.dispose();
}
}