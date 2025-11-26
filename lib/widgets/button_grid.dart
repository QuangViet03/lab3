import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';

class ButtonGrid extends StatelessWidget {
  final List<String> buttons = [
    "C",
    "DEL",
    "%",
    "÷",
    "7",
    "8",
    "9",
    "×",
    "4",
    "5",
    "6",
    "-",
    "1",
    "2",
    "3",
    "+",
    "±",
    "0",
    ".",
    "=",
  ];

  @override
  Widget build(BuildContext context) {
    final calc = Provider.of<CalculatorProvider>(context);

    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: buttons.length,
      itemBuilder: (context, index) {
        String b = buttons[index];

        // ───────────────────────
        // Style từng nút riêng
        // ───────────────────────
        Color bgColor;
        Color textColor = Colors.white;

        if (b == "C") {
          bgColor = Colors.orangeAccent;
          textColor = Colors.black;
        } else if (b == "DEL") {
          bgColor = Colors.redAccent.shade100;
          textColor = Colors.black;
        } else if (["÷", "×", "-", "+", "%", "±"].contains(b)) {
          bgColor = Colors.grey.shade700;
        } else if (b == "=") {
          bgColor = Colors.lightBlueAccent;
          textColor = Colors.black;
        } else {
          // số
          bgColor = Colors.grey.shade900;
          textColor = Colors.white;
        }

        return ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: bgColor,
            foregroundColor: textColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: EdgeInsets.zero,
          ),
          onPressed: () {
            switch (b) {
              case "C":
                calc.clear();
                break;
              case "DEL":
                calc.delete();
                break;
              case "=":
                calc.calculate(context);
                break;

              default:
                calc.add(b);
            }
          },
          child: Text(
            b,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        );
      },
    );
  }
}
