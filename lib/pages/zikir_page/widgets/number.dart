import 'package:flutter/material.dart';

class Number extends StatelessWidget {
  final int number;
  const Number({super.key, required this.number});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90, // 120 → 90
      padding: const EdgeInsets.all(14), // 20 → 14
      margin: EdgeInsets.symmetric(horizontal: 80), // 60 → 8
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color(0xFFD84B73).withAlpha(180),

        borderRadius: BorderRadius.circular(25),
        border: Border.all(width: 2, color: Colors.white54),
        boxShadow: const [
          BoxShadow(
            spreadRadius: 1,
            blurRadius: 20,
            color: Color(0xFFA63251),
            blurStyle: BlurStyle.outer,
          ),
        ],
      ),
      child: Text(
        '$number',
        style: const TextStyle(
          fontSize: 40,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}
