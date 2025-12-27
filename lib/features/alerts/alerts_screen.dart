import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import '../../data/db/app_database.dart';
import '../../core/tenant.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  Future<List<Map>> load() async {
    final db = await AppDatabase.instance;
    return db.query('alerts');
  }

  @override
  void initState() {
    super.initState();
    AppDatabase.instance.then((db) {
      db.insert('alerts', {
        'id': 'evt1',
        'tenant_id': TENANT_ID,
        'machine_id': 'M-101',
        'message': 'Idle > 30 min',
        'severity': 'high',
        'status': 'created',
      }, conflictAlgorithm: ConflictAlgorithm.ignore);
    });
  }

  Future<void> update(Map a, String status) async {
    final db = await AppDatabase.instance;
    await db.update(
      'alerts',
      {
        'status': status,
        'acted_at': DateTime.now().toString(),
      },
      where: 'id=?',
      whereArgs: [a['id']],
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Alerts')),
      body: FutureBuilder(
        future: load(),
        builder: (_, snap) {
          if (!snap.hasData) return const SizedBox();
          final list = snap.data!;
          return ListView(
            children: list.map((a) {
              return Card(
                child: ListTile(
                  title: Text(a['message']),
                  subtitle: Text(a['status']),
                  trailing: a['status'] == 'created'
                      ? TextButton(
                    onPressed: () => update(a, 'acknowledged'),
                    child: const Text('Acknowledge'),
                  )
                      : a['status'] == 'acknowledged'
                      ? TextButton(
                    onPressed: () => update(a, 'cleared'),
                    child: const Text('Clear'),
                  )
                      : null,
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
