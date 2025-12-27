import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class AppDatabase {
  static Database? _db;

  static Future<Database> get instance async {
    if (_db != null) return _db!;
    _db = await _init();
    return _db!;
  }

  static Future<Database> _init() async {
    final path = join(await getDatabasesPath(), 'shopfloor.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, _) async {
        await db.execute('''
        CREATE TABLE machines(
          id TEXT PRIMARY KEY,
          name TEXT,
          type TEXT,
          status TEXT
        )''');

        await db.execute('''
        CREATE TABLE downtime_events(
          id TEXT PRIMARY KEY,
          tenant_id TEXT,
          machine_id TEXT,
          start_ts TEXT,
          end_ts TEXT,
          reason_parent TEXT,
          reason_child TEXT,
          sync_status TEXT
        )''');

        await db.execute('''
        CREATE TABLE maintenance_tasks(
          id TEXT PRIMARY KEY,
          tenant_id TEXT,
          machine_id TEXT,
          title TEXT,
          completed_ts TEXT,
          sync_status TEXT
        )''');

        await db.execute('''
        CREATE TABLE alerts(
          id TEXT PRIMARY KEY,
          tenant_id TEXT,
          machine_id TEXT,
          message TEXT,
          severity TEXT,
          status TEXT,
          acted_by TEXT,
          acted_at TEXT
        )''');
      },
    );
  }
}
