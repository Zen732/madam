import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import 'app_theme.dart';
import 'core/services/detection_storage_service.dart';
import 'core/services/firebase_bridge.dart';
import 'core/services/firebase_storage_service.dart';
import 'ui/splash/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await FirebaseBridge.instance.initialize(enableAnonymousSignIn: false);
  await FirebaseStorageService.instance.initialize();
  // Load saved detection records
  await DetectionStorageService.instance.loadRecords();

  runApp(const MyApp());
}

/// Root application widget with theme support.
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  /// Global key to access app state for theme toggling.
  static final GlobalKey<_MyAppState> appKey = GlobalKey<_MyAppState>();

  @override
  State<MyApp> createState() => _MyAppState();

  /// Toggle between light and dark theme.
  static void toggleTheme(BuildContext context) {
    final state = context.findAncestorStateOfType<_MyAppState>();
    state?.toggleTheme();
  }

  /// Check if dark mode is enabled.
  static bool isDarkMode(BuildContext context) {
    final state = context.findAncestorStateOfType<_MyAppState>();
    return state?._isDarkMode ?? false;
  }
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;

  void toggleTheme() {
    setState(() => _isDarkMode = !_isDarkMode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Farm Animals Identifier',
      theme: _isDarkMode ? AppTheme.dark() : AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return Material(
          child: Theme(
            data: Theme.of(context).copyWith(
              pageTransitionsTheme: const PageTransitionsTheme(
                builders: {
                  TargetPlatform.android: CupertinoPageTransitionsBuilder(),
                  TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
                },
              ),
            ),
            child: child!,
          ),
        );
      },
    );
  }
}
