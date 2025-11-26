import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class HistoryProvider extends ChangeNotifier {
  List<String> history = [];

  HistoryProvider() {
    load();
  }

  Future<void> load() async {
    history = await StorageService.loadHistory();
    notifyListeners();
  }

  /// Add new line to history
  void addHistory(String expression, String result) {
    final entry = "$expression = $result";

    history.insert(0, entry); // newest first

    if (history.length > 50) {
      history.removeLast();
    }

    StorageService.saveHistory(history);
    notifyListeners();
  }

  /// Clear all
  void clearHistory() {
    history.clear();
    StorageService.saveHistory(history);
    notifyListeners();
  }
}
