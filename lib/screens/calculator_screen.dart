import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../widgets/display_area.dart';
import '../widgets/button_grid.dart';
import '../widgets/scientific_grid.dart';
import '../widgets/angle_switch.dart';
import '../widgets/programmer_grid.dart';
import '../widgets/programmer_display.dart';

import '../screens/history_screen.dart';
import '../screens/settings_screen.dart';

import '../providers/calculator_provider.dart';
import '../providers/programmer_provider.dart';

enum CalculatorMode { basic, scientific, programmer }

class CalculatorScreen extends StatefulWidget {
  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  CalculatorMode mode = CalculatorMode.basic;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Máy Tính Nâng Cao"),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () async {
              final returned = await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HistoryScreen()),
              );

              // Nếu người dùng bấm vào 1 phép tính trong history
              if (returned != null && returned is String) {
                _applyHistoryExpression(returned);
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Thanh chọn mode
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _modeButton("Cơ Bản", CalculatorMode.basic),
                  _modeButton("Phép Tính Sin(x)", CalculatorMode.scientific),
                  _modeButton("Nâng Cao", CalculatorMode.programmer),
                ],
              ),
            ),

            if (mode == CalculatorMode.scientific) AngleSwitch(),

            Expanded(
              flex: 3,
              child: switch (mode) {
                CalculatorMode.programmer => const ProgrammerDisplay(),
                _ => DisplayArea(),
              },
            ),

            Expanded(
              flex: 7,
              child: switch (mode) {
                CalculatorMode.basic => ButtonGrid(),
                CalculatorMode.scientific => ScientificGrid(),
                CalculatorMode.programmer => ProgrammerGrid(),
              },
            ),
          ],
        ),
      ),
    );
  }

  // ⏳ Gán lịch sử vào màn hình hiện tại
  void _applyHistoryExpression(String item) {
    // item dạng: "12 + 3 = 15"

    if (!item.contains("=")) return;

    final parts = item.split("=");
    final left = parts[0].trim(); // phần biểu thức
    final right = parts[1].trim(); // phần kết quả

    if (mode == CalculatorMode.basic || mode == CalculatorMode.scientific) {
      final calc = Provider.of<CalculatorProvider>(context, listen: false);
      calc.expression = left;
      calc.result = right;
      setState(() {});
    }

    if (mode == CalculatorMode.programmer) {
      final prog = Provider.of<ProgrammerProvider>(context, listen: false);
      prog.input = right;
      prog.result = right;
      setState(() {});
    }
  }

  Widget _modeButton(String text, CalculatorMode m) {
    final bool selected = mode == m;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => mode = m),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: selected ? Colors.blueGrey : Colors.grey.shade800,
            borderRadius: BorderRadius.circular(20),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontWeight: selected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}
