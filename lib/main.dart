import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lowkey/pages/home_page.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:lowkey/tg_material_localizations.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('ru'), Locale('tg')],
      path: 'assets/translations',
      fallbackLocale: Locale('ru'),
      startLocale: Locale('ru'),
      useOnlyLangCode: true,
      useFallbackTranslations: true,
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lowkey',
      debugShowCheckedModeBanner: false,
      //localizationsDelegates: context.localizationDelegates,
      localizationsDelegates: [
        TgMaterialLocalizations.delegate,
        ...context.localizationDelegates,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        //textTheme: GoogleFonts.hostGroteskTextTheme(),
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),

      home: HomePage(),
    );
  }
}
