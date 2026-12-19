import 'package:flutter/material.dart';
import 'package:zi_core/zi_core_io.dart';
import 'package:zi_core_store/zi_core_store.dart';

import 'app_store/store_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Core + brand overrides + environment
  ziCoreInit(beta: true);
  ZiColors.override(
    ZiColorOverrides(
      primary: const Color(0xFFF97316),
      // secondary: const Color(0xFF55FFFF),
      // tertiary: const Color(0xFF55FF55),
    ),
  );
  AppConfig.environment = ZiEnvironment.development;

  // 2. Store initialization
  await ZiStore.init(
    const ZiStoreConfig(
      androidPackageId: 'com.genico.bounce',
      developerId: 'Genico', // for "More Apps"
      enableLocalStorage: true,
      autoTrackLifecycle: true,
      allowRotation: false, // start locked to portrait
      // enableDebug: true,
      ads: ZiAdsConfig(
        androidBannerId: 'ca-app-pub-3940256099942544/6300978111', // test banner
        androidInterstitialId: 'ca-app-pub-3940256099942544/1033173712', // test interstitial
        androidOpenId: 'ca-app-pub-3940256099942544/1852886787', // test app open
        androidRewardedId: 'ca-app-pub-3940256099942544/5218716816', // test rewarded
        enabled: true
      ),
      // useTestAds: true, // for AdMob test ads
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ZiToKit zi_6',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: ZiColors.primary),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: ZiColors.primary,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: ThemeMode.system,
      // Keep ZiSplashScreen() as the entry point; route/navigate to StoreHomeScreen()
      // once splash/boot completes (or swap to StoreHomeScreen() for store-only testing).
      // home: ZiSplashScreen(),
      home: StoreHomeScreen(),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:zi_core/zi_core_io.dart';

// import 'app_shell/app_shell_io.dart';

// void main() {
//   ziCoreInit(beta: true);
//   ZiColors.override(
//     ZiColorOverrides(
//       primary: const Color(0xFFF97316),
//       // secondary: const Color(0xFF55FFFF),
//       // tertiary: const Color(0xFF55FF55),
//     ),
//   );
//   AppConfig.environment = ZiEnvironment.production;
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'ZiToKit zi_6',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: ZiColors.primary),
//       ),
//       // home: const MyHomePage(title: 'Flutter Demo Home Page'),
//       home: ZiSplashScreen(),
//     );
//   }
// }
