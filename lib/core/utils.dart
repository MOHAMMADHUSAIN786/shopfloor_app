import 'dart:convert';
import 'package:flutter/services.dart';

Future<List<dynamic>> loadJsonList(String path) async {
  final data = await rootBundle.loadString(path);
  return jsonDecode(data);
}

Future<Map<String, dynamic>> loadJsonMap(String path) async {
  final data = await rootBundle.loadString(path);
  return jsonDecode(data);
}
