import 'package:flutter/animation.dart';

class WeeklyChallenge {
  final String title;
  final String titleKey;
  final String description;
  final String descriptionKey;
  final String category;
  final String categoryKey;
  final String emoji;
  final Color bgColor;
  final Color textColor;
  final List<String> questions;
  final List<String> questionKeys;

  WeeklyChallenge({
    required this.title,
    required this.titleKey,
    required this.description,
    required this.descriptionKey,
    required this.category,
    required this.categoryKey,
    required this.emoji,
    required this.bgColor,
    required this.textColor,
    required this.questions,
    required this.questionKeys,
  });
}

// Данные из твоей картинки

final List<WeeklyChallenge> weeklyChallenges = [
  WeeklyChallenge(
    title: "Еженедельный обзор",
    titleKey: "weekly_review",
    description: "Подведи итоги в моменты тишины.",
    descriptionKey: "weekly_desc_contemplation",
    category: "Созерцание",
    categoryKey: "contemplation",
    emoji: "📝",
    bgColor: Color(0xFFE0F7FA),
    textColor: Color(0xFF006064),
    questions: [
      "Какое самое тихое или красивое мгновение я заметил(а) на этой неделе?",
      "Что помогло мне замедлиться и почувствовать спокойствие?",
      "Как я использовал(а) время в одиночестве с пользой?",
    ],
    questionKeys: [
      "weekly_q1_contemplation",
      "weekly_q2_contemplation",
      "weekly_q3_contemplation",
    ],
  ),
  WeeklyChallenge(
    title: "Еженедельный обзор",
    titleKey: "weekly_review",
    description: "Что на этой неделе дало мне чувство уюта?",
    descriptionKey: "weekly_desc_comfort",
    category: "Комфорт",
    categoryKey: "comfort",
    emoji: "🛋️",
    bgColor: Color(0xFFFCE4EC),
    textColor: Color(0xFF880E4F),
    questions: [
      "Что на этой неделе дало мне чувство уюта?",
      "Когда я лучше всего заботился(ась) о себе?",
      "Что я могу сделать, чтобы следующая неделя была ещё комфортнее?",
    ],
    questionKeys: [
      "weekly_q1_comfort",
      "weekly_q2_comfort",
      "weekly_q3_comfort",
    ],
  ),
];
