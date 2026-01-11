import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// خدمة تتعامل مع حفظ واسترجاع إعدادات السمة
class ThemeService {
  /// المفتاح المستخدم لحفظ الوضع المظلم في SharedPreferences
  static const String _themeKey = 'isDarkMode';

  /// يتحقق ما إذا كان المستخدم يفضل الوضع المظلم
  /// يعود `true` إذا كان الوضع المظلم مفعلاً، وإلا يعود `false`
  Future<bool> isDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    // إذا لم يتم تخزين قيمة، فإنه يعود إلى الافتراضي وهو `false` (الوضع الفاتح)
    return prefs.getBool(_themeKey) ?? false;
  }

  /// يحفظ تفضيل المستخدم للوضع المظلم
  /// @param value `true` للوضع المظلم، `false` للوضع الفاتح
  Future<void> setDarkMode(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, value);
  }

  /// يتحقق من سمة الجهاز ويعيد الوضع المناسب
  /// يستخدم للتهيئة الأولية للتطبيق
  Future<ThemeMode> getThemeMode() async {
    final isDark = await isDarkMode();
    return isDark ? ThemeMode.dark : ThemeMode.light;
  }

  /// يبدل الوضع الحالي ويحفظ التفضيل الجديد
  /// يعود `true` إذا كان الوضع الجديد هو المظلم، وإلا يعود `false`
  Future<bool> toggleTheme() async {
    final isDark = await isDarkMode();
    await setDarkMode(!isDark);
    return !isDark;
  }
}
