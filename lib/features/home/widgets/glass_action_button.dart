import 'dart:ui';

import 'package:flutter/material.dart';

class GlassActionButton
    extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const GlassActionButton({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 72,
      width: double.infinity,
      child: ClipRRect(
        borderRadius:
        BorderRadius.circular(
          28,
        ),
        child: BackdropFilter(
          filter:
          ImageFilter.blur(
            sigmaX: 20,
            sigmaY: 20,
          ),
          child: Material(
            color: Colors.white
                .withOpacity(.05),
            child: InkWell(
              onTap: onTap,
              child: Container(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 22,
                ),
                decoration:
                BoxDecoration(
                  borderRadius:
                  BorderRadius.circular(
                    28,
                  ),
                  border:
                  Border.all(
                    color:
                    Colors.white10,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      icon,
                      color:
                      Colors.white,
                    ),

                    const SizedBox(
                      width: 14,
                    ),

                    Expanded(
                      child: Text(
                        title,
                        style:
                        const TextStyle(
                          color:
                          Colors.white,
                          fontSize:
                          18,
                          fontWeight:
                          FontWeight
                              .w600,
                        ),
                      ),
                    ),

                    const Icon(
                      Icons
                          .arrow_forward_ios,
                      color:
                      Colors.white38,
                      size: 18,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}