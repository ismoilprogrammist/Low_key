import 'package:flutter/material.dart';

class MoodCardData {
  final String imagePath;
  final String title;
  final String titleKey;

  const MoodCardData({
    required this.imagePath,
    required this.title,
    required this.titleKey,
  });
}

const List<MoodCardData> moodCards = [
  MoodCardData(
    imagePath: 'assets/icons/image-1.png',
    title: 'Тихая пещера',
    titleKey: 'mood_quiet_cave',
  ),
  MoodCardData(
    imagePath: 'assets/icons/image-2.png',
    title: 'Теплый свитер',
    titleKey: 'mood_warm_sweater',
  ),
  MoodCardData(
    imagePath: 'assets/icons/image-3.png',
    title: 'Чашка чая и облако',
    titleKey: 'mood_tea_and_cloud',
  ),
  MoodCardData(
    imagePath: 'assets/icons/image-4.png',
    title: 'Секретный сад',
    titleKey: 'mood_secret_garden',
  ),
];
Widget getMoodIcon(String mood) {
  if (mood == "Совсем нет") {
    return const Icon(
      Icons.sentiment_very_dissatisfied,
      color: Colors.red,
      size: 28,
    );
  } else if (mood == "Немного") {
    return const Icon(Icons.sentiment_neutral, color: Colors.orange, size: 28);
  } else {
    return const Icon(
      Icons.sentiment_very_satisfied,
      color: Colors.green,
      size: 28,
    );
  }
}

String getMoodText(int value) {
  switch (value) {
    case 0:
      return "Совсем нет";
    case 1:
      return "Немного";
    case 2:
      return "Очень сильно";
    default:
      return "Не выбрано";
  }
}

IconData getIconForOption(int value) {
  switch (value) {
    case 0:
      return Icons.sentiment_very_dissatisfied;
    case 1:
      return Icons.sentiment_neutral;
    case 2:
      return Icons.sentiment_very_satisfied;
    default:
      return Icons.help_outline;
  }
}
