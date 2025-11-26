import 'package:flutter_test/flutter_test.dart';
import 'package:advanced_calculator/providers/calculator_provider.dart';
import 'package:advanced_calculator/providers/programmer_provider.dart';

void main() {
  // ============================
  // BASIC CALCULATOR TESTS
  // ============================
  group("Basic Calculator", () {
    test("5 + 3 = 8", () {
      final calc = CalculatorProvider();
      calc.add("5");
      calc.add("+");
      calc.add("3");
      calc.calculateForTest();
      expect(calc.result, "8");
    });

    test("(5+3)*2 = 16", () {
      final calc = CalculatorProvider();
      calc.expression = "(5+3)*2";
      calc.calculateForTest();
      expect(calc.result, "16");
    });
  });

  // ============================
  // SCIENTIFIC CALCULATOR TESTS
  // ============================
  group("Scientific Calculator", () {
    test("sin(30) = 0.5", () {
      final calc = CalculatorProvider();
      calc.isDegree = true;
      calc.expression = "sin(30)";
      calc.calculateForTest();
      expect(double.parse(calc.result).toStringAsFixed(2), "0.50");
    });

    test("cos(60) = 0.5", () {
      final calc = CalculatorProvider();
      calc.isDegree = true;
      calc.expression = "cos(60)";
      calc.calculateForTest();
      expect(double.parse(calc.result).toStringAsFixed(2), "0.50");
    });

    test("sqrt(9) = 3", () {
      final calc = CalculatorProvider();
      calc.expression = "√(9)";
      calc.calculateForTest();
      expect(calc.result, "3");
    });
  });

  // ============================
  // PARSER TESTS
  // ============================
  group("Parser Test", () {
    test("2^3 = 8", () {
      final calc = CalculatorProvider();
      calc.expression = "2^(3)";
      calc.calculateForTest();
      expect(calc.result, "8");
    });

    test("log(100) = 2", () {
      final calc = CalculatorProvider();
      calc.expression = "log(100)";
      calc.calculateForTest();
      expect(calc.result, "2");
    });

    test("ln(e) = 1", () {
      final calc = CalculatorProvider();
      calc.expression = "ln(2.718281828459045)";
      calc.calculateForTest();
      expect(double.parse(calc.result).round(), 1);
    });
  });

  // ============================
  // PROGRAMMER MODE TESTS
  // ============================
  group("Programmer Calculator", () {
    test("A OR 0 = A", () {
      final prog = ProgrammerProvider();
      prog.setBase(NumberBase.hex);

      prog.add("A");
      prog.selectOperator("OR");
      prog.add("0");
      prog.calculate();

      expect(prog.result, "A");
    });

    test("F AND A = A", () {
      final prog = ProgrammerProvider();
      prog.setBase(NumberBase.hex);

      prog.add("F");
      prog.selectOperator("AND");
      prog.add("A");
      prog.calculate();

      expect(prog.result, "A");
    });

    test("8 << 1 = 10 (HEX)", () {
      final prog = ProgrammerProvider();
      prog.setBase(NumberBase.hex);

      prog.add("8");
      prog.selectOperator("<<");
      prog.add("1");
      prog.calculate();

      expect(prog.result, "10");
    });
  });
}
