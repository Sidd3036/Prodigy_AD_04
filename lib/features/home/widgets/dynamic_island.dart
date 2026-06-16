import 'package:flutter/material.dart';

class DynamicIsland extends StatelessWidget {
  const DynamicIsland({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 22,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(.06),
          borderRadius:
          BorderRadius.circular(
            100,
          ),
          border: Border.all(
            color: Colors.white10,
          ),
        ),
        child: const Row(
          mainAxisSize:
          MainAxisSize.min,
          children: [
            Icon(
              Icons.sports_esports,
              color: Colors.white,
              size: 18,
            ),

            SizedBox(width: 8),

            Text(
              "XO Infinity",
              style: TextStyle(
                color:
                Colors.white,
                fontWeight:
                FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}