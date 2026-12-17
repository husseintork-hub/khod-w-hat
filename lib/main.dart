
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'theme/app_theme.dart';
import 'screens/auth/phone_auth_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/ads/add_ad_screen.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const KhodWHatApp());
}
class KhodWHatApp extends StatefulWidget { const KhodWHatApp({super.key}); @override State<KhodWHatApp> createState() => _KhodWHatAppState(); }
class _KhodWHatAppState extends State<KhodWHatApp> {
  bool _dark = false;
  @override Widget build(BuildContext context) {
    return MaterialApp(
      title: 'خذ وهات', debugShowCheckedModeBanner: false,
      locale: const Locale('ar'), supportedLocales: const [Locale('ar'), Locale('en')],
      localizationsDelegates: const [GlobalMaterialLocalizations.delegate, GlobalWidgetsLocalizations.delegate, GlobalCupertinoLocalizations.delegate],
      theme: AppTheme.light, darkTheme: AppTheme.dark, themeMode: _dark ? ThemeMode.dark : ThemeMode.light,
      home: const PhoneAuthScreen(),
      routes: {'/home': (_) => const HomeScreen(), '/add-ad': (_) => const AddAdScreen()},
    );
  }
}
