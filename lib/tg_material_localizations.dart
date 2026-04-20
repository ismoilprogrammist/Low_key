import 'package:flutter/material.dart';

class TgMaterialLocalizations extends DefaultMaterialLocalizations {
  const TgMaterialLocalizations();
  static const LocalizationsDelegate<MaterialLocalizations> delegate =
      _TgDelegate();
}

class _TgDelegate extends LocalizationsDelegate<MaterialLocalizations> {
  const _TgDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'tg';

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      const TgMaterialLocalizations();

  @override
  bool shouldReload(_TgDelegate old) => false;
}
