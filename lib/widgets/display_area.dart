import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';

class DisplayArea extends StatelessWidget {
  const DisplayArea({super.key});

  @override
  Widget build(BuildContext context) {
    final calc = Provider.of<CalculatorProvider>(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white, // ⭐ NỀN TRẮNG
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // ===== INPUT (expression) =====
          Text(
            calc.expression,
            style: TextStyle(
              color: Colors.black87, // ⭐ MÀU CHỮ INPUT
              fontSize: 28,
              fontWeight: FontWeight.w400,
            ),
          ),

          const SizedBox(height: 8),

          // ===== RESULT =====
          Text(
            calc.result,
            style: const TextStyle(
              color: Colors.black, // ⭐ MÀU CHỮ KẾT QUẢ
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
