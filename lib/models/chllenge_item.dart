import 'package:flutter/animation.dart';

class ChallengeItem {
  final String title;
  final String titleKey;
  final String description;
  final String descriptionKey;
  final String category;
  final String categoryKey;
  final String emoji;
  final Color bgColor;
  final Color textColor;
  final String? exampleResponse;
  final String? exampleResponseKey;

  ChallengeItem({
    required this.title,
    required this.titleKey,
    required this.description,
    required this.descriptionKey,
    required this.category,
    required this.categoryKey,
    required this.emoji,
    required this.bgColor,
    required this.textColor,
    this.exampleResponse,
    this.exampleResponseKey,
  });
}

final List<ChallengeItem> dailyChallenges = [
  ChallengeItem(
    title: "Созерцание",
    titleKey: "daily_challenge_contemplation",
    description:
        "Найди 1 тихий момент сегодня и просто понаблюдай за ним (без телефона).",
    descriptionKey: "daily_desc_contemplation",
    category: "Созерцание",
    categoryKey: "contemplation",
    emoji: "🌿",
    bgColor: Color(0xFFE8F5E9),
    textColor: Color(0xFF2E7D32),
    exampleResponse:
        "Я сидел у окна и смотрел на небо. Было спокойно, и я почувствовал лёгкость.",
    exampleResponseKey: "daily_example_contemplation",
  ),
  ChallengeItem(
    title: "Комфорт",
    titleKey: "daily_challenge_comfort",
    description: "Сделай что-то маленькое для своего уюта (чай, плед, музыка).",
    descriptionKey: "daily_desc_comfort",
    category: "Комфорт",
    categoryKey: "comfort",
    emoji: "🕯️",
    bgColor: Color(0xFFFFF3E0),
    textColor: Color(0xFFE65100),
    exampleResponse:
        "Я сделала тёплый чай и включила спокойную музыку. Мне стало уютнее.",
    exampleResponseKey: "daily_example_comfort",
  ),
  ChallengeItem(
    title: "Выражение",
    titleKey: "daily_challenge_expression",
    description:
        "Запиши одну мысль, которая пришла тебе сегодня в голову, не оценивая её.",
    descriptionKey: "daily_desc_expression",
    category: "Выражение",
    categoryKey: "expression",
    emoji: "✍️",
    bgColor: Color(0xFFF3E5F5),
    textColor: Color(0xFF6A1B9A),
    exampleResponse: null,
    exampleResponseKey: null,
  ),
];
