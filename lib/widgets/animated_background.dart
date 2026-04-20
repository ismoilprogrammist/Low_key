import 'package:flutter/material.dart';

class AnimatedBackground extends StatelessWidget {
  final AnimationController controller;
  final Animation<double> slideAnim;
  final int prevIndex;
  final int currentIndex;
  final double itemWidth;
  final Color color;
  const AnimatedBackground({
    super.key,
    required this.slideAnim,
    required this.controller,
    required this.prevIndex,
    required this.currentIndex,
    required this.itemWidth,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: slideAnim,
      builder: (context, _) {
        final from = prevIndex * itemWidth + 4;
        final to = currentIndex * itemWidth + 4;
        final left = from + (to - from) * slideAnim.value;

        return Positioned(
          left: left,
          top: 0,
          bottom: 0,
          width: itemWidth - 5,
          child: Container(
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(22),
            ),
          ),
        );
      },
    );
  }
}
