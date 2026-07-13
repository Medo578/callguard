import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/main.dart';
import 'package:callguard/core/router/app_router.dart';

Widget createTestApp({
  List<Override> overrides = const [],
}) {
  return ProviderScope(
    overrides: [
      goRouterProvider.overrideWithValue(
        GoRouter(
          initialLocation: '/splash',
          routes: [
            GoRoute(
              path: '/splash',
              builder: (_, __) => const Scaffold(
                body: Center(child: Text('Splash Screen')),
              ),
            ),
            GoRoute(
              path: '/auth',
              builder: (_, __) => const Scaffold(
                body: Center(child: Text('Auth Screen')),
              ),
            ),
            GoRoute(
              path: '/',
              builder: (_, __) => const Scaffold(
                body: Center(child: Text('Search Screen')),
              ),
            ),
            GoRoute(
              path: '/settings',
              builder: (_, __) => const Scaffold(
                body: Center(child: Text('Settings Screen')),
              ),
            ),
          ],
        ),
      ),
      ...overrides,
    ],
    child: const CallGuardApp(),
  );
}

void main() {
  testWidgets('app launches without errors', (tester) async {
    await tester.pumpWidget(createTestApp());
    await tester.pump();

    expect(find.byType(MaterialApp), findsOneWidget);
  });

  testWidgets('app renders correct number of widgets', (tester) async {
    await tester.pumpWidget(createTestApp());
    await tester.pump();

    expect(find.byType(ProviderScope), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('app respects dark theme mode', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          goRouterProvider.overrideWithValue(
            GoRouter(
              initialLocation: '/',
              routes: [
                GoRoute(
                  path: '/',
                  builder: (_, __) => const Scaffold(
                    body: Center(child: Text('Home')),
                  ),
                ),
              ],
            ),
          ),
          isDarkModeProvider.overrideWith((ref) => true),
        ],
        child: const CallGuardApp(),
      ),
    );
    await tester.pump();

    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.themeMode, ThemeMode.dark);
  });

  testWidgets('app respects light theme mode', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          goRouterProvider.overrideWithValue(
            GoRouter(
              initialLocation: '/',
              routes: [
                GoRoute(
                  path: '/',
                  builder: (_, __) => const Scaffold(
                    body: Center(child: Text('Home')),
                  ),
                ),
              ],
            ),
          ),
          isDarkModeProvider.overrideWith((ref) => false),
        ],
        child: const CallGuardApp(),
      ),
    );
    await tester.pump();

    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.themeMode, ThemeMode.light);
  });

  testWidgets('app supports English locale by default', (tester) async {
    await tester.pumpWidget(createTestApp());
    await tester.pump();

    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.supportedLocales, contains(const Locale('en')));
  });

  testWidgets('app supports Arabic locale', (tester) async {
    await tester.pumpWidget(createTestApp());
    await tester.pump();

    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.supportedLocales, contains(const Locale('ar')));
  });
}
