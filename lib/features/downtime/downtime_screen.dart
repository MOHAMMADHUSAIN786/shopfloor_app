import 'package:flutter/material.dart';
import '../../data/db/app_database.dart';
import '../../core/tenant.dart';
import 'reason_picker.dart';

class DowntimeScreen extends StatefulWidget {
  final Map machine;
  const DowntimeScreen({super.key, required this.machine});

  @override
  State<DowntimeScreen> createState() => _DowntimeScreenState();
}

class _DowntimeScreenState extends State<DowntimeScreen> {
  bool running = false;
  String? parent;
  String? child;

  Future<void> toggle() async {
    final db = await AppDatabase.instance;

    if (!running) {
      if (parent == null || child == null) return;

      final active = await db.query(
        'downtime_events',
        where: 'machine_id=? AND end_ts IS NULL',
        whereArgs: [widget.machine['id']],
      );

      if (active.isNotEmpty) return;

      await db.insert('downtime_events', {
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'tenant_id': TENANT_ID,
        'machine_id': widget.machine['id'],
        'start_ts': DateTime.now().toIso8601String(),
        'reason_parent': parent,
        'reason_child': child,
        'sync_status': 'pending',
      });
    } else {
      await db.update(
        'downtime_events',
        {
          'end_ts': DateTime.now().toIso8601String(),
          'sync_status': 'pending',
        },
        where: 'machine_id=? AND end_ts IS NULL',
        whereArgs: [widget.machine['id']],
      );
    }

    setState(() => running = !running);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Downtime')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ListTile(
              title: const Text('Reason'),
              subtitle: Text(
                  parent == null ? 'Select' : '$parent → $child'),
              onTap: () => showModalBottomSheet(
                context: context,
                builder: (_) => ReasonPicker(
                  onSelect: (p, c) {
                    setState(() {
                      parent = p;
                      child = c;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: toggle,
              child: Text(running ? 'End Downtime' : 'Start Downtime'),
            ),
          ],
        ),
      ),
    );
  }
}
