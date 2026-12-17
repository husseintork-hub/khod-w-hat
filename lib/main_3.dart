
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'theme/app_theme.dart';
import 'services/theme_service.dart';
import 'screens/auth/phone_auth_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/ads/add_ad_screen.dart';
import 'screens/chat/chat_list_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'firebase_options.dart';
void main() async { WidgetsFlutterBinding.ensureInitialized(); await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform); runApp(ChangeNotifierProvider(create: (_)=>ThemeService(), child: const KhodWHatApp())); }
class KhodWHatApp extends StatelessWidget { const KhodWHatApp({super.key});
  @override Widget build(BuildContext context) { final theme = context.watch<ThemeService>(); return MaterialApp(title:'خذ وهات', debugShowCheckedModeBanner:false, locale: const Locale('ar'), supportedLocales: const [Locale('ar'), Locale('en')], localizationsDelegates: const [GlobalMaterialLocalizations.delegate, GlobalWidgetsLocalizations.delegate, GlobalCupertinoLocalizations.delegate], theme: AppTheme.light, darkTheme: AppTheme.dark, themeMode: theme.mode, home: const PhoneAuthScreen(), routes: {'/home':(_)=>const HomeScreen(), '/add-ad':(_)=>const AddAdScreen(), '/chats':(_)=>const ChatListScreen(), '/profile':(_)=>const ProfileScreen()}); }
}
