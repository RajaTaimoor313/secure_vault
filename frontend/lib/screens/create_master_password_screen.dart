import 'package:flutter/material.dart';

class CreateMasterPasswordScreen
    extends StatefulWidget {
  const CreateMasterPasswordScreen({
    super.key,
  });

  @override
  State<CreateMasterPasswordScreen>
      createState() =>
          _CreateMasterPasswordScreenState();
}

class _CreateMasterPasswordScreenState
    extends State<CreateMasterPasswordScreen> {

  final passwordController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Create Master Password',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(
          20,
        ),
        child: Column(
          children: [

            TextField(
              controller:
                  passwordController,
              obscureText: true,
              decoration:
                  const InputDecoration(
                labelText:
                    'Master Password',
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            ElevatedButton(
              onPressed: () {},
              child: const Text(
                'Create Password',
              ),
            )
          ],
        ),
      ),
    );
  }
}