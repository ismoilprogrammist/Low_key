import 'package:flutter/material.dart';
import 'package:lowkey/models/nav_item.dart';
import 'package:lowkey/widgets/build_icon_label.dart';

class BuildNavItem extends StatelessWidget {
  final bool isActive;
  final int index;
  final Function(int) onTap;
  final double itemWidth;
  final Duration duration;
  final NavItem item;
  const BuildNavItem({
    super.key,
    required this.isActive,
    required this.index,
    required this.onTap,
    required this.itemWidth,
    required this.duration,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(index),
        behavior: HitTestBehavior.opaque,
        child: TweenAnimationBuilder<double>(
          tween: Tween(end: isActive ? 1.0 : 0.0),
          duration: duration,
          builder: (context, t, _) => Transform.scale(
            scale: isActive ? 1.0 : 1.0 - 0.08 * (1 - t),
            child: SizedBox(
              height: 50,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  BuildIconLabel(isActive: isActive, t: t, item: item),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
