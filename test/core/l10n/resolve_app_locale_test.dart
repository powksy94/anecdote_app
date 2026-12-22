import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_app_annecdote/core/l10n/app_language_for.dart';
import 'package:projet_app_annecdote/core/l10n/resolve_app_locale.dart';
import 'package:projet_app_annecdote/generated/app_localizations.dart';

void main() {
  const supported = AppLocalizations.supportedLocales;

  group('resolveAppLocale', () {
    test('unsupported device language falls back to English', () {
      expect(resolveAppLocale([const Locale('ja')], supported), const Locale('en'));
    });

    test('regional variant maps to the base language', () {
      expect(resolveAppLocale([const Locale('fr', 'CA')], supported), const Locale('fr'));
      expect(resolveAppLocale([const Locale('es', 'MX')], supported), const Locale('es'));
    });

    test('first supported language in the preferred list wins', () {
      expect(
        resolveAppLocale([const Locale('ja'), const Locale('es'), const Locale('fr')], supported),
        const Locale('es'),
      );
    });

    test('no preferred locale falls back to English', () {
      expect(resolveAppLocale(null, supported), const Locale('en'));
      expect(resolveAppLocale(const [], supported), const Locale('en'));
    });

    test('every resolved locale is one the app actually supports', () {
      for (final device in const [Locale('ja'), Locale('fr', 'BE'), Locale('en', 'US')]) {
        expect(supported, contains(resolveAppLocale([device], supported)));
      }
    });
  });

  group('appLanguageFor', () {
    test('English needs no translation, other languages do', () {
      expect(appLanguageFor(const Locale('en')).translateCode, isNull);
      expect(appLanguageFor(const Locale('fr')).translateCode, 'fr');
    });

    test('cache codes keep existing keys (daily_<type>_en/fr/es)', () {
      expect(appLanguageFor(const Locale('en')).cacheCode, 'en');
      expect(appLanguageFor(const Locale('fr')).cacheCode, 'fr');
      expect(appLanguageFor(const Locale('es')).cacheCode, 'es');
    });

    test('unsupported or null locale falls back to English', () {
      expect(appLanguageFor(const Locale('ja')).cacheCode, 'en');
      expect(appLanguageFor(null).cacheCode, 'en');
    });
  });
}
