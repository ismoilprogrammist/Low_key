import 'package:flutter/material.dart';
import 'package:lowkey/models/nav_item.dart';
import 'package:lowkey/widgets/animated_background.dart';
import 'package:lowkey/widgets/build_nav_item.dart';

class FloationNavbar extends StatefulWidget {
  final List<NavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  const FloationNavbar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  State<FloationNavbar> createState() => _FloationNavbarState();
}

class _FloationNavbarState extends State<FloationNavbar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _slideAnim;
  late int _prevIndex;

  static const _activeColor = Color(0xFF4CAF50);
  static const _duration = Duration(milliseconds: 250);

  @override
  void initState() {
    super.initState();
    _prevIndex = widget.currentIndex;
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _slideAnim = CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
  }

  @override
  void didUpdateWidget(FloationNavbar old) {
    super.didUpdateWidget(old);
    if (old.currentIndex != widget.currentIndex) {
      _prevIndex = old.currentIndex;
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: BackdropFilter(
        filter: ColorFilter.mode(
          Colors.white.withOpacity(0),
          BlendMode.srcOver,
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: Colors.black.withOpacity(0.08)),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 32,
                offset: Offset(0, 8),
              ),
              BoxShadow(
                color: Color(0x0F000000),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final itemWidth = constraints.maxWidth / widget.items.length;
              return Stack(
                children: [
                  AnimatedBackground(
                    slideAnim: _slideAnim,
                    controller: _controller,
                    prevIndex: _prevIndex,
                    currentIndex: widget.currentIndex,
                    itemWidth: itemWidth,
                    color: _activeColor,
                  ),
                  Row(
                    children: List.generate(widget.items.length, (i) {
                      return BuildNavItem(
                        isActive: i == widget.currentIndex,
                        index: i,
                        onTap: widget.onTap,
                        itemWidth: itemWidth,
                        duration: _duration,
                        item: widget.items[i],
                      );
                    }),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
