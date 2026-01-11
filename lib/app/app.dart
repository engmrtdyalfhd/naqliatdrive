// import 'package:flutter/material.dart';
// import 'package:naqliatdrive/app/app_routes.dart';
// import 'package:naqliatdrive/core/service/theme_service.dart';
// // import 'package:naqliatdrive/provider_setup.dart';
// import 'package:provider/provider.dart';
// // import 'package:naqliat/app/app_router.dart';
// // import 'package:naqliat/presentation/resources/color_manager.dart';
// // import 'package:naqliat/presentation/resources/styles_manager.dart';
// // import 'package:naqliat/presentation/resources/string_manager.dart';
// // import 'package:naqliat/provider_setup.dart';

// import '../presentation/resources/color_manager.dart';
// import '../presentation/resources/string_manager.dart';
// import '../presentation/resources/styles_manager.dart'; // تأكد من استيراد ThemeProvider

// class NaqliatApp extends StatelessWidget {
//   const NaqliatApp({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: AppStrings.appName,
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         primarySwatch: ColorManager.createMaterialColor(ColorManager.primary),
//         scaffoldBackgroundColor: ColorManager.background,
//         appBarTheme: AppBarTheme(
//           backgroundColor: ColorManager.primary,
//           elevation: 0,
//           centerTitle: true,
//           titleTextStyle: getAppBarTitleStyle(),
//         ),
//         fontFamily: 'Cairo',
//         textTheme: TextTheme(
//           headlineLarge: getHeadlineStyle(),
//           headlineMedium: getTitleStyle(),
//           bodyLarge: getBodyStyle(),
//           bodyMedium: getRegularStyle(),
//         ),
//       ),
//       darkTheme: ThemeData(
//         brightness: Brightness.dark,
//         primarySwatch: ColorManager.createMaterialColor(
//           ColorManager.primaryDark,
//         ),
//         scaffoldBackgroundColor: ColorManager.backgroundDark,
//         appBarTheme: AppBarTheme(
//           backgroundColor: ColorManager.primaryDark,
//           elevation: 0,
//           centerTitle: true,
//           titleTextStyle: getAppBarTitleStyle(isDark: true),
//         ),
//         fontFamily: 'Cairo',
//         textTheme: TextTheme(
//           headlineLarge: getHeadlineStyle(isDark: true),
//           headlineMedium: getTitleStyle(isDark: true),
//           bodyLarge: getBodyStyle(isDark: true),
//           bodyMedium: getRegularStyle(isDark: true),
//         ),
//       ),
//       themeMode: context.watch<ThemeProvider>().themeMode,
//       onGenerateRoute: AppRouter.onGenerateRoute,
//       initialRoute: Routes.splashRoute,
//       locale: const Locale('ar'),
//       builder: (context, child) {
//         return Directionality(textDirection: TextDirection.rtl, child: child!);
//       },
//     );
//   }
// }

// // في ملف app.dart أو ملف منفصل
// class ThemeProvider with ChangeNotifier {
//   final ThemeService _themeService;
//   ThemeMode _themeMode = ThemeMode.light;

//   ThemeProvider(this._themeService) {
//     _loadThemePreference();
//   }

//   ThemeMode get themeMode => _themeMode;
//   bool get isDarkMode => _themeMode == ThemeMode.dark;

//   Future<void> _loadThemePreference() async {
//     final isDark = await _themeService.isDarkMode();
//     _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
//     notifyListeners();
//   }

//   void toggleTheme() {
//     _themeMode = _themeMode == ThemeMode.light
//         ? ThemeMode.dark
//         : ThemeMode.light;
//     _themeService.setDarkMode(_themeMode == ThemeMode.dark);
//     notifyListeners();
//   }
// }
// ملف: lib/app/app.dart
// ملف: lib/app/app.dart
// ملف: lib/app/app.dart
// ملف: lib/app/app.dart

// تعديل ملف: lib/app/app.dart

import 'package:flutter/material.dart';
import 'package:naqliatdrive/app/app_routes.dart';
import 'package:naqliatdrive/presentation/resources/string_manager.dart';
import 'package:provider/provider.dart';
// import 'package:naqliatdrive/app/app_router.dart';
import 'package:naqliatdrive/presentation/resources/theme_manager.dart';
import 'package:naqliatdrive/presentation/theme/theme_provider.dart';
// import 'package:naqliatdrive/presentation/resources/strings_manager.dart';
// إزالة استيراد LocationActivationViewModel

class NaqliatApp extends StatelessWidget {
  const NaqliatApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        // إزالة LocationActivationViewModel من هنا
      ],
      child: _NaqliatAppCore(),
    );
  }
}

// باقي الكود كما هو...

// تطبيق داخلي يستخدم Provider
class _NaqliatAppCore extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // الحصول على حالة السمة باستخدام Consumer
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: AppStrings.appName,
          debugShowCheckedModeBanner: false,
          // تطبيق السمة المناسبة
          theme: getApplicationTheme(isDark: false),
          darkTheme: getApplicationTheme(isDark: true),
          themeMode: themeProvider.themeMode,
          // إعداد نظام التوجيه
          initialRoute: Routes.splashRoute,
          onGenerateRoute: RouteGenerator.getRoute,
        );
      },
    );
  }
}
