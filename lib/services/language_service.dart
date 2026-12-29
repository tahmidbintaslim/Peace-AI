import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The app language, Bangla or English, saved on the device. Bangla until
/// chosen, or what the site passes as `?lang=`.
class LanguageService {
  static const String _key = 'language';
  static const List<Locale> supported = [Locale('bn'), Locale('en')];

  static final ValueNotifier<Locale> locale = ValueNotifier(supported.first);

  static Future<void> load({String? fromUrl}) async {
    String? saved;
    try {
      saved = (await SharedPreferences.getInstance()).getString(_key);
    } catch (e) {
      // Storage unavailable: keep the default.
    }
    locale.value = supported.firstWhere(
      (l) => l.languageCode == (fromUrl ?? saved),
      orElse: () => supported.first,
    );
  }

  static Future<void> setLocale(Locale value) async {
    locale.value = value;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_key, value.languageCode);
    } catch (e) {
      // The language still changes for this run; it is just not saved.
    }
  }
}

extension Translate on BuildContext {
  bool get isBangla => Localizations.localeOf(this).languageCode == 'bn';

  /// The text for the current language.
  String tr(String bangla, String english) => isBangla ? bangla : english;
}

/// [text] with Bangla digits in place of 0-9.
String banglaDigits(String text) => text.replaceAllMapped(
      RegExp('[0-9]'),
      (m) => String.fromCharCode(0x09e6 + int.parse(m[0]!)),
    );
