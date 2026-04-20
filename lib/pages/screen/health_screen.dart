import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:lowkey/models/mood_card_data.dart';

class HealthScreen extends StatefulWidget {
  const HealthScreen({super.key});

  @override
  State<HealthScreen> createState() => _HealthScreenState();
}

class _HealthScreenState extends State<HealthScreen> {
  // Массив данных карточек

  // Значения для каждой карточки (индекс соответствует индексу в _moodCards)
  late final List<int> _moodValues;

  bool isScrolled = false;

  @override
  void initState() {
    super.initState();
    // Инициализируем значениями по умолчанию (1 = "Немного")
    _moodValues = List.filled(moodCards.length, 1);
  }

  void _updateMoodValue(int index, int newValue) {
    setState(() {
      _moodValues[index] = newValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          title: Text('health'.tr()),
          backgroundColor: isScrolled ? Colors.white : Colors.white,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          shape: isScrolled
              ? Border(
                  bottom: BorderSide(color: Colors.grey.shade300, width: 1),
                )
              : null,
        ),
        backgroundColor: Colors.white,
        body: SafeArea(
          child: NotificationListener<ScrollNotification>(
            onNotification: (scroll) {
              if (scroll.metrics.pixels > 0 && !isScrolled) {
                setState(() => isScrolled = true);
              } else if (scroll.metrics.pixels == 0 && isScrolled) {
                setState(() => isScrolled = false);
              }
              return true;
            },
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              child: Column(
                children: [
                  // Приветственный блок (оставляем без изменений)
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      color: Colors.green.shade50,
                    ),
                    child: Column(
                      children: [
                         Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              Text(
                                'welcome'.tr(),
                                style: TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'health_overview'.tr(),
                                style: TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              Text('most_beautiful_moment'.tr()),
                              const SizedBox(height: 10),
                              TextField(
                                decoration: InputDecoration(
                                  hintText: 'my_answer'.tr(),
                                  hintStyle: TextStyle(
                                    color: Colors.grey.shade400,
                                  ),
                                  labelText: 'your_answer'.tr(),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text('what_did_i_express_creatively'.tr()),
                              const SizedBox(height: 10),
                              TextField(
                                decoration: InputDecoration(
                                  hintText: 'my_answer'.tr(),
                                  hintStyle: TextStyle(
                                    color: Colors.grey.shade400,
                                  ),
                                  labelText: 'your_answer'.tr(),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  Text(
                    'daily_mood_check'.tr(),
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'mood_tracker_introverts'.tr(),
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  const SizedBox(height: 20),

                  // Список карточек с плавающим дизайном
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: moodCards.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: _buildMoodCard(
                          data: moodCards[index],
                          value: _moodValues[index],
                          onChanged: (newValue) =>
                              _updateMoodValue(index, newValue),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 30),

                  // Кнопка сохранить
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        _showSummaryDialog();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 2,
                        shadowColor: Colors.green.withOpacity(0.3),
                      ),
                      child: Text(
                        'save_for_today'.tr(),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      );
  }

  Widget _buildMoodCard({
    required MoodCardData data,
    required int value,
    required Function(int) onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    data.imagePath,
                    width: 52,
                    height: 52,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  data.titleKey.tr(),
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildOptionCard(
                  label: 'not_at_all'.tr(),
                  value: 0,
                  currentValue: value,
                  onChanged: onChanged,
                  color: Colors.red,
                ),
                _buildOptionCard(
                  label: 'a_little'.tr(),
                  value: 1,
                  currentValue: value,
                  onChanged: onChanged,
                  color: Colors.orange,
                ),
                _buildOptionCard(
                  label: 'very_much'.tr(),
                  value: 2,
                  currentValue: value,
                  onChanged: onChanged,
                  color: Colors.green,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionCard({
    required String label,
    required int value,
    required int currentValue,
    required Function(int) onChanged,
    required Color color,
  }) {
    final isSelected = currentValue == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => onChanged(value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 6),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? color.withOpacity(0.15) : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isSelected ? color : Colors.transparent,
              width: 1.5,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: color.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Column(
            children: [
              Icon(
                getIconForOption(value),
                size: 28,
                color: isSelected ? color : Colors.grey.shade500,
              ),
              const SizedBox(height: 8),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  color: isSelected ? color : Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSummaryDialog() {
    // Собираем результаты из массива значений
    final Map<String, String> results = {};
    for (int i = 0; i < moodCards.length; i++) {
      results[moodCards[i].title] = getMoodText(_moodValues[i]);
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        title: Text('your_mood_today'.tr(), textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: results.entries.map((entry) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  getMoodIcon(entry.value),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      "${entry.key}: ${entry.value}",
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              foregroundColor: Colors.green,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              minimumSize: Size(140, 40),
            ),
            child: Text('close'.tr()),
          ),
        ],
      ),
    );
  }
}
