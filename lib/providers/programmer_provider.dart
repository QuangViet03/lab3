import 'package:flutter/material.dart';

enum NumberBase { dec, hex, oct, bin }

class ProgrammerProvider extends ChangeNotifier {
  NumberBase base = NumberBase.dec;

  String input = ""; // HIỂN THỊ TOÀN BỘ (10 AND 12)
  String current = ""; // giá trị đang gõ (operand 2)
  String result = "0";

  String? _firstOperand;
  String? _operator;

  // đổi hệ
  void setBase(NumberBase newBase) {
    if (base == newBase) return;
    final val = _parse(current.isEmpty ? _firstOperand ?? "0" : current);

    base = newBase;

    current = _format(val);
    input = current; // cập nhật hiển thị
    result = current;

    notifyListeners();
  }

  // thêm ký tự
  void add(String char) {
    final allowed = switch (base) {
      NumberBase.dec => RegExp(r'[0-9]'),
      NumberBase.hex => RegExp(r'[0-9A-Fa-f]'),
      NumberBase.oct => RegExp(r'[0-7]'),
      NumberBase.bin => RegExp(r'[0-1]'),
    };

    if (!allowed.hasMatch(char)) return;

    current += char.toUpperCase();

    // nếu chưa có operator
    if (_operator == null) {
      input = current;
    } else {
      input = "${_firstOperand!} $_operator $current";
    }

    result = current;
    notifyListeners();
  }

  void clear() {
    input = "";
    current = "";
    result = "0";
    _firstOperand = null;
    _operator = null;
    notifyListeners();
  }

  void delete() {
    if (current.isNotEmpty) {
      current = current.substring(0, current.length - 1);
    }

    if (_operator == null) {
      input = current;
    } else {
      input = "${_firstOperand!} $_operator $current";
    }

    result = current.isEmpty ? "0" : current;
    notifyListeners();
  }

  // chọn operator
  void selectOperator(String op) {
    if (current.isEmpty) return;

    _firstOperand = current;
    _operator = op;
    current = "";

    input = "$_firstOperand $_operator"; // << HIỂN THỊ 10 AND
    notifyListeners();
  }

  // NOT
  void notOperation() {
    if (current.isEmpty) return;

    int val = _parse(current);
    val = ~val;

    current = _format(val);
    input = current;
    result = current;
    notifyListeners();
  }

  // bấm "="
  void calculate() {
    if (_firstOperand == null || _operator == null || current.isEmpty) return;

    int a = _parse(_firstOperand!);
    int b = _parse(current);

    int res = switch (_operator) {
      "AND" => a & b,
      "OR" => a | b,
      "XOR" => a ^ b,
      "<<" => a << b,
      ">>" => a >> b,
      _ => 0,
    };

    input = "$_firstOperand $_operator $current"; // giữ nguyên biểu thức
    current = _format(res);
    result = current;

    _firstOperand = null;
    _operator = null;

    notifyListeners();
  }

  // helpers
  int _parse(String text) {
    if (text.isEmpty) return 0;
    return switch (base) {
      NumberBase.dec => int.parse(text),
      NumberBase.hex => int.parse(text, radix: 16),
      NumberBase.oct => int.parse(text, radix: 8),
      NumberBase.bin => int.parse(text, radix: 2),
    };
  }

  String _format(int v) {
    return switch (base) {
      NumberBase.dec => v.toString(),
      NumberBase.hex => v.toRadixString(16).toUpperCase(),
      NumberBase.oct => v.toRadixString(8),
      NumberBase.bin => v.toRadixString(2),
    };
  }
}
