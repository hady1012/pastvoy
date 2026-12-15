import 'package:flutter/material.dart';

import '../../../core/auth/auth_controller.dart';
import '../../../core/localization/app_locale_controller.dart';
import '../../../core/localization/language_selector.dart';
import '../../../core/settings/app_settings.dart';
import '../../../l10n/app_localizations.dart';

/// App-bar button that opens Settings. Hidden when the app shell (and so the
/// settings controller) is not present, for example in isolated widget tests.
class SettingsButton extends StatelessWidget {
  const SettingsButton({super.key});

  @override
  Widget build(BuildContext context) {
    if (AppSettingsScope.maybeOf(context) == null) {
      return const SizedBox.shrink();
    }
    return IconButton(
      key: const Key('open-settings'),
      tooltip: AppLocalizations.of(context).settingsTooltip,
      icon: const Icon(Icons.settings_outlined),
      onPressed: () => Navigator.of(context).push(SettingsScreen.route()),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static Route<void> route() => MaterialPageRoute<void>(
    settings: const RouteSettings(name: '/settings'),
    builder: (_) => const SettingsScreen(),
  );

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final settingsController = AppSettingsScope.maybeOf(context);
    final settings = AppSettingsScope.settingsOf(context);
    final localeController = AppLocaleScope.maybeOf(context);
    final auth = AuthScope.maybeOf(context);
    final currentLocale = localeController?.locale;

    return Scaffold(
      key: const Key('settings-screen'),
      appBar: AppBar(title: Text(localizations.settingsTitle)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListView(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 32),
              children: [
                _SectionHeader(localizations.settingsLanguageSection),
                _SettingsCard(
                  children: [
                    ListTile(
                      key: const Key('settings-language'),
                      minTileHeight: 56,
                      leading: const Icon(Icons.language_rounded),
                      title: Text(localizations.settingsLanguageTile),
                      subtitle: Text(
                        currentLocale == null
                            ? localizations.systemLanguage
                            : languageDisplayName(currentLocale),
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      enabled: localeController != null,
                      onTap: () => showLanguageSelector(context),
                    ),
                  ],
                ),
                _SectionHeader(localizations.settingsCaptionsNarrationSection),
                _SettingsCard(
                  children: [
                    SwitchListTile(
                      key: const Key('settings-captions'),
                      secondary: const Icon(Icons.closed_caption_outlined),
                      title: Text(localizations.settingsCaptions),
                      subtitle: Text(localizations.settingsCaptionsDescription),
                      value: settings.captionsEnabled,
                      onChanged: settingsController?.setCaptionsEnabled,
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      key: const Key('settings-narration-autoplay'),
                      secondary: const Icon(Icons.record_voice_over_outlined),
                      title: Text(localizations.settingsNarrationAutoplay),
                      subtitle: Text(
                        localizations.settingsNarrationAutoplayDescription,
                      ),
                      value: settings.narrationAutoplay,
                      onChanged: settingsController?.setNarrationAutoplay,
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      key: const Key('settings-transcript-default'),
                      secondary: const Icon(Icons.subject_rounded),
                      title: Text(localizations.settingsTranscriptDefault),
                      subtitle: Text(
                        localizations.settingsTranscriptDefaultDescription,
                      ),
                      value: settings.transcriptByDefault,
                      onChanged: settingsController?.setTranscriptByDefault,
                    ),
                  ],
                ),
                _SectionHeader(localizations.settingsMotionSection),
                _SettingsCard(
                  children: [
                    SwitchListTile(
                      key: const Key('settings-reduced-motion'),
                      secondary: const Icon(Icons.motion_photos_off_outlined),
                      title: Text(localizations.settingsReducedMotion),
                      subtitle: Text(
                        localizations.settingsReducedMotionDescription,
                      ),
                      value: settings.reducedMotion,
                      onChanged: settingsController?.setReducedMotion,
                    ),
                  ],
                ),
                _SectionHeader(localizations.settingsSecuritySection),
                _SettingsCard(
                  children: [
                    ListTile(
                      key: const Key('settings-auto-lock'),
                      leading: const Icon(Icons.lock_clock_outlined),
                      title: Text(localizations.settingsAutoLock),
                      subtitle: Text(
                        localizations.settingsAutoLockDescription(
                          autoLockLabel(
                            localizations,
                            settings.autoLockSeconds,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      // Below the description (not as a trailing widget) so it
                      // fits narrow phones and large accessibility text.
                      padding: const EdgeInsetsDirectional.fromSTEB(
                        16,
                        0,
                        16,
                        12,
                      ),
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: DropdownButton<int>(
                          key: const Key('settings-auto-lock-menu'),
                          isExpanded: true,
                          value: settings.autoLockSeconds,
                          underline: const SizedBox.shrink(),
                          onChanged: settingsController == null
                              ? null
                              : (value) {
                                  if (value != null) {
                                    settingsController.setAutoLockSeconds(
                                      value,
                                    );
                                  }
                                },
                          items: [
                            for (final seconds in AppSettings.autoLockOptions)
                              DropdownMenuItem(
                                key: Key('auto-lock-$seconds'),
                                value: seconds,
                                child: Text(
                                  autoLockLabel(localizations, seconds),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                _SectionHeader(localizations.settingsAppearanceSection),
                _SettingsCard(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      // Chips wrap onto a second line on narrow phones and with large
                      // accessibility text, where a segmented control would overflow.
                      child: Wrap(
                        key: const Key('settings-appearance'),
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final (mode, label) in [
                            (
                              ThemeMode.system,
                              localizations.settingsAppearanceSystem,
                            ),
                            (
                              ThemeMode.light,
                              localizations.settingsAppearanceLight,
                            ),
                            (
                              ThemeMode.dark,
                              localizations.settingsAppearanceDark,
                            ),
                          ])
                            ChoiceChip(
                              key: Key('appearance-${mode.name}'),
                              label: Text(label),
                              selected: settings.themeMode == mode,
                              onSelected: settingsController == null
                                  ? null
                                  : (_) =>
                                        settingsController.setThemeMode(mode),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(4, 10, 4, 0),
                  child: Text(
                    localizations.settingsSavedLocally,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                if (auth != null && auth.session != null) ...[
                  _SectionHeader(localizations.settingsAccountSection),
                  _SettingsCard(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.account_circle_outlined),
                        title: Text(
                          localizations.settingsSignedInAs(
                            auth.session!.username,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(
                          16,
                          0,
                          16,
                          16,
                        ),
                        child: SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            key: const Key('settings-logout'),
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size(48, 52),
                              foregroundColor: Theme.of(context)
                                  .colorScheme
                                  .error,
                            ),
                            onPressed: auth.signOut,
                            icon: const Icon(Icons.logout_rounded),
                            label: Text(localizations.settingsLogout),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.fromSTEB(4, 22, 4, 8),
    child: Semantics(
      header: true,
      child: Text(text, style: Theme.of(context).textTheme.titleMedium),
    ),
  );
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Card(
    clipBehavior: Clip.antiAlias,
    child: Column(children: children),
  );
}

/// Localized label for an auto-lock choice, such as "10 seconds".
String autoLockLabel(AppLocalizations localizations, int seconds) =>
    switch (seconds) {
      10 => localizations.autoLock10Seconds,
      30 => localizations.autoLock30Seconds,
      60 => localizations.autoLock1Minute,
      300 => localizations.autoLock5Minutes,
      _ => localizations.autoLock10Seconds,
    };
