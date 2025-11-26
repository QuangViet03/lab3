import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/programmer_provider.dart';

class ProgrammerDisplay extends StatelessWidget {
  const ProgrammerDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    final prog = Provider.of<ProgrammerProvider>(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white, // ⭐ NỀN TRẮNG
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // BASE LABEL
          Text(
            "Base: ${prog.base.name.toUpperCase()}",
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey.shade700,
            ),
          ),

          const SizedBox(height: 6),

          // FULL EXPRESSION
          Text(
            prog.input.isEmpty ? "0" : prog.input,
            style: const TextStyle(
              fontSize: 26,
              color: Colors.black87, // ⭐ ĐỔI MÀU ĐEN
            ),
          ),

          const SizedBox(height: 8),

          // RESULT
          Text(
            prog.result,
            style: const TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Colors.black, // ⭐ ĐỔI MÀU ĐEN
            ),
          ),
        ],
      ),
    );
  }
}
