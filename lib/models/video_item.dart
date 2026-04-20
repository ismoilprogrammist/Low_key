import 'package:flutter/animation.dart';

class VideoItem {
  final String title;
  final String titleKey;
  final String views;
  final String viewsKey;
  final String category;
  final String categoryKey;
  final String emoji;
  final String? imageAsset;
  final Color bgColor;

  VideoItem({
    required this.title,
    required this.titleKey,
    required this.views,
    required this.viewsKey,
    required this.category,
    required this.categoryKey,
    required this.emoji,
    required this.bgColor,
    this.imageAsset,
  });
}

final List<VideoItem> videos = [
  VideoItem(
    title: 'Медитация для глубокого сна',
    titleKey: 'video_meditation_sleep',
    views: '234K просмотров',
    viewsKey: 'views_234k',
    category: 'Рекомендованное',
    categoryKey: 'category_recommended',
    emoji: '🧘',
    bgColor: const Color(0xFFF3E5F5),
    imageAsset: 'assets/profile/image-1.png',
  ),
  VideoItem(
    title: 'Утренняя йога для энергии',
    titleKey: 'video_yoga_energy',
    views: '128K просмотров',
    viewsKey: 'views_128k',
    category: 'Уютное',
    categoryKey: 'category_cozy',
    emoji: '☀️',
    bgColor: const Color(0xFFFFF3E0),
    imageAsset: 'assets/profile/image-2.png',
  ),
  VideoItem(
    title: 'Звуки природы: лесной ручей',
    titleKey: 'video_nature_sounds',
    views: '89K просмотров',
    viewsKey: 'views_89k',
    category: 'Рекомендованное',
    categoryKey: 'category_recommended',
    emoji: '🌲',
    bgColor: const Color(0xFFE8F5E9),
    imageAsset: 'assets/profile/image-3.png',
  ),
  VideoItem(
    title: 'Расслабляющая музыка для чтения',
    titleKey: 'video_relaxing_music',
    views: '56K просмотров',
    viewsKey: 'views_56k',
    category: 'Уютное',
    categoryKey: 'category_cozy',
    emoji: '📖',
    bgColor: const Color(0xFFE3F2FD),
  ),
  VideoItem(
    title: 'Дыхательные практики 5 минут',
    titleKey: 'video_breathing_practice',
    views: '312K просмотров',
    viewsKey: 'views_312k',
    category: 'Рекомендованное',
    categoryKey: 'category_recommended',
    emoji: '🌬️',
    bgColor: const Color(0xFFFFF9C4),
  ),
  VideoItem(
    title: 'Аффирмации на каждый день',
    titleKey: 'video_affirmations',
    views: '178K просмотров',
    viewsKey: 'views_178k',
    category: 'Уютное',
    categoryKey: 'category_cozy',
    emoji: '✨',
    bgColor: const Color(0xFFFCE4EC),
  ),
];
