import 'package:flutter/material.dart';

import '../../../core/auth/auth_controller.dart';
import '../../../core/auth/auth_service.dart';
import '../../../core/lock/app_lock_controller.dart';
import '../../../l10n/app_localizations.dart';

/// Wraps the whole navigator. Reports activity, shows the final countdown and,
/// when locked, hides every screen behind an opaque black lock screen while
/// keeping the navigator (and so the exact screen and its state) alive.
class AppLockLayer extends StatelessWidget {
  const AppLockLayer({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final lock = AppLockScope.maybeOf(context);
    if (lock == null) return child;
    final locked = lock.isLocked;
    final countdown = lock.countdownSeconds;
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) => lock.registerActivity(),
      onPointerMove: (_) => lock.registerActivity(),
      onPointerSignal: (_) => lock.registerActivity(),
      onPointerPanZoomStart: (_) => lock.registerActivity(),
      child: NotificationListener<ScrollNotification>(
        onNotification: (_) {
          lock.registerActivity();
          return false;
        },
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Offstage: not painted, not hit-tested, not in semantics, but the
            // navigator and every route's state stay mounted for unlock.
            Offstage(
              offstage: locked,
              child: TickerMode(
                enabled: !locked,
                child: ExcludeFocus(excluding: locked, child: child),
              ),
            ),
            if (!locked && countdown != null)
              _CountdownBanner(seconds: countdown),
            if (locked) const LockScreen(),
          ],
        ),
      ),
    );
  }
}

class _CountdownBanner extends StatelessWidget {
  const _CountdownBanner({required this.seconds});

  final int seconds;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return IgnorePointer(
      child: SafeArea(
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Semantics(
              liveRegion: true,
              child: Material(
                key: const Key('lock-countdown'),
                color: Colors.black.withAlpha(220),
                borderRadius: BorderRadius.circular(99),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.lock_clock_outlined,
                        color: Colors.white,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Flexible(
                        child: Text(
                          localizations.lockCountdown(seconds),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Black lock screen. Shows no historical content and no account details.
class LockScreen extends StatelessWidget {
  const LockScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // A private overlay so the password field works outside the navigator.
    return Overlay(
      initialEntries: [
        OverlayEntry(builder: (context) => const _LockScreenBody()),
      ],
    );
  }
}

class _LockScreenBody extends StatefulWidget {
  const _LockScreenBody();

  @override
  State<_LockScreenBody> createState() => _LockScreenBodyState();
}

class _LockScreenBodyState extends State<_LockScreenBody> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  bool _askingPassword = false;
  bool _obscure = true;
  AuthFailure? _failure;

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _confirm() async {
    final auth = AuthScope.maybeOf(context);
    final lock = AppLockScope.read(context);
    if (auth == null || lock == null || auth.isBusy) return;
    setState(() => _failure = null);
    if (!(_formKey.currentState?.validate() ?? false)) return;
    try {
      await auth.reauthenticate(_passwordController.text);
      _passwordController.clear();
      lock.unlock();
    } on AuthException catch (error) {
      if (!mounted) return;
      _passwordController.clear();
      setState(() => _failure = error.failure);
    } catch (_) {
      if (!mounted) return;
      setState(() => _failure = AuthFailure.unavailable);
    }
  }

  String _message(AppLocalizations localizations, AuthFailure failure) =>
      switch (failure) {
        AuthFailure.invalidCredentials => localizations.loginInvalidCredentials,
        AuthFailure.rateLimited => localizations.loginRateLimited,
        AuthFailure.unavailable => localizations.loginServiceUnavailable,
        AuthFailure.notConfigured => localizations.loginNotConfigured,
      };

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final auth = AuthScope.maybeOf(context);
    final busy = auth?.isBusy ?? false;
    const white = Colors.white;
    final theme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF214E42),
        brightness: Brightness.dark,
      ),
    );
    return Theme(
      data: theme,
      child: Material(
        key: const Key('lock-screen'),
        color: Colors.black,
        child: SafeArea(
          // The lock screen sits outside any Scaffold, so keep the password
          // field above the on-screen keyboard explicitly.
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.viewInsetsOf(context).bottom,
            ),
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 380),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFF4F786A),
                            width: 2,
                          ),
                        ),
                        child: const Icon(
                          Icons.lock_outline_rounded,
                          color: white,
                          size: 40,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Semantics(
                        header: true,
                        child: Text(
                          localizations.lockTitle,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      if (!_askingPassword)
                        FilledButton.icon(
                          key: const Key('lock-unlock'),
                          onPressed: () =>
                              setState(() => _askingPassword = true),
                          icon: const Icon(Icons.lock_open_rounded),
                          label: Text(localizations.lockUnlock),
                        )
                      else
                        Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                localizations.lockPasswordPrompt,
                                textAlign: TextAlign.center,
                                style: const TextStyle(color: white),
                              ),
                              const SizedBox(height: 14),
                              TextFormField(
                                key: const Key('lock-password'),
                                controller: _passwordController,
                                autofocus: true,
                                enabled: !busy,
                                obscureText: _obscure,
                                autocorrect: false,
                                enableSuggestions: false,
                                autofillHints: const [AutofillHints.password],
                                textInputAction: TextInputAction.done,
                                maxLength: 256,
                                decoration: InputDecoration(
                                  labelText: localizations.loginPasswordLabel,
                                  counterText: '',
                                  border: const OutlineInputBorder(),
                                  suffixIcon: IconButton(
                                    tooltip: _obscure
                                        ? localizations.loginShowPassword
                                        : localizations.loginHidePassword,
                                    onPressed: () =>
                                        setState(() => _obscure = !_obscure),
                                    icon: Icon(
                                      _obscure
                                          ? Icons.visibility_outlined
                                          : Icons.visibility_off_outlined,
                                    ),
                                  ),
                                ),
                                validator: (value) =>
                                    (value == null || value.isEmpty)
                                    ? localizations.loginPasswordRequired
                                    : null,
                                onFieldSubmitted: (_) => _confirm(),
                              ),
                              if (_failure != null) ...[
                                const SizedBox(height: 10),
                                Semantics(
                                  liveRegion: true,
                                  child: Text(
                                    _message(localizations, _failure!),
                                    key: const Key('lock-error'),
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: theme.colorScheme.error,
                                    ),
                                  ),
                                ),
                              ],
                              const SizedBox(height: 16),
                              FilledButton(
                                key: const Key('lock-confirm'),
                                onPressed: busy ? null : _confirm,
                                child: busy
                                    ? const SizedBox.square(
                                        dimension: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2.5,
                                        ),
                                      )
                                    : Text(localizations.lockUnlock),
                              ),
                              const SizedBox(height: 4),
                              TextButton(
                                key: const Key('lock-sign-out'),
                                onPressed: busy ? null : auth?.signOut,
                                child: Text(localizations.settingsLogout),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
