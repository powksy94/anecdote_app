import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The user's explicit language choice from settings, overriding the device's
/// own language. Null means no override: the app follows the device language.
class LocaleOverrideService {
  static const _prefsKey = 'locale_override';
  static final ValueNotifier<Locale?> locale = ValueNotifier(null);

  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString(_prefsKey);
    if (code != null) locale.value = _decode(code);
  }

  static Future<void> set(Locale? newLocale) async {
    final prefs = await SharedPreferences.getInstance();
    if (newLocale == null) {
      await prefs.remove(_prefsKey);
    } else {
      await prefs.setString(_prefsKey, newLocale.toString());
    }
    locale.value = newLocale;
  }

  // Locale.toString() gives "pt_BR" (language_COUNTRY), which is what we need
  // to read back to tell pt-BR and pt-PT apart.
  static Locale _decode(String code) {
    final parts = code.split('_');
    return parts.length > 1 ? Locale(parts[0], parts[1]) : Locale(parts[0]);
  }
}
