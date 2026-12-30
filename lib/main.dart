import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'screens/home_shell.dart';
import 'services/language_service.dart';
import 'services/theme_service.dart';
import 'theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Future.wait([
    ThemeService.load(),
    LanguageService.load(fromUrl: Uri.base.queryParameters['lang']),
  ]);
  runApp(const PeaceAIApp());
}

class PeaceAIApp extends StatelessWidget {
  const PeaceAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([ThemeService.mode, LanguageService.locale]),
      builder: (context, _) => MaterialApp(
        title: 'Peace AI',
        debugShowCheckedModeBanner: false,
        theme: buildTheme(Brightness.light),
        darkTheme: buildTheme(Brightness.dark),
        themeMode: ThemeService.mode.value,
        locale: LanguageService.locale.value,
        supportedLocales: LanguageService.supported,
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        home: HomeShell(initialQuery: Uri.base.queryParameters['q']),
      ),
    );
  }
}
