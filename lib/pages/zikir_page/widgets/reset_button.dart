import 'package:flutter/material.dart';

class ResetButton extends StatelessWidget {
  final VoidCallback onTap;

  const ResetButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    const double r = 130;

    return Container(
      width: r,
      height: r,
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 17, 1, 87).withAlpha(200),
        borderRadius: BorderRadius.only(topRight: Radius.circular(r)),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(topRight: Radius.circular(r)),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: const Align(
              alignment: Alignment(-0.3, 0.3),
              child: Icon(Icons.refresh, size: 30, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
