import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class NavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final String labelKey;
  final String? badge;

  const NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.labelKey,
    this.badge,
  });
}

final List<NavItem> navItems = const [
  NavItem(
    icon: LucideIcons.home,
    activeIcon: LucideIcons.home,
    label: 'Главная',
    labelKey: 'nav_home',
  ),
  NavItem(
    icon: LucideIcons.video,
    activeIcon: LucideIcons.clapperboard,
    label: 'Видео',
    labelKey: 'nav_videos',
  ),
  NavItem(
    icon: LucideIcons.swords,
    activeIcon: LucideIcons.trophy,
    label: 'Челлендж',
    labelKey: 'nav_challenge',
  ),
  NavItem(
    icon: LucideIcons.heart,
    activeIcon: LucideIcons.heartPulse,
    label: 'Здоровье',
    labelKey: 'nav_health',
  ),
  NavItem(
    icon: LucideIcons.user,
    activeIcon: LucideIcons.userCircle,
    label: 'Профиль',
    labelKey: 'nav_profile',
  ),
];
