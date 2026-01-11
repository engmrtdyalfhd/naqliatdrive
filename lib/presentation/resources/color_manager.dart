// import 'package:flutter/material.dart';

// class ColorManager {
//   // الألوان الرئيسية من التطبيق الأصلي
//   static const Color primary = Colors.orange;
//   static const Color primaryDark = Color(0xFFE65100); // برتقالي داكن

//   // ألوان الخلفية
//   static const Color background = Colors.white;
//   static const Color backgroundDark = Colors.black;

//   // ألوان النص
//   static const Color textPrimary = Colors.black87;
//   static const Color textPrimaryDark = Colors.white;
//   static const Color textSecondary = Colors.grey;

//   // ألوان الأزرار
//   static const Color buttonEnabled = Colors.orange;
//   static const Color buttonDisabled = Colors.grey;
//   static const Color buttonText = Colors.black;

//   // تحويل لون إلى MaterialColor للاستخدام كلون أساسي
//   static MaterialColor createMaterialColor(Color color) {
//     List<double> strengths = <double>[.05, .1, .2, .3, .4, .5, .6, .7, .8, .9];
//     Map<int, Color> swatch = {};
//     final int r = color.red, g = color.green, b = color.blue;

//     for (var strength in strengths) {
//       final double ds = 0.5 - strength;
//       swatch[(strength * 1000).round()] = Color.fromRGBO(
//         r + ((ds < 0 ? r : (255 - r)) * ds).round(),
//         g + ((ds < 0 ? g : (255 - g)) * ds).round(),
//         b + ((ds < 0 ? b : (255 - b)) * ds).round(),
//         1,
//       );
//     }
//     return MaterialColor(color.value, swatch);
//   }
// }
// ملف: presentation/resources/color_manager.dart
import 'package:flutter/material.dart';

class ColorManager {
  // الألوان الرئيسية
  static const Color primary = Color(0xFF1976D2);
  static const Color lightPrimary = Color(0xFF42A5F5);
  static const Color darkPrimary = Color(0xFF0D47A1);
  static const Color accent = Color(0xFFFF9800);

  // ألوان الرمادي
  static const Color grey = Color(0xFF757575);
  static const Color grey1 = Color(0xFFBDBDBD);
  static const Color grey2 = Color(0xFFE0E0E0);
  static const Color lightGrey = Color(0xFFF5F5F5);
  static const Color darkGrey = Color(0xFF424242);

  // ألوان الحالة
  static const Color error = Color(0xFFE53935);
  static const Color success = Color(0xFF43A047);
  static const Color warning = Color(0xFFFBC02D);
  static const Color info = Color(0xFF039BE5);

  // ألوان الأزرار
  static const Color buttonEnabled = primary;
  static const Color buttonDisabled = grey1;
  static const Color buttonText = Colors.white;
}
