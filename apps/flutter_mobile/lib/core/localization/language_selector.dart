import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import 'app_locale_controller.dart';

class LanguageSelectorButton extends StatelessWidget {
  const LanguageSelectorButton({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = Localizations.of<AppLocalizations>(
      context,
      AppLocalizations,
    );
    final controller = AppLocaleScope.maybeOf(context);
    return IconButton(
      key: const Key('language-selector'),
      tooltip: localizations?.languageSelectorTooltip,
      onPressed: controller == null
          ? null
          : () => showLanguageSelector(context),
      icon: const Icon(Icons.language_rounded),
    );
  }
}

/// Opens the shared language bottom sheet. Used by the app bar button and by
/// the Settings screen so both entry points behave identically.
Future<void> showLanguageSelector(BuildContext context) async {
  final controller = AppLocaleScope.of(context);
  final selected = await showModalBottomSheet<Locale>(
    context: context,
    showDragHandle: true,
    builder: (context) =>
        _LanguageSelectorSheet(selectedLocale: controller.locale),
  );
  if (!context.mounted || selected == null) return;
  await controller.selectLocale(selected == _systemLocale ? null : selected);
}

/// Native name of a supported language, e.g. `עברית` for `he`.
String languageDisplayName(String languageCode) =>
    _LanguageSelectorSheet._names[languageCode] ?? languageCode;

const _systemLocale = Locale('und');

class _LanguageSelectorSheet extends StatelessWidget {
  const _LanguageSelectorSheet({required this.selectedLocale});

  final Locale? selectedLocale;

  static const _names = <String, String>{
    'en': 'English',
    'he': 'עברית',
    'ar': 'العربية',
    'fr': 'Français',
    'es': 'Español',
    'de': 'Deutsch',
    'it': 'Italiano',
    'pt': 'Português',
  };

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return SafeArea(
      child: ListView(
        shrinkWrap: true,
        padding: const EdgeInsetsDirectional.fromSTEB(20, 0, 20, 24),
        children: [
          Text(
            localizations.languageSelectorTitle,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(localizations.translationCoverageNotice),
          const SizedBox(height: 12),
          _LanguageOption(
            key: const Key('language-system'),
            label: localizations.systemLanguage,
            selected: selectedLocale == null,
            onTap: () => Navigator.pop(context, _systemLocale),
          ),
          for (final locale in AppLocaleController.supportedLocales)
            _LanguageOption(
              key: Key('language-${locale.languageCode}'),
              label: _names[locale.languageCode]!,
              selected: selectedLocale?.languageCode == locale.languageCode,
              onTap: () => Navigator.pop(context, locale),
            ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
          ),
        ],
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.label,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: ListTile(
        minTileHeight: 48,
        title: Text(label),
        trailing: Icon(
          selected ? Icons.radio_button_checked : Icons.radio_button_off,
        ),
        onTap: onTap,
      ),
    );
  }
}

class LanguageCoverageNotice extends StatelessWidget {
  const LanguageCoverageNotice({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    if (locale.languageCode == 'en') return const SizedBox.shrink();
    final localizations = Localizations.of<AppLocalizations>(
      context,
      AppLocalizations,
    );
    return MaterialBanner(
      key: const Key('translation-coverage-notice'),
      leading: const Icon(Icons.translate_rounded),
      content: Text(localizations?.translationCoverageNotice ?? ''),
      actions: const [SizedBox.shrink()],
    );
  }
}
