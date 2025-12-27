import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import '../../data/db/app_database.dart';
import '../../core/tenant.dart';

class MaintenanceScreen extends StatefulWidget {
  final Map machine;
  const MaintenanceScreen({super.key, required this.machine});

  @override
  State<MaintenanceScreen> createState() => _MaintenanceScreenState();
}

class _MaintenanceScreenState extends State<MaintenanceScreen> {
  Future<List<Map>> load() async {
    final db = await AppDatabase.instance;
    return db.query(
      'maintenance_tasks',
      where: 'machine_id=?',
      whereArgs: [widget.machine['id']],
    );
  }

  Future<void> toggle(Map task) async {
    final db = await AppDatabase.instance;
    await db.update(
      'maintenance_tasks',
      {
        'completed_ts':
        task['completed_ts'] == null ? DateTime.now().toString() : null,
        'sync_status': 'pending',
      },
      where: 'id=?',
      whereArgs: [task['id']],
    );
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    AppDatabase.instance.then((db) {
      db.insert('maintenance_tasks', {
        'id': 'maint-${widget.machine['id']}',
        'tenant_id': TENANT_ID,
        'machine_id': widget.machine['id'],
        'title': 'Lubrication Check',
        'completed_ts': null,
        'sync_status': 'synced',
      }, conflictAlgorithm: ConflictAlgorithm.ignore);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Maintenance')),
      body: FutureBuilder(
        future: load(),
        builder: (_, snap) {
          if (!snap.hasData) return const SizedBox();
          final list = snap.data!;
          return ListView(
            children: list.map((t) {
              final done = t['completed_ts'] != null;
              return CheckboxListTile(
                title: Text(t['title']),
                value: done,
                onChanged: (_) => toggle(t),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
