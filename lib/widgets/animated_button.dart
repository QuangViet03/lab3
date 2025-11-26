import 'package:flutter/material.dart';

class AnimatedButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  const AnimatedButton({super.key, required this.label, required this.onTap});

  @override
  State<AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton>
    with SingleTickerProviderStateMixin {
  double scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (_) => setState(() => scale = 0.9),
      onPointerUp: (_) => setState(() {
        scale = 1.0;
        widget.onTap();
      }),
      child: AnimatedScale(
        duration: const Duration(milliseconds: 70),
        scale: scale,
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.blueGrey,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(widget.label, style: const TextStyle(fontSize: 22)),
        ),
      ),
    );
  }
}
