import 'package:flutter/material.dart';
import 'features/auth/auth_gate.dart';

class ShopFloorApp extends StatelessWidget {
  const ShopFloorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ShopFloor',
      theme: ThemeData(useMaterial3: true),
      home: const AuthGate(),
    );
  }
}
