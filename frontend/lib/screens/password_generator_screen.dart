import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PasswordGeneratorScreen
    extends StatefulWidget {
  const PasswordGeneratorScreen({
    super.key,
  });

  @override
  State<PasswordGeneratorScreen>
      createState() =>
          _PasswordGeneratorScreenState();
}

class _PasswordGeneratorScreenState
    extends State<PasswordGeneratorScreen> {
  double length = 16;

  bool uppercase = true;
  bool lowercase = true;
  bool numbers = true;
  bool symbols = true;

  String generatedPassword = '';

  void generatePassword() {
    String chars = '';

    if (uppercase) {
      chars +=
          'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    }

    if (lowercase) {
      chars +=
          'abcdefghijklmnopqrstuvwxyz';
    }

    if (numbers) {
      chars += '0123456789';
    }

    if (symbols) {
      chars += '!@#\$%^&*()_+-=';
    }

    if (chars.isEmpty) {
      return;
    }

    final random = Random();

    generatedPassword =
        List.generate(
      length.toInt(),
      (index) =>
          chars[random.nextInt(
        chars.length,
      )],
    ).join();

    setState(() {});
  }

  @override
  Widget build(
      BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Password Generator',
        ),
      ),
      body: Padding(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Text(
              'Length: ${length.toInt()}',
            ),

            Slider(
              min: 8,
              max: 32,
              value: length,
              onChanged: (value) {
                setState(() {
                  length = value;
                });
              },
            ),

            CheckboxListTile(
              value: uppercase,
              title: const Text(
                  'Uppercase'),
              onChanged: (value) {
                setState(() {
                  uppercase =
                      value!;
                });
              },
            ),

            CheckboxListTile(
              value: lowercase,
              title: const Text(
                  'Lowercase'),
              onChanged: (value) {
                setState(() {
                  lowercase =
                      value!;
                });
              },
            ),

            CheckboxListTile(
              value: numbers,
              title: const Text(
                  'Numbers'),
              onChanged: (value) {
                setState(() {
                  numbers = value!;
                });
              },
            ),

            CheckboxListTile(
              value: symbols,
              title: const Text(
                  'Symbols'),
              onChanged: (value) {
                setState(() {
                  symbols = value!;
                });
              },
            ),

            const SizedBox(
              height: 20,
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed:
                    generatePassword,
                child: const Text(
                  'Generate',
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            SelectableText(
  generatedPassword.isEmpty
      ? 'No password generated yet'
      : generatedPassword,
  style: const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  ),
),

            const SizedBox(
              height: 10,
            ),

            ElevatedButton(
              onPressed: () async {

  if (generatedPassword.isEmpty) {

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(
      const SnackBar(
        content: Text(
          'Click on Generate to create password',
        ),
      ),
    );

    return;
  }

  await Clipboard.setData(
    ClipboardData(
      text: generatedPassword,
    ),
  );

  if (!mounted) {
    return;
  }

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
                'Copy Password',
              ),
            )
          ],
        ),
      ),
    );
  }
}