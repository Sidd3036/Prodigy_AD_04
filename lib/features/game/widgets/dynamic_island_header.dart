import 'package:flutter/material.dart';

class DynamicIslandHeader
    extends StatelessWidget {
  final String title;

  const DynamicIslandHeader({
    super.key,
    required this.title,
  });

  @override
  Widget build(
      BuildContext context) {
    return Center(
      child: Container(
        padding:
        const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 12,
        ),
        decoration:
        BoxDecoration(
          color:
          Colors.white.withOpacity(
            .06,
          ),
          borderRadius:
          BorderRadius.circular(
            100,
          ),
          border: Border.all(
            color:
            Colors.white10,
          ),
        ),
        child: Text(
          title,
          style:
          const TextStyle(
            color:
            Colors.white,
            fontWeight:
            FontWeight.w600,
          ),
        ),
      ),
    );
  }
}