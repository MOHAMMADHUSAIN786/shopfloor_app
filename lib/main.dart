import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app.dart';
import 'core/ConnectivityListener.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  ConnectivityListener.start();

  runApp(
    const ProviderScope(
      child: ShopFloorApp(),
    ),
  );
}
