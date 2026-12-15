import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_mobile/app/tourguy_app.dart';
import 'package:flutter_mobile/core/auth/auth_controller.dart';
import 'package:flutter_mobile/core/auth/auth_service.dart';
import 'package:flutter_mobile/core/localization/app_locale_controller.dart';
import 'package:flutter_mobile/core/theme/app_theme.dart';
import 'package:flutter_mobile/features/auth/presentation/login_screen.dart';
import 'package:flutter_mobile/features/discover/presentation/discover_screen.dart';
import 'package:flutter_mobile/features/home/presentation/home_screen.dart';
import 'package:flutter_mobile/features/settings/presentation/settings_screen.dart';
import 'package:flutter_mobile/l10n/app_localizations.dart';

import 'support/test_auth.dart';

const _homePrompt = 'Where do you want to explore?';

Future<void> _setSurface(WidgetTester tester, Size size) async {
  await tester.binding.setSurfaceSize(size);
  addTearDown(() => tester.binding.setSurfaceSize(null));
}

Future<AuthController> _pumpSignedOut(
  WidgetTester tester, {
  FakeAuthService? service,
}) async {
  await _setSurface(tester, const Size(430, 932));
  final controller = AuthController(service: service ?? FakeAuthService());
  await tester.pumpWidget(TourGuyApp(authController: controller));
  await tester.pumpAndSettle();
  return controller;
}

Future<void> _enterCredentials(
  WidgetTester tester, {
  String username = pastVoyAuthorizedUsername,
  String password = testPassword,
}) async {
  await tester.enterText(find.byKey(const Key('login-username')), username);
  await tester.enterText(find.byKey(const Key('login-password')), password);
}

Future<void> _tapSubmit(WidgetTester tester) async {
  final submit = find.byKey(const Key('login-submit'));
  await tester.ensureVisible(submit);
  await tester.tap(submit);
}

void main() {
  testWidgets('Login is shown before Home and protects it', (tester) async {
    await _pumpSignedOut(tester);

    expect(find.byKey(const Key('login-card')), findsOneWidget);
    expect(find.byType(HomeScreen), findsNothing);
    expect(find.text(_homePrompt), findsNothing);
    // Single-user demonstration: no registration, guest or recovery entry.
    expect(find.textContaining('Register'), findsNothing);
    expect(find.textContaining('Guest'), findsNothing);
    expect(find.textContaining('Forgot'), findsNothing);
  });

  testWidgets('required login fields are validated before sign-in', (
    tester,
  ) async {
    final service = FakeAuthService();
    await _pumpSignedOut(tester, service: service);

    await _tapSubmit(tester);
    await tester.pump();

    expect(find.text('Enter your username.'), findsOneWidget);
    expect(find.text('Enter your password.'), findsOneWidget);
    expect(service.signInCalls, 0);
    expect(find.byType(HomeScreen), findsNothing);
  });

  testWidgets('invalid credentials show a clear error and stay on Login', (
    tester,
  ) async {
    final service = FakeAuthService();
    await _pumpSignedOut(tester, service: service);

    await _enterCredentials(tester, password: 'wrong-password');
    await _tapSubmit(tester);
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('login-error')), findsOneWidget);
    expect(find.text('The username or password is incorrect.'), findsOneWidget);
    expect(find.byType(HomeScreen), findsNothing);
    final password = tester.widget<EditableText>(
      find.descendant(
        of: find.byKey(const Key('login-password')),
        matching: find.byType(EditableText),
      ),
    );
    expect(password.controller.text, isEmpty);

    await _enterCredentials(tester, username: 'SomeoneElse');
    await _tapSubmit(tester);
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsNothing);
    expect(service.signInCalls, 2);
  });

  testWidgets('authorized login shows loading, then Home', (tester) async {
    final service = FakeAuthService()
      ..delay = const Duration(milliseconds: 300);
    await _pumpSignedOut(tester, service: service);

    await _enterCredentials(tester);
    await _tapSubmit(tester);
    await tester.pump(const Duration(milliseconds: 50));

    expect(find.byKey(const Key('login-loading')), findsOneWidget);
    final submit = tester.widget<FilledButton>(
      find.byKey(const Key('login-submit')),
    );
    expect(submit.onPressed, isNull);

    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text(_homePrompt), findsOneWidget);
    expect(find.byKey(const Key('login-card')), findsNothing);
  });

  testWidgets('password visibility toggle is labelled and works', (
    tester,
  ) async {
    await _pumpSignedOut(tester);
    EditableText passwordField() => tester.widget<EditableText>(
      find.descendant(
        of: find.byKey(const Key('login-password')),
        matching: find.byType(EditableText),
      ),
    );

    expect(passwordField().obscureText, isTrue);
    expect(find.byTooltip('Show password'), findsOneWidget);
    await tester.tap(find.byKey(const Key('login-password-visibility')));
    await tester.pump();
    expect(passwordField().obscureText, isFalse);
    expect(find.byTooltip('Hide password'), findsOneWidget);
  });

  testWidgets('server failures map to readable messages', (tester) async {
    final service = FakeAuthService(failure: AuthFailure.rateLimited);
    await _pumpSignedOut(tester, service: service);
    await _enterCredentials(tester);
    await _tapSubmit(tester);
    await tester.pumpAndSettle();
    expect(
      find.text('Too many attempts. Wait a few minutes and try again.'),
      findsOneWidget,
    );

    service.failure = AuthFailure.unavailable;
    await _enterCredentials(tester);
    await _tapSubmit(tester);
    await tester.pumpAndSettle();
    expect(find.textContaining('could not be reached'), findsOneWidget);
    expect(find.byType(HomeScreen), findsNothing);
  });

  testWidgets('unconfigured build refuses every sign-in', (tester) async {
    await _setSurface(tester, const Size(430, 932));
    await tester.pumpWidget(
      TourGuyApp(
        authController: AuthController(
          service: const UnconfiguredAuthService(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('login-mode-unconfigured')), findsOneWidget);

    await _enterCredentials(tester);
    await _tapSubmit(tester);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('login-error')), findsOneWidget);
    expect(find.byType(HomeScreen), findsNothing);
  });

  testWidgets('demonstration mode is labelled as not secure', (tester) async {
    await _pumpSignedOut(
      tester,
      service: FakeAuthService(mode: AuthMode.demonstration),
    );
    expect(find.byKey(const Key('login-mode-demonstration')), findsOneWidget);
    expect(find.textContaining('not secure access control'), findsOneWidget);
  });

  testWidgets('logout from Settings returns to Login and clears routes', (
    tester,
  ) async {
    await _setSurface(tester, const Size(430, 932));
    final service = FakeAuthService();
    final auth = signedInAuth(service);
    await tester.pumpWidget(TourGuyApp(authController: auth));
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);

    await tester.tap(find.byKey(const Key('open-settings')));
    await tester.pumpAndSettle();
    expect(find.byType(SettingsScreen), findsOneWidget);
    final logout = find.byKey(const Key('settings-logout'));
    await tester.scrollUntilVisible(
      logout,
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.ensureVisible(logout);
    await tester.pumpAndSettle();
    expect(find.text('Signed in as HadyAmasha'), findsOneWidget);
    await tester.tap(logout);
    await tester.pumpAndSettle();

    expect(service.signOutCalls, 1);
    expect(auth.isAuthenticated, isFalse);
    expect(find.byKey(const Key('login-card')), findsOneWidget);
    expect(find.byType(SettingsScreen), findsNothing);
    expect(find.byType(HomeScreen), findsNothing);
    final navigator = tester.state<NavigatorState>(
      find.byType(Navigator).first,
    );
    expect(navigator.canPop(), isFalse);
  });

  testWidgets('protected screens close when the session ends', (tester) async {
    await _setSurface(tester, const Size(430, 932));
    final auth = signedInAuth();
    await tester.pumpWidget(TourGuyApp(authController: auth));
    await tester.pumpAndSettle();

    await tester.tap(find.text(_homePrompt));
    await tester.pumpAndSettle();
    expect(find.byType(DiscoverScreen), findsOneWidget);

    await auth.signOut();
    await tester.pumpAndSettle();
    expect(find.byType(DiscoverScreen), findsNothing);
    expect(find.byKey(const Key('login-card')), findsOneWidget);

    // Signing in again is required to reach Home.
    await _enterCredentials(tester);
    await _tapSubmit(tester);
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);
  });

  group('responsive login layout', () {
    testWidgets('phone portrait uses a single column', (tester) async {
      await _setSurface(tester, const Size(390, 844));
      await tester.pumpWidget(
        TourGuyApp(authController: AuthController(service: FakeAuthService())),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final card = tester.getRect(find.byKey(const Key('login-card')));
      expect(card.width, lessThanOrEqualTo(440));
      expect(card.left, greaterThanOrEqualTo(0));
      expect(card.right, lessThanOrEqualTo(390));
    });

    testWidgets('Chrome desktop width shows brand and form side by side', (
      tester,
    ) async {
      await _setSurface(tester, const Size(1280, 800));
      await tester.pumpWidget(
        TourGuyApp(authController: AuthController(service: FakeAuthService())),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final card = tester.getRect(find.byKey(const Key('login-card')));
      expect(card.left, greaterThan(640));
      expect(
        find.textContaining('Discover places, understand their context'),
        findsOneWidget,
      );
    });

    testWidgets('Arabic RTL at 2x text on a small phone does not overflow', (
      tester,
    ) async {
      await _setSurface(tester, const Size(360, 740));
      await tester.pumpWidget(
        AuthScope(
          controller: AuthController(service: FakeAuthService()),
          child: MaterialApp(
            theme: AppTheme.light(),
            locale: const Locale('ar'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocaleController.supportedLocales,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: const TextScaler.linear(2)),
              child: child!,
            ),
            home: const LoginScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(
        Directionality.of(tester.element(find.byKey(const Key('login-card')))),
        TextDirection.rtl,
      );
      expect(find.text('دخول'), findsOneWidget);
    });
  });
}
