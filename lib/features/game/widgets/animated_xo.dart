import 'package:flutter/material.dart';

class AnimatedXO extends StatefulWidget {
  final String value;
  final Color color;

  const AnimatedXO({
    super.key,
    required this.value,
    required this.color,
  });

  @override
  State<AnimatedXO> createState() =>
      _AnimatedXOState();
}

class _AnimatedXOState
    extends State<AnimatedXO>
    with SingleTickerProviderStateMixin {
  late AnimationController
  _controller;

  late Animation<double> _scale;

  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();

    _controller =
        AnimationController(
          vsync: this,
          duration:
          const Duration(
            milliseconds: 350,
          ),
        );

    _scale = Tween<double>(
      begin: 0.3,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve:
        Curves.easeOutBack,
      ),
    );

    _fade = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOut,
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(
      BuildContext context,
      ) {
    return FadeTransition(
      opacity: _fade,
      child: ScaleTransition(
        scale: _scale,
        child: Text(
          widget.value,
          style: TextStyle(
            fontSize: 62,
            fontWeight:
            FontWeight.w900,
            color: widget.color,
            shadows: [
              Shadow(
                color: widget.color
                    .withOpacity(
                  .45,
                ),
                blurRadius: 25,
              ),
            ],
          ),
        ),
      ),
    );
  }
}