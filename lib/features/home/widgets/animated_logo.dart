import 'package:flutter/material.dart';

class AnimatedLogo
    extends StatelessWidget {
  const AnimatedLogo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      height: 220,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient:
        const LinearGradient(
          colors: [
            Color(0xFF0A84FF),
            Color(0xFFBF5AF2),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(
              0xFF0A84FF,
            ).withOpacity(.35),
            blurRadius: 80,
            spreadRadius: 10,
          ),
        ],
      ),
      child: const Center(
        child: Text(
          "XO",
          style: TextStyle(
            color: Colors.white,
            fontSize: 80,
            fontWeight:
            FontWeight.w900,
          ),
        ),
      ),
    );
  }
}