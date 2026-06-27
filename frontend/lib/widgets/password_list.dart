import 'package:flutter/material.dart';

class PasswordList extends StatelessWidget {
  final List passwords;

  final Function(Map item) onTap;

  final Function(Map item) onDelete;

  const PasswordList({
    super.key,
    required this.passwords,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    if (passwords.isEmpty) {
      return ListView(
        children: const [
          SizedBox(height: 250),
          Center(child: Text('No Passwords Found')),
        ],
      );
    }

    return ListView.builder(
      itemCount: passwords.length,
      itemBuilder: (context, index) {
        final item = passwords[index];

        return Card(
          margin: const EdgeInsets.all(10),
          child: ListTile(
            onTap: () {
              onTap(item);
            },
            title: Text(item['site_name']),
            subtitle: Text(item['username']),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                onDelete(item);
              },
            ),
          ),
        );
      },
    );
  }
}
