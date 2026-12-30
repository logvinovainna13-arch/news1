import 'package:flutter/material.dart';
import 'package:news1/core/di/service_locator.dart';
import 'package:news1/core/storage/app_prefs_service.dart';
import 'package:news1/feature/auth/ui/page/login_page.dart';
import 'package:news1/feature/onboarding/ui/page/onboarding_page.dart';
import 'package:news1/news/ui/page/main_navigation_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupServiceLocator();

  final prefs = await SharedPreferences.getInstance();
  final appPrefs = AppPrefsService(prefs);
  if (!getIt.isRegistered<AppPrefsService>()) {
    getIt.registerSingleton<AppPrefsService>(appPrefs);
  }

  runApp(MyApp(startPage: _resolveStartPage(appPrefs)));
}

Widget _resolveStartPage(AppPrefsService prefs) {
  if (!prefs.isOnboardingCompleted) {
    return const OnboardingPage();
  }
  if (prefs.isAuthorized) {
    return const MainNavigationPage();
  }
  return const LoginPage();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.startPage});

  final Widget startPage;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: startPage,
    );
  }
}
