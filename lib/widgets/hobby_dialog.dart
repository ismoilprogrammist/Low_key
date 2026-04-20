import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:lowkey/models/hobby_option.dart.dart';
import 'package:lowkey/widgets/hobby_tile.dart';

class HobbyDialog extends StatefulWidget {
  final List<String> selectedCodes;
  final ValueChanged<List<String>> onSelected;

  const HobbyDialog({
    super.key,
    required this.selectedCodes,
    required this.onSelected,
  });

  @override
  State<HobbyDialog> createState() => _HobbyDialogState();
}

class _HobbyDialogState extends State<HobbyDialog> {
  static const hobbies = [
    HobbyOption(code: 'music', icon: '🎵', name: 'Музыка'),
    HobbyOption(code: 'sport', icon: '⚽', name: 'Спорт'),
    HobbyOption(code: 'games', icon: '🎮', name: 'Игры'),
    HobbyOption(code: 'cooking', icon: '🍳', name: 'Кулинария'),
    HobbyOption(code: 'travel', icon: '✈️', name: 'Путешествия'),
    HobbyOption(code: 'reading', icon: '📚', name: 'Чтение'),
    HobbyOption(code: 'art', icon: '🎨', name: 'Искусство'),
    HobbyOption(code: 'photo', icon: '📷', name: 'Фото'),
    HobbyOption(code: 'fitness', icon: '💪', name: 'Фитнес'),
    HobbyOption(code: 'cinema', icon: '🎬', name: 'Кино'),
    HobbyOption(code: 'tech', icon: '💻', name: 'Технологии'),
    HobbyOption(code: 'nature', icon: '🌿', name: 'Природа'),
  ];

  late List<String> _selected;

  @override
  void initState() {
    super.initState();
    _selected = List.from(widget.selectedCodes);
  }

  void _toggle(String code) {
    setState(() {
      if (_selected.contains(code)) {
        _selected.remove(code);
      } else {
        _selected.add(code);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'hobbies_title'.tr(),
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(
              'select_your_interests'.tr(),
              style: TextStyle(fontSize: 13, color: Colors.grey.shade500),
            ),
            const SizedBox(height: 20),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 1.1,
              physics: const NeverScrollableScrollPhysics(),
              children: hobbies
                  .map(
                    (hobby) => HobbyTile(
                      hobby: hobby,
                      isSelected: _selected.contains(hobby.code),
                      onTap: () => _toggle(hobby.code),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 0,
                  shadowColor: Colors.transparent,
                  overlayColor: Colors.green.shade500,
                ),
                onPressed: () {
                  widget.onSelected(_selected);
                  Navigator.of(context).pop();
                },
                child: Text(
                  'hobbies_confirm'.tr(),
                  style: TextStyle(fontSize: 15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
