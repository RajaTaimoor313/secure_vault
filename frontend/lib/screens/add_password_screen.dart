import 'package:flutter/material.dart';

import '../services/vault_service.dart';

class AddPasswordScreen extends StatefulWidget {
  const AddPasswordScreen({super.key});

  @override
  State<AddPasswordScreen> createState() =>
      _AddPasswordScreenState();
}

class _AddPasswordScreenState
    extends State<AddPasswordScreen> {

  final siteController =
      TextEditingController();

  final usernameController =
      TextEditingController();

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  final categoryController =
      TextEditingController();

  bool isLoading = false;

  Future<void> savePassword() async {

    setState(() {
      isLoading = true;
    });

    final success =
        await VaultService().addPassword(
      siteName:
          siteController.text.trim(),
      username:
          usernameController.text.trim(),
      email:
          emailController.text.trim(),
      password:
          passwordController.text,
      category:
          categoryController.text.trim(),
    );

    if (!mounted) return;

    setState(() {
      isLoading = false;
    });

    if (success) {

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(
        const SnackBar(
          content: Text(
            'Password Saved',
          ),
        ),
      );

      Navigator.pop(context);

    } else {

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(
        const SnackBar(
          content: Text(
            'Failed To Save',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Add Password',
        ),
      ),
      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller:
                  siteController,
              decoration:
                  const InputDecoration(
                labelText:
                    'Site Name',
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller:
                  usernameController,
              decoration:
                  const InputDecoration(
                labelText:
                    'Username',
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller:
                  emailController,
              decoration:
                  const InputDecoration(
                labelText:
                    'Email',
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller:
                  passwordController,
              obscureText: true,
              decoration:
                  const InputDecoration(
                labelText:
                    'Password',
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller:
                  categoryController,
              decoration:
                  const InputDecoration(
                labelText:
                    'Category',
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed:
                    isLoading
                        ? null
                        : savePassword,
                child: isLoading
                    ? const CircularProgressIndicator()
                    : const Text(
                        'Save Password',
                      ),
              ),
            )
          ],
        ),
      ),
    );
  }
}