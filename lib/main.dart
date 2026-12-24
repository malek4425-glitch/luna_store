import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'pages/splash_screen.dart';
import 'providers/user_provider.dart';
import 'providers/product_provider.dart';
import 'providers/store_provider.dart';
import 'providers/settings_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => UserProvider()),
          ChangeNotifierProvider(create: (_) => ProductProvider()),
          ChangeNotifierProvider(create: (_) => StoreProvider()),
          ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ],
        child: const LunaStore(),
      ),
    ),
  );
}

class LunaStore extends StatelessWidget {
  const LunaStore({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();

    return MaterialApp(
      title: 'Luna Store',
      debugShowCheckedModeBanner: false,

      themeMode: settings.themeMode,

      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFEDE6FF),
        primaryColor: const Color(0xFF8B5CF6),
      ),

      darkTheme: ThemeData.dark(),

      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,

      home: const SplashScreen(),
    );
  }
}
