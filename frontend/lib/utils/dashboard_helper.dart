import 'package:flutter/material.dart';

import '../widgets/password_details_dialog.dart';

class DashboardHelper {
  static void showPasswordDialog({
    required BuildContext context,
    required Map item,
  }) {
    showDialog(
      context: context,
      builder: (_) => PasswordDetailsDialog(item: item),
    );
  }

  static Future<bool> showDeleteDialog({
    required BuildContext context,
    required Map item,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Delete Password?'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Site: ${item['site_name']}'),
              const SizedBox(height: 10),
              const Text('This action cannot be undone.'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    return result ?? false;
  }

  static List searchPasswords({
    required List passwords,
    required String query,
  }) {
    if (query.isEmpty) {
      return passwords;
    }

    return passwords.where((item) {
      final site = item['site_name'].toString().toLowerCase();

      final username = item['username'].toString().toLowerCase();

      return site.contains(query.toLowerCase()) ||
          username.contains(query.toLowerCase());
    }).toList();
  }
}
