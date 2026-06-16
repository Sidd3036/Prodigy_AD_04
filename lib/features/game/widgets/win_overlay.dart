import 'package:flutter/material.dart';

class WinOverlay
    extends StatelessWidget {
  final String message;

  const WinOverlay({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color:
      Colors.black.withOpacity(
        .65,
      ),
      child: Center(
        child: Container(
          margin:
          const EdgeInsets.all(
            30,
          ),
          padding:
          const EdgeInsets.all(
            30,
          ),
          decoration:
          BoxDecoration(
            color: Colors.white
                .withOpacity(
              .08,
            ),
            borderRadius:
            BorderRadius.circular(
              30,
            ),
            border: Border.all(
              color:
              Colors.white10,
            ),
          ),
          child: Column(
            mainAxisSize:
            MainAxisSize.min,
            children: [
              const Text(
                "🏆",
                style: TextStyle(
                  fontSize: 60,
                ),
              ),
              const SizedBox(
                height: 16,
              ),
              Text(
                message,
                style:
                const TextStyle(
                  color:
                  Colors.white,
                  fontSize: 24,
                  fontWeight:
                  FontWeight
                      .bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}