import 'package:sqflite/sqflite.dart';

import '../../core/utils.dart';
import 'app_database.dart';

class SeedHelper {
  static Future<void> seedMachinesIfNeeded() async {
    final db = await AppDatabase.instance;

    final count =
    Sqflite.firstIntValue(await db.rawQuery('SELECT COUNT(*) FROM machines'));

    if (count != null && count > 0) return;

    final machines =
    await loadJsonList('lib/data/seed/machines.json');

    for (final m in machines) {
      await db.insert('machines', {
        'id': m['id'],
        'name': m['name'],
        'type': m['type'],
        'status': 'RUN'
      });
    }
  }
}
