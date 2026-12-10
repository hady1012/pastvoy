import 'package:flutter/material.dart';

import '../../../core/localization/app_locale_controller.dart';
import '../../../core/localization/language_selector.dart';
import '../../../l10n/app_localizations.dart';
import '../../onboarding/presentation/onboarding_screen.dart';
import 'settings_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({required this.controller, super.key});

  final SettingsController controller;

  Future<void> _report(BuildContext context, Future<bool> change) async {
    if (await change || !context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).settingsSaveFailed)),
    );
  }

  String _textSizeLabel(AppLocalizations strings, TextSizeOption option) =>
      switch (option) {
        TextSizeOption.standard => strings.textSizeStandard,
        TextSizeOption.large => strings.textSizeLarge,
        TextSizeOption.extraLarge => strings.textSizeExtraLarge,
      };

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final localeController = AppLocaleScope.maybeOf(context);
    final selectedLocale = localeController?.locale;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(strings.settingsTitle)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListenableBuilder(
              listenable: controller,
              builder: (context, _) => ListView(
                padding: const EdgeInsets.symmetric(vertical: 12),
                children: [
                  _SectionHeader(strings.settingsGeneralSection),
                  ListTile(
                    key: const Key('settings-language'),
                    leading: const Icon(Icons.language_rounded),
                    title: Text(strings.settingsLanguage),
                    subtitle: Text(
                      selectedLocale == null
                          ? strings.systemLanguage
                          : languageDisplayName(selectedLocale.languageCode),
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    enabled: localeController != null,
                    onTap: () => showLanguageSelector(context),
                  ),
                  const Divider(),
                  _SectionHeader(strings.settingsDisplaySection),
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      16,
                      8,
                      16,
                      4,
                    ),
                    child: Text(
                      strings.settingsTextSize,
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: SegmentedButton<TextSizeOption>(
                      key: const Key('settings-text-size'),
                      showSelectedIcon: false,
                      segments: [
                        for (final option in TextSizeOption.values)
                          ButtonSegment(
                            value: option,
                            label: Text(
                              _textSizeLabel(strings, option),
                              key: Key('text-size-${option.name}'),
                            ),
                          ),
                      ],
                      selected: {controller.textSize},
                      onSelectionChanged: (selection) => _report(
                        context,
                        controller.setTextSize(selection.single),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          strings.settingsTextSizePreview,
                          key: const Key('settings-text-preview'),
                        ),
                      ),
                    ),
                  ),
                  SwitchListTile(
                    key: const Key('settings-reduce-motion'),
                    secondary: const Icon(Icons.motion_photos_off_outlined),
                    title: Text(strings.settingsReduceMotion),
                    subtitle: Text(strings.settingsReduceMotionSubtitle),
                    value: controller.reduceMotion,
                    onChanged: (value) =>
                        _report(context, controller.setReduceMotion(value)),
                  ),
                  const Divider(),
                  _SectionHeader(strings.settingsAboutSection),
                  ListTile(
                    key: const Key('settings-show-intro'),
                    leading: const Icon(Icons.slideshow_outlined),
                    title: Text(strings.settingsShowIntro),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (routeContext) => OnboardingScreen(
                          onFinished: () => Navigator.of(routeContext).pop(),
                        ),
                      ),
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.info_outline_rounded),
                    title: Text(strings.appTitle),
                    subtitle: Text(strings.settingsAboutBody),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.label);

  final String label;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 4),
    child: Semantics(
      header: true,
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    ),
  );
}
