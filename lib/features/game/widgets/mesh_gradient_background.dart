import 'package:flutter/material.dart';

class MeshGradientBackground
    extends StatelessWidget {
  const MeshGradientBackground({
    super.key,
  });

  @override
  Widget build(
      BuildContext context) {
    return Container(
      decoration:
      const BoxDecoration(
        gradient: LinearGradient(
          begin:
          Alignment.topLeft,
          end:
          Alignment.bottomRight,
          colors: [
            Color(
              0xFF0D0D0F,
            ),
            Color(
              0xFF111114,
            ),
            Color(
              0xFF050505,
            ),
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -120,
            right: -80,
            child: Container(
              width: 280,
              height: 280,
              decoration:
              BoxDecoration(
                shape:
                BoxShape.circle,
                color:
                const Color(
                  0xFF0A84FF,
                ).withOpacity(
                  .12,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -100,
            left: -60,
            child: Container(
              width: 250,
              height: 250,
              decoration:
              BoxDecoration(
                shape:
                BoxShape.circle,
                color:
                const Color(
                  0xFFBF5AF2,
                ).withOpacity(
                  .10,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}