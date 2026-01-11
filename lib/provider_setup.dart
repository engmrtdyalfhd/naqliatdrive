import 'package:flutter/material.dart';
import 'package:naqliatdrive/core/service/auth_service.dart';
import 'package:naqliatdrive/core/service/theme_service.dart';
import 'package:naqliatdrive/presentation/screens/auth/login/login/login_viewmodel.dart';
import 'package:naqliatdrive/presentation/screens/auth/login/otp/otp_viewmodel.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:naqliat/presentation/screens/auth/login/login_viewmodel.dart';
// import 'package:naqliat/presentation/screens/auth/otp/otp_viewmodel.dart';
// import 'package:naqliat/presentation/screens/location_activation/location_activation_viewmodel.dart';
// import 'package:naqliat/presentation/screens/home/home_viewmodel.dart';
// import 'package:naqliat/presentation/screens/splash/splash_viewmodel.dart';

// مزود السمة
class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;

  ThemeProvider(ThemeService read);

  ThemeMode get themeMode => _themeMode;

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners();
  }

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;
    notifyListeners();
  }
}

// قائمة بجميع مزودي الحالة
List<SingleChildWidget> providers = [
  // مزودات الحالة
  // ChangeNotifierProvider(create: (_) => ThemeProvider()),
  // إضافة ThemeProvider بدون معامل إذا تم تعديل المنشئ ليكون اختيارياً
  ChangeNotifierProvider<ThemeProvider>(
    create: (context) => ThemeProvider(context.read()),
  ),

  // ViewModels
  // ChangeNotifierProvider(create: (_) => SplashViewModel()),
  ChangeNotifierProvider(
    create: (context) => LoginViewModel(context.read<AuthService>()),
  ),
  ChangeNotifierProvider(
    create: (context) => OtpViewModel(context.read<AuthService>()),
  ),
  // ChangeNotifierProvider(create: (_) => LoginViewModel()),
  // ChangeNotifierProvider(create: (_) => OtpViewModel()),
  // ChangeNotifierProvider(create: (_) => LocationActivationViewModel()),
  // ChangeNotifierProvider(create: (_) => HomeViewModel()),
];
