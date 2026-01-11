import 'package:flutter/material.dart';
import 'package:naqliatdrive/app/app.dart';

import 'package:naqliatdrive/core/service/auth_service.dart';
import 'package:naqliatdrive/core/service/theme_service.dart' show ThemeService;
// import 'package:naqliatdrive/core/services/auth_service.dart';
// import 'package:naqliatdrive/core/services/theme_service.dart';
import 'package:naqliatdrive/presentation/screens/auth/login/login/login_viewmodel.dart';
import 'package:naqliatdrive/presentation/screens/auth/login/otp/otp_viewmodel.dart';
import 'package:naqliatdrive/provider_setup.dart';
// import 'package:naqliatdrive/presentation/screens/auth/otp/otp_viewmodel.dart';
// import 'package:naqliatdrive/presentation/screens/home/home_viewmodel.dart';
// import 'package:naqliatdrive/presentation/screens/location_activation/location_activation_viewmodel.dart';
// import 'package:naqliatdrive/presentation/screens/splash/splash_viewmodel.dart';
// import 'package:naqliatdrive/provider_setup.dart' hide ThemeProvider;
import 'package:provider/provider.dart';
import 'package:flutter_web_plugins/url_strategy.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // تعيين استراتيجية URL للويب (بدون علامة # في الروابط)
  setUrlStrategy(PathUrlStrategy());

  runApp(
    MultiProvider(
      providers: [
        // إضافة ThemeProvider مع المعامل المطلوب (سياق التطبيق)
        ChangeNotifierProvider<ThemeProvider>(
          create: (context) => ThemeProvider(context as ThemeService),
        ),
        // الخدمات (Services) - يجب أن تكون مسجلة أولاً
        Provider<AuthService>(create: (_) => AuthService()),
        Provider<ThemeService>(create: (_) => ThemeService()),

        // مزودات الحالة (StateProviders)
        ChangeNotifierProvider<ThemeProvider>(
          create: (context) => ThemeProvider(context.read<ThemeService>()),
        ),

        // ViewModels - تأكد من أن LoginViewModel يحصل على AuthService من المزود
        // ChangeNotifierProvider<SplashViewModel>(
        //   create: (_) => SplashViewModel(),
        // ),
        ChangeNotifierProvider<LoginViewModel>(
          create: (context) => LoginViewModel(context.read<AuthService>()),
        ),
        ChangeNotifierProvider<OtpViewModel>(
          create: (context) => OtpViewModel(context.read<AuthService>()),
        ),
        // ChangeNotifierProvider<LocationActivationViewModel>(
        //   create: (_) => LocationActivationViewModel(),
        // ),
        // ChangeNotifierProvider<HomeViewModel>(
        //   create: (_) => HomeViewModel(),
        // ),
      ],
      child: NaqliatApp(),
    ),
  );
}
