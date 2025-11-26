import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String historyKey = "calc_history";

  /// Save entire history list
  static Future<void> saveHistory(List<String> history) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(historyKey, history);
  }

  /// Load all
  static Future<List<String>> loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(historyKey) ?? [];
  }
}
