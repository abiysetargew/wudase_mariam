// lib/main.dart
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Your existing project imports
import 'package:wudase_mariam/providers/theme_provider.dart';
import 'package:wudase_mariam/screens/main_scaffold.dart';
import 'package:wudase_mariam/screens/settings_screen.dart';
import 'package:wudase_mariam/services/notification_service.dart';

Future<void> main() async {
  // Ensure Flutter is ready before doing anything.
  WidgetsFlutterBinding.ensureInitialized();

  // --- PLUGIN INITIALIZATION ---

  // 1. Initialize Supabase.
  await Supabase.initialize(
    url: 'https://etwxgkgscjsskvcxuexe.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImV0d3hna2dzY2pzc2t2Y3h1ZXhlIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjAzNDExNDcsImV4cCI6MjA3NTkxNzE0N30.Bq0yrtb5nsJkK8grXF3hWDqQdaGebxNe8TgzeNnCtS8',
  );

  // 2. Conditionally initialize Mobile Ads (not on web).
  if (!kIsWeb) {
    await MobileAds.instance.initialize();
  }

  // 3. Initialize Notification Service.
  await NotificationService.init();

  // 4. Run the app with Riverpod Scope.
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

// This widget remains unchanged. It is correct.
class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppTheme currentTheme = ref.watch(appThemeProvider);
    final double appFontSize = ref.watch(fontSizeProvider);

    final Brightness systemBrightness = MediaQuery.platformBrightnessOf(context);
    final ThemeMode themeMode;
    switch (currentTheme) {
      case AppTheme.light:
        themeMode = ThemeMode.light;
        break;
      case AppTheme.dark:
      case AppTheme.grey:
        themeMode = ThemeMode.dark;
        break;
      case AppTheme.system:
        themeMode = systemBrightness == Brightness.dark ? ThemeMode.dark : ThemeMode.light;
        break;
    }

    return MaterialApp(
      title: 'Wudase Mariam',
      debugShowCheckedModeBanner: false,
      theme: _buildGoldLightTheme(appFontSize),
      darkTheme: currentTheme == AppTheme.grey
          ? _buildGreyTheme(appFontSize)
          : _buildGoldDarkTheme(appFontSize),
      themeMode: themeMode,
      home: const MainScaffold(),
    );
  }
}

// All theme data functions below remain unchanged. They are correct.

TextTheme _buildTextTheme(TextTheme base, double fontSize) {
  return base.copyWith(
    displayLarge: base.displayLarge?.copyWith(fontSize: fontSize * 1.5),
    displayMedium: base.displayMedium?.copyWith(fontSize: fontSize * 1.4),
    displaySmall: base.displaySmall?.copyWith(fontSize: fontSize * 1.3),
    headlineLarge: base.headlineLarge?.copyWith(fontSize: fontSize * 1.25),
    headlineMedium: base.headlineMedium?.copyWith(fontSize: fontSize * 1.2),
    headlineSmall: base.headlineSmall?.copyWith(fontSize: fontSize * 1.15),
    titleLarge: base.titleLarge?.copyWith(fontSize: fontSize * 1.1),
    titleMedium: base.titleMedium?.copyWith(fontSize: fontSize),
    titleSmall: base.titleSmall?.copyWith(fontSize: fontSize * 0.9),
    bodyLarge: base.bodyLarge?.copyWith(fontSize: fontSize),
    bodyMedium: base.bodyMedium?.copyWith(fontSize: fontSize * 0.9),
    bodySmall: base.bodySmall?.copyWith(fontSize: fontSize * 0.8),
    labelLarge: base.labelLarge?.copyWith(fontSize: fontSize),
    labelMedium: base.labelMedium?.copyWith(fontSize: fontSize * 0.9),
    labelSmall: base.labelSmall?.copyWith(fontSize: fontSize * 0.8),
  );
}

ThemeData _buildGoldLightTheme(double fontSize) {
  const goldColor = Color(0xFFB38B29);
  final base = ThemeData.light();
  return base.copyWith(
    primaryColor: goldColor,
    scaffoldBackgroundColor: const Color(0xFFFDFBF5),
    textTheme: _buildTextTheme(base.textTheme, fontSize),
    colorScheme: ColorScheme.fromSeed(
      seedColor: goldColor,
      brightness: Brightness.light,
      primary: goldColor,
      secondary: const Color(0xFFC9A22F),
      surface: Colors.white,
      background: const Color(0xFFFDFBF5),
      onPrimary: Colors.white,
      onSurface: const Color(0xFF332A1A),
    ),
    appBarTheme: base.appBarTheme.copyWith(
      backgroundColor: Colors.transparent,
      elevation: 0,
      foregroundColor: const Color(0xFF332A1A),
    ),
    useMaterial3: true,
  );
}

ThemeData _buildGoldDarkTheme(double fontSize) {
  const goldColor = Color(0xFFB38B29);
  final base = ThemeData.dark();
  return base.copyWith(
    primaryColor: goldColor,
    textTheme: _buildTextTheme(base.textTheme, fontSize),
    colorScheme: base.colorScheme.copyWith(
      primary: goldColor,
      secondary: const Color(0xFFC9A22F),
      surface: const Color(0xFF1E1E1E),
      background: const Color(0xFF121212),
      onPrimary: Colors.white,
      onSurface: const Color(0xFFEAEAEA),
      onBackground: const Color(0xFFEAEAEA),
    ),
    appBarTheme: base.appBarTheme.copyWith(
      backgroundColor: Colors.transparent,
      elevation: 0,
    ),
    useMaterial3: true,
  );
}

ThemeData _buildGreyTheme(double fontSize) {
  final base = ThemeData.dark();
  return base.copyWith(
    primaryColor: Colors.blueGrey,
    textTheme: _buildTextTheme(base.textTheme, fontSize),
    colorScheme: base.colorScheme.copyWith(
      primary: Colors.blueGrey[300]!,
      secondary: Colors.tealAccent,
      surface: const Color(0xFF37474F),
      background: const Color(0xFF263238),
      onPrimary: Colors.black,
      onSurface: const Color(0xFFECEFF1),
      onBackground: const Color(0xFFECEFF1),
    ),
    appBarTheme: base.appBarTheme.copyWith(
      backgroundColor: Colors.transparent,
      elevation: 0,
    ),
    useMaterial3: true,
  );
}
