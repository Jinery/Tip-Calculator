/// Tip Calculator - Flutter application for calculating tips
///
/// Copyright (c) 2025 Jinery
/// Licensed under MIT License
///
/// {@category Application}

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:tip_calculator/l10n/app_localizations.dart';
import 'package:tip_calculator/screens/home_screen.dart';
import 'package:tip_calculator/themes/theme_provider.dart';

void main() {
  runApp(
      ChangeNotifierProvider(
        create: (_) => ThemeProvider(),
        child: const MyApp()
      ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      title: "Tip Calculator",
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en', ''),
        Locale('ru', ''),
      ],
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: themeProvider.themeMode,
      home: HomeScreen(),
    );
  }
}
