import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'core/di/providers.dart';
import 'core/shared/constants/app_constants.dart';
import 'core/shared/network/supabase_service.dart';
import 'core/shared/ads/ads_service.dart';
import 'core/widgets/incoming_call_overlay.dart';
import 'l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  await Future.wait([
    _initHive(),
    _initSupabase(),
    _initAds(),
  ]);

  runApp(
    const ProviderScope(
      child: CallGuardApp(),
    ),
  );
}

Future<void> _initHive() async {
  try {
    await Hive.initFlutter();
    await Hive.openBox(AppConstants.cacheBoxName);
  } catch (e) {
    debugPrint('Hive init skipped: $e');
  }
}

Future<void> _initSupabase() async {
  try {
    await SupabaseService.initialize();
  } catch (e) {
    debugPrint('Supabase init skipped: $e');
  }
}

Future<void> _initAds() async {
  await AdsService.initialize(testMode: true);
}

class CallGuardApp extends ConsumerWidget {
  const CallGuardApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);
    final isDarkMode = ref.watch(isDarkModeProvider);
    final locale = ref.watch(localeProvider);

    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      routerConfig: router,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      builder: (context, child) {
        return Stack(
          children: [
            child!,
            const IncomingCallOverlay(),
          ],
        );
      },
    );
  }
}
