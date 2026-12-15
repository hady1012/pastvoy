import 'package:flutter/material.dart';

import '../../../core/auth/auth_controller.dart';
import '../../../core/auth/auth_service.dart';
import '../../../core/localization/language_selector.dart';
import '../../../core/theme/app_theme.dart';
import '../../../l10n/app_localizations.dart';

/// Shown instead of Home until the single authorized account signs in.
/// There is deliberately no registration, guest access or password recovery.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _passwordFocus = FocusNode();
  bool _obscurePassword = true;
  AuthFailure? _failure;
  AutovalidateMode _autovalidate = AutovalidateMode.disabled;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final auth = AuthScope.of(context);
    if (auth.isBusy) return;
    setState(() {
      _failure = null;
      // After the first attempt, fields re-validate as the user corrects them.
      _autovalidate = AutovalidateMode.onUserInteraction;
    });
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusManager.instance.primaryFocus?.unfocus();
    try {
      await auth.signIn(_usernameController.text, _passwordController.text);
    } on AuthException catch (error) {
      if (!mounted) return;
      _passwordController.clear();
      setState(() => _failure = error.failure);
    } catch (_) {
      if (!mounted) return;
      setState(() => _failure = AuthFailure.unavailable);
    }
  }

  String _failureMessage(AppLocalizations localizations, AuthFailure failure) =>
      switch (failure) {
        AuthFailure.invalidCredentials => localizations.loginInvalidCredentials,
        AuthFailure.rateLimited => localizations.loginRateLimited,
        AuthFailure.unavailable => localizations.loginServiceUnavailable,
        AuthFailure.notConfigured => localizations.loginNotConfigured,
      };

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final auth = AuthScope.of(context);
    // The sign-in card always uses the warm-cream PastVoy palette, also when
    // the device is in dark mode, so the brand looks the same everywhere.
    final cardTheme = AppTheme.light();
    final colors = cardTheme.colorScheme;
    final busy = auth.isBusy;

    final form = Theme(
      data: cardTheme,
      child: Card(
        key: const Key('login-card'),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _AccentStrip(),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(22, 26, 22, 22),
              child: Form(
                key: _formKey,
                autovalidateMode: _autovalidate,
                child: AutofillGroup(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Semantics(
                        header: true,
                        child: Text(
                          localizations.loginTitle,
                          style: cardTheme.textTheme.headlineMedium,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(localizations.loginSubtitle),
                      const SizedBox(height: 22),
                      TextFormField(
                        key: const Key('login-username'),
                        controller: _usernameController,
                        enabled: !busy,
                        autofillHints: const [AutofillHints.username],
                        autocorrect: false,
                        enableSuggestions: false,
                        textInputAction: TextInputAction.next,
                        keyboardType: TextInputType.text,
                        maxLength: 64,
                        decoration: InputDecoration(
                          labelText: localizations.loginUsernameLabel,
                          prefixIcon: const Icon(Icons.person_outline_rounded),
                          counterText: '',
                        ),
                        validator: (value) =>
                            (value == null || value.trim().isEmpty)
                            ? localizations.loginUsernameRequired
                            : null,
                        onFieldSubmitted: (_) => _passwordFocus.requestFocus(),
                        onTapOutside: (_) =>
                            FocusManager.instance.primaryFocus?.unfocus(),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        key: const Key('login-password'),
                        controller: _passwordController,
                        focusNode: _passwordFocus,
                        enabled: !busy,
                        obscureText: _obscurePassword,
                        autofillHints: const [AutofillHints.password],
                        autocorrect: false,
                        enableSuggestions: false,
                        textInputAction: TextInputAction.done,
                        maxLength: 256,
                        decoration: InputDecoration(
                          labelText: localizations.loginPasswordLabel,
                          prefixIcon: const Icon(Icons.lock_outline_rounded),
                          counterText: '',
                          suffixIcon: IconButton(
                            key: const Key('login-password-visibility'),
                            tooltip: _obscurePassword
                                ? localizations.loginShowPassword
                                : localizations.loginHidePassword,
                            onPressed: () => setState(
                              () => _obscurePassword = !_obscurePassword,
                            ),
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                            ),
                          ),
                        ),
                        validator: (value) => (value == null || value.isEmpty)
                            ? localizations.loginPasswordRequired
                            : null,
                        onFieldSubmitted: (_) => _submit(),
                        onTapOutside: (_) =>
                            FocusManager.instance.primaryFocus?.unfocus(),
                      ),
                      if (_failure != null) ...[
                        const SizedBox(height: 14),
                        Semantics(
                          liveRegion: true,
                          child: Container(
                            key: const Key('login-error'),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: colors.errorContainer,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.error_outline_rounded,
                                  color: colors.onErrorContainer,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    _failureMessage(localizations, _failure!),
                                    style: TextStyle(
                                      color: colors.onErrorContainer,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 20),
                      FilledButton(
                        key: const Key('login-submit'),
                        onPressed: busy ? null : _submit,
                        child: busy
                            ? Semantics(
                                liveRegion: true,
                                label: localizations.loginSigningIn,
                                child: const SizedBox.square(
                                  key: Key('login-loading'),
                                  dimension: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                  ),
                                ),
                              )
                            : Text(localizations.loginSubmit),
                      ),
                      const SizedBox(height: 16),
                      _ModeNotice(mode: auth.mode),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: AlignmentDirectional.topStart,
            end: AlignmentDirectional.bottomEnd,
            colors: [AppColors.forest, AppColors.ink],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Decorative colonnade watermark; ignored by screen readers.
              const PositionedDirectional(
                bottom: -36,
                start: -28,
                child: IgnorePointer(
                  child: ExcludeSemantics(
                    child: Icon(
                      Icons.account_balance_rounded,
                      size: 260,
                      color: Color(0x12FFFFFF),
                    ),
                  ),
                ),
              ),
              LayoutBuilder(
                builder: (context, constraints) {
                  final wide = constraints.maxWidth >= 840;
                  return SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: const EdgeInsets.fromLTRB(20, 56, 20, 28),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight - 84,
                      ),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            maxWidth: wide ? 980 : 440,
                          ),
                          child: wide
                              ? Row(
                                  children: [
                                    const Expanded(child: _BrandPanel()),
                                    const SizedBox(width: 48),
                                    Expanded(child: form),
                                  ],
                                )
                              : Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const _BrandPanel(compact: true),
                                    const SizedBox(height: 24),
                                    form,
                                  ],
                                ),
                        ),
                      ),
                    ),
                  );
                },
              ),
              PositionedDirectional(
                top: 4,
                end: 8,
                child: IconButtonTheme(
                  data: IconButtonThemeData(
                    style: IconButton.styleFrom(foregroundColor: Colors.white),
                  ),
                  child: const LanguageSelectorButton(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BrandPanel extends StatelessWidget {
  const _BrandPanel({this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    const onBrand = Colors.white;
    return Column(
      crossAxisAlignment: compact
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(
          label: localizations.brandSemantics,
          header: true,
          excludeSemantics: true,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.amber,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.travel_explore_rounded,
                  color: AppColors.ink,
                  size: 28,
                ),
              ),
              const SizedBox(width: 12),
              Flexible(
                child: Text(
                  localizations.appTitle,
                  style: Theme.of(context).textTheme.headlineMedium
                      ?.copyWith(color: onBrand),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          localizations.homeTagline,
          textAlign: compact ? TextAlign.center : TextAlign.start,
          style:
              (compact
                      ? Theme.of(context).textTheme.titleLarge
                      : Theme.of(context).textTheme.displaySmall)
                  ?.copyWith(color: onBrand),
        ),
        if (!compact) ...[
          const SizedBox(height: 14),
          Text(
            localizations.homeDescription,
            style: Theme.of(context).textTheme.bodyLarge
                ?.copyWith(color: onBrand.withAlpha(215)),
          ),
        ],
        const SizedBox(height: 14),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.verified_user_outlined, color: onBrand.withAlpha(200)),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                localizations.loginPrivateAccessNotice,
                style: TextStyle(color: onBrand.withAlpha(215)),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ModeNotice extends StatelessWidget {
  const _ModeNotice({required this.mode});

  final AuthMode mode;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final (icon, text, warning) = switch (mode) {
      AuthMode.secureServer => (
        Icons.lock_rounded,
        localizations.loginSecureServerNotice,
        false,
      ),
      AuthMode.developmentServer => (
        Icons.lock_open_rounded,
        localizations.loginDevelopmentServerNotice,
        true,
      ),
      AuthMode.demonstration => (
        Icons.science_outlined,
        localizations.loginDemoModeNotice,
        true,
      ),
      AuthMode.unconfigured => (
        Icons.block_rounded,
        localizations.loginNotConfigured,
        true,
      ),
    };
    return Container(
      key: Key('login-mode-${mode.name}'),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: warning ? colors.tertiaryContainer : colors.secondaryContainer,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 20,
            color: warning
                ? colors.onTertiaryContainer
                : colors.onSecondaryContainer,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: warning
                    ? colors.onTertiaryContainer
                    : colors.onSecondaryContainer,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Emerald-to-amber band across the top of the sign-in card.
class _AccentStrip extends StatelessWidget {
  const _AccentStrip();

  @override
  Widget build(BuildContext context) => const SizedBox(
    height: 5,
    child: DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.forest, AppColors.amber, AppColors.clay],
        ),
      ),
    ),
  );
}
