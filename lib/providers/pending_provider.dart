import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqflite/sqflite.dart';
import '../data/db/app_database.dart';

final pendingCountProvider = FutureProvider<int>((ref) async {
  final db = await AppDatabase.instance;

  final d = Sqflite.firstIntValue(
    await db.rawQuery(
        "SELECT COUNT(*) FROM downtime_events WHERE sync_status='pending'"),
  ) ??
      0;

  final m = Sqflite.firstIntValue(
    await db.rawQuery(
        "SELECT COUNT(*) FROM maintenance_tasks WHERE sync_status='pending'"),
  ) ??
      0;

  return d + m;
});
