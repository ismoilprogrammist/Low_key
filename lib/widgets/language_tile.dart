import 'package:flutter/material.dart';
import 'package:lowkey/models/language_option.dart';

class LanguageTile extends StatelessWidget {
  final LanguageOption lang;
  final bool isSelected;
  final VoidCallback onTap;
  const LanguageTile({
    super.key,
    required this.onTap,
    required this.isSelected,
    required this.lang,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.green.shade600.withOpacity(0.08)
              : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? Colors.green.shade400 : Colors.grey.shade200,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Text(lang.flag, style: const TextStyle(fontSize: 28)),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lang.name,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    lang.subName,
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                  ),
                ],
              ),
            ),
             RadioGroup<String>(
              groupValue: isSelected ? lang.code : '',
              onChanged: (_) => onTap(),
              child: Radio<String>(value: lang.code),
            ),
          ],
        ),
      ),
    );
  }
}
