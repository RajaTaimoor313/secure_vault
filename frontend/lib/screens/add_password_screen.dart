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

  bool hasStartedTypingPassword = false;

  bool hidePassword = true;

  String strengthText = 'Weak';

  Color strengthColor = Colors.red;

void checkPasswordStrength(
    String password) {

  int score = 0;

  if (password.length >= 8) {
    score++;
  }

  if (password.length >= 12) {
    score++;
  }

  if (RegExp(r'[A-Z]')
      .hasMatch(password)) {
    score++;
  }

  if (RegExp(r'[a-z]')
      .hasMatch(password)) {
    score++;
  }

  if (RegExp(r'[0-9]')
      .hasMatch(password)) {
    score++;
  }

  if (RegExp(
    r'[!@#\$%^&*(),.?":{}|<>]',
  ).hasMatch(password)) {
    score++;
  }

  setState(() {

    if (score <= 2) {

      strengthText =
          'Very Weak';

      strengthColor =
          Colors.red;

    } else if (score == 3) {

      strengthText =
          'Weak';

      strengthColor =
          Colors.orange;

    } else if (score == 4) {

      strengthText =
          'Medium';

      strengthColor =
          Colors.amber;

    } else if (score == 5) {

      strengthText =
          'Strong';

      strengthColor =
          Colors.green;

    } else {

      strengthText =
          'Very Strong';

      strengthColor =
          Colors.teal;
    }
  });
}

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

            const SizedBox(
              height: 15,
            ),

            TextField(
              controller:
                  usernameController,
              decoration:
                  const InputDecoration(
                labelText:
                    'Username',
              ),
            ),

            const SizedBox(
              height: 15,
            ),

            TextField(
              controller:
                  emailController,
              decoration:
                  const InputDecoration(
                labelText:
                    'Email',
              ),
            ),

            const SizedBox(
              height: 15,
            ),

            TextField(
              controller:
                  passwordController,
              obscureText:
                  hidePassword,
              onChanged: (value) {

  if (!hasStartedTypingPassword) {

    setState(() {

      hasStartedTypingPassword =
          true;
    });
  }

  checkPasswordStrength(
    value,
  );
},
              decoration:
                  InputDecoration(
                labelText:
                    'Password',
                suffixIcon:
                    IconButton(
                  onPressed: () {

                    setState(() {

                      hidePassword =
                          !hidePassword;
                    });
                  },
                  icon: Icon(
                    hidePassword
                        ? Icons.visibility
                        : Icons
                            .visibility_off,
                  ),
                ),
              ),
            ),

            const SizedBox(
              height: 10,
            ),

            if (hasStartedTypingPassword)
              Row(
                children: [

                  const Text(
                    'Strength: ',
                  ),

                  Text(
                    strengthText,
                    style: TextStyle(
                      color:
                          strengthColor,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ],
              ),

            if (hasStartedTypingPassword &&
                (strengthText ==
        'Very Weak' ||
    strengthText ==
        'Weak' ||
    strengthText ==
        'Medium'))
  Container(
    width: double.infinity,
    margin:
        const EdgeInsets.only(
      top: 12,
    ),
    padding:
        const EdgeInsets.all(
      12,
    ),
    decoration:
        BoxDecoration(
      color: Colors.orange
          .withValues(
        alpha: 0.1,
      ),
      borderRadius:
          BorderRadius.circular(
        12,
      ),
      border: Border.all(
        color:
            Colors.orange,
      ),
    ),
    child: const Row(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [

        Icon(
          Icons.warning_amber,
          color:
              Colors.orange,
        ),

        SizedBox(
          width: 10,
        ),

        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment
                    .start,
            children: [

              Text(
                'Security Recommendation',
                style:
                    TextStyle(
                  fontWeight:
                      FontWeight
                          .bold,
                ),
              ),

              SizedBox(
                height: 4,
              ),

              Text(
                'You should change this password or generate a stronger one.',
              ),
            ],
          ),
        ),
      ],
    ),
  ),

            const SizedBox(
              height: 15,
            ),

            TextField(
              controller:
                  categoryController,
              decoration:
                  const InputDecoration(
                labelText:
                    'Category',
              ),
            ),

            const SizedBox(
              height: 30,
            ),

            SizedBox(
              width:
                  double.infinity,
              child:
                  ElevatedButton(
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