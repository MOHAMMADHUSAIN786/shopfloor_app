import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final reasonProvider = FutureProvider<List<dynamic>>((ref) async {
  final raw = await rootBundle.loadString('lib/data/seed/reasons.json');
  return jsonDecode(raw);
});
