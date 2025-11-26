import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
import 'package:provider/provider.dart';
import '../providers/history_provider.dart';

class CalculatorProvider extends ChangeNotifier {
  String expression = "";
  String result = "0";

  bool isDegree = true;

  void toggleAngleMode() {
    isDegree = !isDegree;
    notifyListeners();
  }

  void add(String value) {
    expression += value;
    notifyListeners();
  }

  void clear() {
    expression = "";
    result = "0";
    notifyListeners();
  }

  void delete() {
    if (expression.isNotEmpty) {
      expression = expression.substring(0, expression.length - 1);
      notifyListeners();
    }
  }

  String _convertExpression(String exp) {
    exp = exp
        .replaceAll("×", "*")
        .replaceAll("÷", "/")
        .replaceAll("√", "sqrt")
        .replaceAll("π", "3.141592653589793")
        .replaceAll("e", "2.718281828459045");

    if (isDegree) {
      exp = exp.replaceAllMapped(
        RegExp(r'(sin|cos|tan)\(([^)]+)\)'),
        (match) {
          final func = match.group(1)!;
          final value = match.group(2)!;
          return "$func(($value) * 0.017453292519943)";
        },
      );
    }

    return exp;
  }

  // ===============================
  // calculate(context)
  // ===============================
  void calculate(BuildContext context) {
    try {
      final math = ShuntingYardParser();
      String parsed = _convertExpression(expression);

      Expression exp = math.parse(parsed);
      double eval = exp.evaluate(EvaluationType.REAL, ContextModel());

      result = _clean(eval);

      // ⭐ LƯU HISTORY
      Provider.of<HistoryProvider>(context, listen: false)
          .addHistory(expression, result);
    } catch (e) {
      result = "Error";
    }
    notifyListeners();
  }

  String _clean(double value) {
    if (value == value.toInt()) {
      return value.toInt().toString();
    }
    return value.toString();
  }

  // ===============================
  // ⭐ FUNCTION for Unit Testing
  // ===============================
  void calculateForTest() {
    try {
      final math = ShuntingYardParser();
      String parsed = _convertExpression(expression);

      Expression exp = math.parse(parsed);
      double eval = exp.evaluate(EvaluationType.REAL, ContextModel());

      result = _clean(eval);
    } catch (e) {
      result = "Error";
    }
  }
}
