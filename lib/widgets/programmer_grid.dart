import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/programmer_provider.dart';

class ProgrammerGrid extends StatelessWidget {
  ProgrammerGrid({super.key});

  final List<String> _buttons = [
    "HEX",
    "DEC",
    "OCT",
    "BIN",
    "A",
    "B",
    "C",
    "D",
    "E",
    "F",
    "DEL",
    "CLEAR",
    "7",
    "8",
    "9",
    "AND",
    "4",
    "5",
    "6",
    "OR",
    "1",
    "2",
    "3",
    "XOR",
    "0",
    "<<",
    ">>",
    "NOT",
    "=",
  ];

  @override
  Widget build(BuildContext context) {
    final prog = Provider.of<ProgrammerProvider>(context);

    return GridView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: _buttons.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
      ),
      itemBuilder: (context, i) {
        final label = _buttons[i];

        // Check disabled (A–F) when not HEX
        final bool isHexLetter = ["A", "B", "C", "D", "E", "F"].contains(label);
        final bool disabled = isHexLetter && prog.base != NumberBase.hex;

        // Style
        Color bg = Colors.grey.shade200;
        Color text = Colors.black;

        if (disabled) {
          bg = Colors.grey.shade400;
          text = Colors.grey.shade600;
        }

        if (label == "CLEAR") bg = Colors.orange.shade100;
        if (label == "DEL") bg = Colors.red.shade200;
        if (["AND", "OR", "XOR", "<<", ">>", "NOT"].contains(label)) {
          bg = Colors.grey.shade300;
        }
        if (["HEX", "DEC", "OCT", "BIN"].contains(label)) {
          bg = Colors.blue.shade100;
        }
        if (label == "=") {
          bg = Colors.lightBlue;
          text = Colors.white;
        }

        return ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: bg,
            foregroundColor: text,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: EdgeInsets.zero,
            elevation: 1,
          ),
          onPressed: disabled
              ? null // 🚀 NÚT BỊ VÔ HIỆU
              : () {
                  switch (label) {
                    case "HEX":
                      prog.setBase(NumberBase.hex);
                      break;
                    case "DEC":
                      prog.setBase(NumberBase.dec);
                      break;
                    case "OCT":
                      prog.setBase(NumberBase.oct);
                      break;
                    case "BIN":
                      prog.setBase(NumberBase.bin);
                      break;
                    case "CLEAR":
                      prog.clear();
                      break;
                    case "DEL":
                      prog.delete();
                      break;
                    case "=":
                      prog.calculate();
                      break;
                    case "AND":
                    case "OR":
                    case "XOR":
                    case "<<":
                    case ">>":
                      prog.selectOperator(label);
                      break;
                    case "NOT":
                      prog.notOperation();
                      break;
                    default:
                      prog.add(label);
                  }
                },
          child: Text(
            label,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
        );
      },
    );
  }
}
