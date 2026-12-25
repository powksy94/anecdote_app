import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_app_annecdote/core/l10n/app_language_for.dart';
import 'package:projet_app_annecdote/core/l10n/app_languages.dart';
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

    test('German and Italian, including regional variants', () {
      expect(resolveAppLocale([const Locale('de', 'AT')], supported), const Locale('de'));
      expect(resolveAppLocale([const Locale('it', 'CH')], supported), const Locale('it'));
    });

    test('Portuguese: Brazil stays Brazilian, every other region gets European', () {
      expect(resolveAppLocale([const Locale('pt', 'BR')], supported), const Locale('pt', 'BR'));
      expect(resolveAppLocale([const Locale('pt', 'PT')], supported), const Locale('pt'));
      expect(resolveAppLocale([const Locale('pt', 'AO')], supported), const Locale('pt'));
      expect(resolveAppLocale([const Locale('pt')], supported), const Locale('pt'));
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

    test('pt-PT and pt-BR get separate caches and translation targets', () {
      final pt = appLanguageFor(const Locale('pt', 'PT'));
      final br = appLanguageFor(const Locale('pt', 'BR'));
      expect(pt.cacheCode, 'pt_PT');
      expect(pt.translateCode, 'pt-PT');
      expect(br.cacheCode, 'pt_BR');
      expect(br.translateCode, 'pt');
    });

    test('every app language has a matching ARB locale', () {
      for (final l in kAppLanguages) {
        expect(supported, contains(l.locale));
      }
    });

    test('unsupported or null locale falls back to English', () {
      expect(appLanguageFor(const Locale('ja')).cacheCode, 'en');
      expect(appLanguageFor(null).cacheCode, 'en');
    });
  });
}
