import 'package:flutter/material.dart';
import '../../../core/l10n/app_language_for.dart';
import '../../../core/l10n/locale_override_service.dart';
import '../../../generated/app_localizations.dart';
import 'language_picker_sheet.dart';

/// "Language" row in settings: shows the manual choice (native name) or
/// "Device language", and opens the picker on tap.
class SettingsLanguageTile extends StatelessWidget {
  const SettingsLanguageTile({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return ValueListenableBuilder<Locale?>(
      valueListenable: LocaleOverrideService.locale,
      builder: (context, current, _) => ListTile(
        leading: const Icon(Icons.language_rounded),
        title: Text(loc.settingsLanguageTitle),
        subtitle: Text(current == null
            ? loc.settingsLanguageDevice
            : appLanguageFor(current).nativeName),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: () => LanguagePickerSheet.show(context),
      ),
    );
  }
}
