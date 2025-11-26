import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../providers/history_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);
    final history = Provider.of<HistoryProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text("Dark Mode"),
            value: theme.isDark,
            onChanged: (v) => theme.toggleTheme(),
          ),
          ListTile(
            title: const Text("Clear History"),
            trailing: const Icon(Icons.delete_forever, color: Colors.red),
            onTap: () {
              history.clearHistory();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("History cleared")),
              );
            },
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              "Version: 1.0.0\nMade by Cuong",
              style: TextStyle(color: Colors.grey),
            ),
          )
        ],
      ),
    );
  }
}
