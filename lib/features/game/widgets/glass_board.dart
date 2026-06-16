import 'dart:ui';

import 'package:flutter/material.dart';

class GlassBoard
    extends StatelessWidget {
  final Widget child;

  const GlassBoard({
    super.key,
    required this.child,
  });

  @override
  Widget build(
      BuildContext context) {
    return ClipRRect(
      borderRadius:
      BorderRadius.circular(
        32,
      ),
      child: BackdropFilter(
        filter:
        ImageFilter.blur(
          sigmaX: 25,
          sigmaY: 25,
        ),
        child: Container(
          decoration:
          BoxDecoration(
            color: Colors.white
                .withOpacity(
              .05,
            ),
            borderRadius:
            BorderRadius.circular(
              32,
            ),
            border: Border.all(
              color:
              Colors.white10,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}