import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:zi_core/zi_core_io.dart';
import 'package:zi_core_store/zi_core_store.dart';

import 'z_shell/z_shell_io.dart';

SystemUiOverlayStyle _overlayFor(Brightness brightness) {
  final isDark = brightness == Brightness.dark;
  return SystemUiOverlayStyle(
    statusBarColor: Colors.black38,
    systemNavigationBarColor: Colors.black38,
    systemNavigationBarDividerColor: Colors.transparent,
    statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
    statusBarBrightness: brightness, // iOS: opposite of content brightness
    systemNavigationBarIconBrightness: isDark
        ? Brightness.light
        : Brightness.dark,
    systemStatusBarContrastEnforced: false,
    systemNavigationBarContrastEnforced: false,
  );
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Core + brand overrides + environment
  ziCoreInit(beta: true);
  ZiColors.override(ZiColorOverrides(primary: const Color(0xFFF97316)));
  AppConfig.environment = ZiEnvironment.development;

  // 2. Store initialization
  await ZiStore.init(
    const ZiStoreConfig(
      androidPackageId: 'com.genico.bounce',
      developerId: 'Genico',
      enableLocalStorage: true,
      autoTrackLifecycle: true,
      allowRotation: false,
      preferredOrientations: [DeviceOrientation.portraitUp],
      ads: ZiAdsConfig(
        androidBannerId: 'ca-app-pub-3940256099942544/6300978111',
        androidInterstitialId: 'ca-app-pub-3940256099942544/1033173712',
        androidOpenId: 'ca-app-pub-3940256099942544/1852886787',
        androidRewardedId: 'ca-app-pub-3940256099942544/5218716816',
        enabled: true,
      ),
      auth: ZiAuthConfig(
        enabled: true,
        googleClientId: '1234567890-abcdefg.apps.googleusercontent.com',
        googleServerClientId: '1234567890-abcdefg.apps.googleusercontent.com',
      ),
    ),
  );

  // 3. Edge-to-edge overlay after init + overrides
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(_overlayFor(Brightness.light));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  ThemeData _buildTheme(Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: ZiColors.primary,
      brightness: brightness,
    );
    final overlay = _overlayFor(brightness);

    return ThemeData(
      colorScheme: scheme,
      useMaterial3: true,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: overlay,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ZiToKit',
      debugShowCheckedModeBanner: false,
      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),
      themeMode: ThemeMode.system,
      builder: (context, child) {
        final brightness = Theme.of(context).brightness;
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: _overlayFor(brightness),
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: ZiSplashScreen(),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:zi_core/zi_core_io.dart';
// import 'package:zi_core_store/zi_core_store.dart';

// import 'z_shell/z_shell_io.dart';

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   // 1. Core + brand overrides + environment
//   ziCoreInit(beta: true);
//   ZiColors.override(
//     ZiColorOverrides(
//       primary: const Color(0xFFF97316),
//       // secondary: const Color(0xFF55FFFF),
//       // tertiary: const Color(0xFF55FF55),
//     ),
//   );
//   AppConfig.environment = ZiEnvironment.development;

//   // 2. Store initialization
//   await ZiStore.init(
//     const ZiStoreConfig(
//       androidPackageId: 'com.genico.bounce',
//       developerId: 'Genico', // for "More Apps"
//       enableLocalStorage: true,
//       autoTrackLifecycle: true,
//       allowRotation: false, // locked to portrait
//       // enableDebug: true,
//       ads: ZiAdsConfig(
//         androidBannerId:
//             'ca-app-pub-3940256099942544/6300978111', // test banner
//         androidInterstitialId:
//             'ca-app-pub-3940256099942544/1033173712', // test interstitial
//         androidOpenId:
//             'ca-app-pub-3940256099942544/1852886787', // test app open
//         androidRewardedId:
//             'ca-app-pub-3940256099942544/5218716816', // test rewarded
//         enabled: true,
//       ),
//       // useTestAds: true, // for AdMob test ads
//       // Auth
//       auth: ZiAuthConfig(
//         enabled: true,
//         googleClientId: '1234567890-abcdefg.apps.googleusercontent.com',
//         googleServerClientId: '1234567890-abcdefg.apps.googleusercontent.com',
//       ),
//     ),
//   );

//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'ZiToKit zi_6',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: ZiColors.primary),
//         useMaterial3: true,
//       ),
//       darkTheme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: ZiColors.primary,
//           brightness: Brightness.dark,
//         ),
//         useMaterial3: true,
//       ),
//       themeMode: ThemeMode.system,
//       home: ZiSplashScreen(),
//       // home: AdsScreen(),
//       // home: StoreHomeScreen(),
//     );
//   }
// }
