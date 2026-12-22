import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/auth/auth_controller.dart';
import '../../../core/localization/app_locale_controller.dart';
import '../../../core/localization/language_selector.dart';
import '../../../core/settings/app_settings.dart';
import '../../../l10n/app_localizations.dart';
import '../../onboarding/presentation/onboarding_screen.dart';
import 'settings_controller.dart';

class SettingsButton extends StatelessWidget {
  const SettingsButton({super.key});

  @override
  Widget build(BuildContext context) {
    final sprintController = SettingsScope.maybeOf(context);
    if (AppSettingsScope.maybeOf(context) == null && sprintController == null) {
      return const SizedBox.shrink();
    }
    return IconButton(
      key: const Key('open-settings'),
      tooltip: AppLocalizations.of(context).settingsTooltip,
      icon: const Icon(Icons.settings_outlined),
      onPressed: () =>
          Navigator.of(context)
              .push(SettingsScreen.route(controller: sprintController)),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({this.controller, super.key});

  final SettingsController? controller;

  static Route<void> route({SettingsController? controller}) =>
      MaterialPageRoute<void>(
        settings: const RouteSettings(name: '/settings'),
        builder: (_) => SettingsScreen(controller: controller),
      );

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
    final appController = AppSettingsScope.maybeOf(context);
    final appSettings = AppSettingsScope.settingsOf(context);
    final localeController = AppLocaleScope.maybeOf(context);
    final auth = AuthScope.maybeOf(context);
    final selectedLocale = localeController?.locale;
    final sprintController = controller ?? SettingsScope.maybeOf(context);
    final listenables = <Listenable>[?appController, ?sprintController];

    return Scaffold(
      key: const Key('settings-screen'),
      appBar: AppBar(title: Text(strings.settingsTitle)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListenableBuilder(
              listenable: Listenable.merge(listenables),
              builder: (context, _) {
                final current = appController?.settings ?? appSettings;
                return SingleChildScrollView(
                  padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _SectionHeader(strings.settingsGeneralSection),
                      _SettingsCard(
                        children: [
                          ListTile(
                            key: const Key('settings-language'),
                            minTileHeight: 56,
                            leading: const Icon(Icons.language_rounded),
                            title: Text(strings.settingsLanguage),
                            subtitle: Text(
                              selectedLocale == null
                                  ? strings.systemLanguage
                                  : languageDisplayName(
                                      selectedLocale.languageCode,
                                    ),
                            ),
                            trailing: const Icon(Icons.chevron_right_rounded),
                            enabled: localeController != null,
                            onTap: () => showLanguageSelector(context),
                          ),
                        ],
                      ),
                      if (sprintController != null) ...[
                        _SectionHeader(strings.settingsDisplaySection),
                        Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                            4,
                            8,
                            4,
                            4,
                          ),
                          child: Text(
                            strings.settingsTextSize,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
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
                            selected: {sprintController.textSize},
                            onSelectionChanged: (selection) => _report(
                              context,
                              sprintController.setTextSize(selection.single),
                            ),
                          ),
                        ),
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Text(
                              strings.settingsTextSizePreview,
                              key: const Key('settings-text-preview'),
                            ),
                          ),
                        ),
                      ],
                      _SectionHeader(strings.settingsCaptionsNarrationSection),
                      _SettingsCard(
                        children: [
                          SwitchListTile(
                            key: const Key('settings-captions'),
                            secondary: const Icon(
                              Icons.closed_caption_outlined,
                            ),
                            title: Text(strings.settingsCaptions),
                            subtitle: Text(strings.settingsCaptionsDescription),
                            value: current.captionsEnabled,
                            onChanged: appController?.setCaptionsEnabled,
                          ),
                          const Divider(height: 1),
                          SwitchListTile(
                            key: const Key('settings-narration-autoplay'),
                            secondary: const Icon(
                              Icons.record_voice_over_outlined,
                            ),
                            title: Text(strings.settingsNarrationAutoplay),
                            subtitle: Text(
                              strings.settingsNarrationAutoplayDescription,
                            ),
                            value: current.narrationAutoplay,
                            onChanged: appController?.setNarrationAutoplay,
                          ),
                          const Divider(height: 1),
                          SwitchListTile(
                            key: const Key('settings-transcript-default'),
                            secondary: const Icon(Icons.subject_rounded),
                            title: Text(strings.settingsTranscriptDefault),
                            subtitle: Text(
                              strings.settingsTranscriptDefaultDescription,
                            ),
                            value: current.transcriptByDefault,
                            onChanged: appController?.setTranscriptByDefault,
                          ),
                          const Divider(height: 1),
                          ListTile(
                            leading: const Icon(Icons.speed_rounded),
                            title: Text(strings.settingsNarrationSpeed),
                            subtitle: Text(
                              strings.settingsNarrationSpeedDescription,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                            child: SegmentedButton<int>(
                              key: const Key('settings-narration-speed'),
                              showSelectedIcon: false,
                              segments: [
                                ButtonSegment(
                                  value: 75,
                                  label: Text(strings.narrationSpeedSlow),
                                ),
                                ButtonSegment(
                                  value: 100,
                                  label: Text(strings.narrationSpeedNormal),
                                ),
                                ButtonSegment(
                                  value: 125,
                                  label: Text(strings.narrationSpeedFast),
                                ),
                              ],
                              selected: {current.narrationSpeed},
                              onSelectionChanged: appController == null
                                  ? null
                                  : (value) => unawaited(
                                      appController.setNarrationSpeed(
                                        value.single,
                                      ),
                                    ),
                            ),
                          ),
                        ],
                      ),
                      _SectionHeader(strings.settingsMotionSection),
                      _SettingsCard(
                        children: [
                          KeyedSubtree(
                            key: const Key('settings-reduced-motion'),
                            child: SwitchListTile(
                              key: const Key('settings-reduce-motion'),
                              secondary: const Icon(
                                Icons.motion_photos_off_outlined,
                              ),
                              title: Text(strings.settingsReduceMotion),
                              subtitle: Text(
                                strings.settingsReduceMotionSubtitle,
                              ),
                              value:
                                  current.reducedMotion ||
                                  (sprintController?.reduceMotion ?? false),
                              onChanged: (value) {
                                if (appController != null) {
                                  unawaited(
                                    appController.setReducedMotion(value),
                                  );
                                }
                                if (sprintController != null) {
                                  unawaited(
                                    _report(
                                      context,
                                      sprintController.setReduceMotion(value),
                                    ),
                                  );
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                      _SectionHeader(strings.settingsSecuritySection),
                      _SettingsCard(
                        children: [
                          ListTile(
                            key: const Key('settings-auto-lock'),
                            leading: const Icon(Icons.lock_clock_outlined),
                            title: Text(strings.settingsAutoLock),
                            subtitle: Text(
                              strings.settingsAutoLockDescription(
                                autoLockLabel(strings, current.autoLockSeconds),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                              16,
                              0,
                              16,
                              12,
                            ),
                            child: DropdownButton<int>(
                              key: const Key('settings-auto-lock-menu'),
                              isExpanded: true,
                              value: current.autoLockSeconds,
                              underline: const SizedBox.shrink(),
                              onChanged: appController == null
                                  ? null
                                  : (value) {
                                      if (value != null) {
                                        unawaited(
                                          appController.setAutoLockSeconds(
                                            value,
                                          ),
                                        );
                                      }
                                    },
                              items: [
                                for (final seconds
                                    in AppSettings.autoLockOptions)
                                  DropdownMenuItem(
                                    key: Key('auto-lock-$seconds'),
                                    value: seconds,
                                    child: Text(
                                      autoLockLabel(strings, seconds),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      _SectionHeader(strings.settingsAppearanceSection),
                      _SettingsCard(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Wrap(
                              key: const Key('settings-appearance'),
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                for (final (mode, label) in [
                                  (
                                    ThemeMode.system,
                                    strings.settingsAppearanceSystem,
                                  ),
                                  (
                                    ThemeMode.light,
                                    strings.settingsAppearanceLight,
                                  ),
                                  (
                                    ThemeMode.dark,
                                    strings.settingsAppearanceDark,
                                  ),
                                ])
                                  ChoiceChip(
                                    key: Key('appearance-${mode.name}'),
                                    label: Text(label),
                                    selected: current.themeMode == mode,
                                    onSelected: appController == null
                                        ? null
                                        : (_) => unawaited(
                                            appController.setThemeMode(mode),
                                          ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      _SectionHeader(strings.settingsAboutSection),
                      _SettingsCard(
                        children: [
                          ListTile(
                            key: const Key('settings-show-intro'),
                            leading: const Icon(Icons.slideshow_outlined),
                            title: Text(strings.settingsShowIntro),
                            trailing: const Icon(Icons.chevron_right_rounded),
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (routeContext) => OnboardingScreen(
                                  onFinished: () =>
                                      Navigator.of(routeContext).pop(),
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
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(
                          4,
                          10,
                          4,
                          0,
                        ),
                        child: Text(
                          strings.settingsSavedLocally,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                      if (auth != null && auth.session != null) ...[
                        _SectionHeader(strings.settingsAccountSection),
                        _SettingsCard(
                          children: [
                            ListTile(
                              leading: const Icon(
                                Icons.account_circle_outlined,
                              ),
                              title: Text(
                                strings.settingsSignedInAs(
                                  auth.session!.username,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: SizedBox(
                                width: double.infinity,
                                child: OutlinedButton.icon(
                                  key: const Key('settings-logout'),
                                  onPressed: auth.signOut,
                                  icon: const Icon(Icons.logout_rounded),
                                  label: Text(strings.settingsLogout),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                );
              },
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
    padding: const EdgeInsetsDirectional.fromSTEB(4, 22, 4, 8),
    child: Semantics(
      header: true,
      child: Text(label, style: Theme.of(context).textTheme.titleMedium),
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

String autoLockLabel(AppLocalizations localizations, int seconds) =>
    switch (seconds) {
      0 => localizations.autoLockOff,
      10 => localizations.autoLock10Seconds,
      30 => localizations.autoLock30Seconds,
      60 => localizations.autoLock1Minute,
      300 => localizations.autoLock5Minutes,
      _ => localizations.autoLock10Seconds,
    };
