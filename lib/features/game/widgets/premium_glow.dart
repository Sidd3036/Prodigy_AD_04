import 'package:flutter/material.dart';

class PremiumGlow
    extends StatelessWidget {
  final Widget child;

  const PremiumGlow({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: const Color(
              0xFF0A84FF,
            ).withOpacity(
              .15,
            ),
            blurRadius: 60,
            spreadRadius: 10,
          ),
        ],
      ),
      child: child,
    );
  }
}