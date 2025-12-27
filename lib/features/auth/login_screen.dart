import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/auth_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final emailCtrl = TextEditingController();
  String role = 'operator';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: emailCtrl,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            const SizedBox(height: 16),
            ToggleButtons(
              isSelected: [role == 'operator', role == 'supervisor'],
              onPressed: (i) {
                setState(() {
                  role = i == 0 ? 'operator' : 'supervisor';
                });
              },
              children: const [
                Padding(padding: EdgeInsets.all(8), child: Text('Operator')),
                Padding(padding: EdgeInsets.all(8), child: Text('Supervisor')),
              ],
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                ref
                    .read(authProvider.notifier)
                    .login(emailCtrl.text, role);
              },
              child: const Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}
