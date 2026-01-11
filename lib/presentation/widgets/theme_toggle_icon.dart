// ملف: lib/presentation/widgets/theme_toggle_icon.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:naqliatdrive/presentation/theme/theme_provider.dart';

class ThemeToggleIcon extends StatelessWidget {
  const ThemeToggleIcon({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        final isDark = themeProvider.isDarkMode;

        return IconButton(
          icon: Icon(
            isDark ? Icons.wb_sunny_outlined : Icons.nightlight_round,
            color: isDark ? Colors.amber : Colors.indigo,
          ),
          tooltip: isDark ? 'تفعيل الوضع النهاري' : 'تفعيل الوضع الليلي',
          onPressed: () {
            themeProvider.toggleTheme();
          },
        );
      },
    );
  }
}
