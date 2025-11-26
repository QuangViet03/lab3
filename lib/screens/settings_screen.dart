import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../providers/calculator_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);
    final calc = Provider.of<CalculatorProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text("Dark Mode"),
            value: theme.themeMode == ThemeMode.dark,
            onChanged: (_) => theme.toggleTheme(),
          ),
          SwitchListTile(
            title: const Text("Degree Mode (vs Radian)"),
            value: calc.isDegree,
            onChanged: (_) => calc.toggleAngleMode(),
          ),
        ],
      ),
    );
  }
}
