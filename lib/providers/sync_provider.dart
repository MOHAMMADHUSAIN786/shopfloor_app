import '../data/db/app_database.dart';

class SyncService {
  static Future<void> syncAll() async {
    final db = await AppDatabase.instance;

    await db.update('downtime_events', {'sync_status': 'synced'},
        where: "sync_status='pending'");

    await db.update('maintenance_tasks', {'sync_status': 'synced'},
        where: "sync_status='pending'");
  }
}
