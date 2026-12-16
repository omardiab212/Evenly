import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/ui/HomeScreen/home_screen.dart';
import 'package:evently_app/ui/forget_password/forget_password.dart';
import 'package:evently_app/ui/login/login.dart';
import 'package:evently_app/ui/onBoarding/on_boarding_screen.dart';
import 'package:evently_app/ui/setup/set_up.dart';
import 'package:evently_app/ui/signup/sign_up.dart';
import 'package:evently_app/ui/splash/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/config/app_config.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  var theme = sharedPreferences.getBool("theme") ?? true
      ? ThemeMode.light
      : ThemeMode.dark;
  var locale = sharedPreferences.getString("locale") ?? "en";
  runApp(
    ChangeNotifierProvider(
      create: (context) => AppConfig(theme, locale),
      child: const eventlyApp(),
    ),
  );
}

class eventlyApp extends StatelessWidget {
  const eventlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppConfig>(
      builder: (context, provider, _) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: provider.lightAppMode,
        darkTheme: provider.darkAppMode,
        themeMode: provider.themeMode,
        localizationsDelegates: [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        locale: Locale(provider.locale),
        routes: {
          SplashScreen.routeName: (_) => SplashScreen(),
          SetUp.routeName: (_) => SetUp(),
          OnBoardingScreen.routeName: (_) => OnBoardingScreen(),
          Login.routeName: (_) => Login(),
          SignUp.routeName: (_) => SignUp(),
          ForgetPassword.routeName: (_) => ForgetPassword(),
          HomeScreen.routeName: (_) => HomeScreen(),
        },
        initialRoute: SplashScreen.routeName,
      ),
    );
  }
}
