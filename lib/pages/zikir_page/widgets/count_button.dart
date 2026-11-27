import 'package:flutter/material.dart';

class CountButton extends StatelessWidget {
  final VoidCallback onTap;
  const CountButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    const double r = 190;
    return Container(
      width: r,
      height: r,
      decoration: BoxDecoration(
        color: Color(0xFF53A61B).withAlpha(200),
        borderRadius: BorderRadius.only(topLeft: Radius.circular(r)),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(topLeft: Radius.circular(r)),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Align(
              alignment: const Alignment(0.3, 0.3),
              child: Icon(Icons.add, size: 60, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
