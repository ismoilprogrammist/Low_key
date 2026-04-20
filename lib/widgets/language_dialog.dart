// language_dialog.dart
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:lowkey/models/language_option.dart';
import 'package:lowkey/widgets/language_tile.dart';

class LanguageDialog extends StatefulWidget {
  final String selectedCode;
  final ValueChanged<String> onSelected;

  const LanguageDialog({
    super.key,
    required this.selectedCode,
    required this.onSelected,
  });

  @override
  State<LanguageDialog> createState() => _LanguageDialogState();
}

class _LanguageDialogState extends State<LanguageDialog> {
  static const languages = [
    LanguageOption(
      code: 'ru',
      flag: '🇷🇺',
      name: 'Русский',
      subName: 'Russian',
    ),
    LanguageOption(code: 'tg', flag: '🇹🇯', name: 'Тоҷикӣ', subName: 'Tajik'),
    LanguageOption(
      code: 'en',
      flag: '🇬🇧',
      name: 'English',
      subName: 'Английский',
    ),
  ];

  late String _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.selectedCode;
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
              'language_dialog_title'.tr(),
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(
              'select_language_text'.tr(),
              style: TextStyle(fontSize: 13, color: Colors.grey.shade500),
            ),
            const SizedBox(height: 20),
            ...languages.map(
              (lang) => LanguageTile(
                lang: lang,
                isSelected: _selected == lang.code,
                onTap: () => setState(() => _selected = lang.code),
              ),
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
                  'confirm_button_dialog'.tr(),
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
