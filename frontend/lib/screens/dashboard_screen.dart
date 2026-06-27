import 'package:flutter/material.dart';
import '../services/security_analyzer.dart';
import '../services/export_service.dart';
import 'password_generator_screen.dart';
import '../widgets/dashboard_header.dart';
import '../utils/dashboard_helper.dart';
import '../widgets/password_list.dart';
import '../services/inactivity_service.dart';
import 'login_screen.dart';
import 'security_audit_screen.dart';
import '../services/vault_service.dart';
import 'add_password_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int securityScore = 100;

  int weakPasswords = 0;

  int strongPasswords = 0;

  int uniquePasswords = 0;
  List passwords = [];

  List filteredPasswords = [];

  List<Map<String, dynamic>> reusedPasswords = [];

  bool loading = true;

  final searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    loadPasswords();

    setupAutoLock();
  }

  Future<void> exportCsv() async {
    try {
      final path = await ExportService().exportPasswords(passwords);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('CSV Exported:\n$path'),
          duration: const Duration(seconds: 5),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Export Failed: $e')));
    }
  }

  void registerActivity() {
    InactivityService().resetTimer();
  }

  void setupAutoLock() {
    InactivityService().onTimeout = () {
      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
        (route) => false,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Session expired. Please login again.')),
      );
    };

    InactivityService().startTimer();
  }

  Future<void> loadPasswords() async {
    final data = await VaultService().getPasswords();

    passwords = data;

    filteredPasswords = data;

    reusedPasswords = SecurityAnalyzer.detectReusedPasswords(passwords);

    final result = SecurityAnalyzer.calculateSecurityScore(
      passwords: passwords,
      reusedCount: reusedPasswords.length,
    );

    securityScore = result['score']!;

    weakPasswords = result['weak']!;

    strongPasswords = result['strong']!;

    uniquePasswords = result['unique']!;

    setState(() {
      loading = false;
    });
  }

  Future<void> deletePassword(int id) async {
    final success = await VaultService().deletePassword(id);

    if (!mounted) return;

    if (success) {
      await loadPasswords();

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Password Deleted')));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed To Delete Password')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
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
            title: const Text('Secure Vault'),
            actions: [
              IconButton(
                icon: const Icon(Icons.download),
                tooltip: 'Export CSV',
                onPressed: exportCsv,
              ),
              IconButton(
                icon: const Icon(Icons.security),
                onPressed: () async {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SecurityAuditScreen(
                        securityScore: securityScore,
                        weakPasswords: weakPasswords,
                        reusedPasswords: reusedPasswords.length,
                        strongPasswords: strongPasswords,
                        uniquePasswords: uniquePasswords,
                      ),
                    ),
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.password),
                onPressed: () async {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PasswordGeneratorScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
          body: loading
              ? const Center(child: CircularProgressIndicator())
              : RefreshIndicator(
                  onRefresh: loadPasswords,
                  child: Column(
                    children: [
                      DashboardHeader(
                        securityScore: securityScore,
                        weakPasswords: weakPasswords,
                        reusedCount: reusedPasswords.length,
                        strongPasswords: strongPasswords,
                        uniquePasswords: uniquePasswords,
                        reusedPasswords: reusedPasswords,
                        searchController: searchController,
                        onSearch: (value) {
                          setState(() {
                            filteredPasswords = DashboardHelper.searchPasswords(
                              passwords: passwords,
                              query: value,
                            );
                          });
                        },
                      ),
                      Expanded(
                        child: PasswordList(
                          passwords: filteredPasswords,

                          onTap: (item) {
                            DashboardHelper.showPasswordDialog(
                              context: context,
                              item: item,
                            );
                          },

                          onDelete: (item) async {
                            final confirmed =
                                await DashboardHelper.showDeleteDialog(
                                  context: context,
                                  item: item,
                                );

                            if (confirmed) {
                              await deletePassword(item['id']);
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
          floatingActionButton: FloatingActionButton(
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddPasswordScreen()),
              );
              await loadPasswords();
            },
            child: const Icon(Icons.add),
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
