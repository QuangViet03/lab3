import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/history_provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final history = Provider.of<HistoryProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("History"),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => history.clearHistory(),
          )
        ],
      ),
      body: ListView.builder(
        itemCount: history.history.length,
        itemBuilder: (context, i) {
          final item = history.history[i];
          return ListTile(
            title: Text(item),
            onTap: () {
              // When tapping history record,
              // send it back to calculator
              Navigator.pop(context, item);
            },
          );
        },
      ),
    );
  }
}
