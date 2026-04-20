import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:lowkey/models/nav_item.dart';

class BuildIconLabel extends StatelessWidget {
  final bool isActive;
  final double t;
  final NavItem item;

  const BuildIconLabel({
    super.key,
    required this.isActive,
    required this.t,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    final IconData currentIcon = isActive ? item.activeIcon : item.icon;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          currentIcon,
          color: isActive ? Colors.green.shade400 : Colors.grey,
        ),
        const SizedBox(height: 4),
        Text(
          item.labelKey.tr(),
          style: TextStyle(
            fontSize: 12,
            color: isActive ? Colors.green.shade400 : Colors.grey.shade400,
          ),
        ),
      ],
    );
  }
}
