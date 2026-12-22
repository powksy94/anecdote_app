import 'package:flutter/material.dart';
import '../../../core/l10n/app_languages.dart';
import '../../../core/l10n/locale_override_service.dart';
import '../../../generated/app_localizations.dart';

/// Bottom sheet listing "Device language" then every app language.
/// Selecting an entry saves the choice and closes the sheet; the whole app
/// rebuilds in the new language through LocaleOverrideService.locale.
class LanguagePickerSheet extends StatelessWidget {
  const LanguagePickerSheet({super.key});

  static Future<void> show(BuildContext context) => showModalBottomSheet(
        context: context,
        builder: (_) => const LanguagePickerSheet(),
      );

  void _select(BuildContext context, Locale? locale) {
    LocaleOverrideService.set(locale);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final current = LocaleOverrideService.locale.value;
    final check = Icon(Icons.check_rounded, color: Theme.of(context).colorScheme.primary);

    // SafeArea keeps the last entries above Android's system navigation buttons.
    return SafeArea(
      child: ListView(
        shrinkWrap: true,
        children: [
          ListTile(
            leading: const Icon(Icons.smartphone_rounded),
            title: Text(loc.settingsLanguageDevice),
            trailing: current == null ? check : null,
            selected: current == null,
            onTap: () => _select(context, null),
          ),
          const Divider(height: 1),
          for (final language in kAppLanguages)
            ListTile(
              title: Text(language.nativeName),
              trailing: current == language.locale ? check : null,
              selected: current == language.locale,
              onTap: () => _select(context, language.locale),
            ),
        ],
      ),
    );
  }
}
