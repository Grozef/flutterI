import 'package:shared_preferences/shared_preferences.dart';

// Save
Future<void> saveInspection(String title) async {
  final prefs = await SharedPreferences.getInstance();
  final inspections = prefs.getStringList('inspections') ?? [];
  inspections.add(title);
  await prefs.setStringList('inspections', inspections);
}

// Fetch
Future<List<String>> getInspections() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getStringList('inspections') ?? [];
}
