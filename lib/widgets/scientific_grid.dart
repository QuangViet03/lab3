import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';

class ScientificGrid extends StatelessWidget {
  final List<String> sciButtons = [
    "sin(",
    "cos(",
    "tan(",
    "ln(",
    "log(",
    "(",
    ")",
    "√(",
    "x²",
    "xʸ",
    "π",
    "e",
    "C",
    "DEL",
    "=",
  ];

  @override
  Widget build(BuildContext context) {
    final calc = Provider.of<CalculatorProvider>(context);

    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 5,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: sciButtons.length,
      itemBuilder: (context, index) {
        final btn = sciButtons[index];

        // ----------- COLORS -----------
        Color bgColor;
        Color textColor = Colors.white;

        if (btn == "C") {
          bgColor = Colors.orangeAccent;
          textColor = Colors.black;
        } else if (btn == "DEL") {
          bgColor = Colors.redAccent.shade100;
          textColor = Colors.black;
        } else if (btn == "=") {
          bgColor = Colors.lightBlueAccent;
          textColor = Colors.black;
        } else if (["(", ")", "x²", "xʸ", "√(", "π", "e"].contains(btn)) {
          bgColor = Colors.grey.shade600;
          textColor = Colors.black;
        } else {
          // Scientific functions
          bgColor = Colors.grey.shade800;
          textColor = Colors.white;
        }

        return ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: bgColor,
            foregroundColor: textColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            padding: EdgeInsets.zero,
          ),
          onPressed: () {
            switch (btn) {
              case "C":
                calc.clear();
                break;
              case "DEL":
                calc.delete();
                break;
              case "=":
                calc.calculate(context);
                break;

              case "x²":
                calc.add("^(2)");
                break;
              case "xʸ":
                calc.add("^");
                break;
              default:
                calc.add(btn);
            }
          },
          child: Text(
            btn,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        );
      },
    );
  }
}
