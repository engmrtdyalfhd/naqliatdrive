// ملف جديد: lib/app/app_wrapper.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:naqliatdrive/app/app.dart';
import 'package:naqliatdrive/presentation/theme/theme_provider.dart';

class AppWrapper extends StatelessWidget {
  const AppWrapper({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // هنا نحصل على ThemeProvider باستخدام context.watch
    // هذا آمن لأن AppWrapper داخل MultiProvider
    final themeProvider = Provider.of<ThemeProvider>(context);

    // نمرر themeProvider إلى NaqliatApp
    return NaqliatApp();
  }
}
