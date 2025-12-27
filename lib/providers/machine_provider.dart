import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/db/app_database.dart';

final FutureProvider machineProvider = FutureProvider((ref) async {
  final db = await AppDatabase.instance;
  final data = await db.query('machines');

  if (data.isEmpty) {
    await db.insert('machines',
        {'id': 'M-101', 'name': 'Cutter 1', 'type': 'cutter', 'status': 'RUN'});
    await db.insert('machines',
        {'id': 'M-102', 'name': 'Roller A', 'type': 'roller', 'status': 'RUN'});
    await db.insert('machines', {
      'id': 'M-103',
      'name': 'Packing West',
      'type': 'packer',
      'status': 'RUN'
    });
    return ref.refresh(machineProvider).value;
  }

  return data;
});
