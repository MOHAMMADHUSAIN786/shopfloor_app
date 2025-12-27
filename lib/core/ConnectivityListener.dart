import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../providers/sync_provider.dart';

class ConnectivityListener {
  static StreamSubscription<List<ConnectivityResult>>? _sub;

  static void start() {
    _sub = Connectivity()
        .onConnectivityChanged
        .listen((List<ConnectivityResult> results) async {
      if (!results.contains(ConnectivityResult.none)) {
        await SyncService.syncAll();
      }
    });
  }

  static void stop() {
    _sub?.cancel();
  }
}
