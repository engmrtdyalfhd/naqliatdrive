// import 'package:flutter/material.dart';
// // import 'package:naqliat/presentation/resources/color_manager.dart';

// // أساليب النصوص المختلفة

// // أسلوب العنوان الرئيسي
// TextStyle getHeadlineStyle({bool isDark = false}) {
//   return TextStyle(
//     fontSize: 28,
//     fontWeight: FontWeight.bold,
//     color: isDark ? Colors.white : Colors.black,
//     fontFamily: 'Cairo',
//   );
// }

// // أسلوب العنوان
// TextStyle getTitleStyle({bool isDark = false}) {
//   return TextStyle(
//     fontSize: 20,
//     fontWeight: FontWeight.bold,
//     color: isDark ? Colors.white : Colors.black,
//     fontFamily: 'Cairo',
//   );
// }

// // أسلوب النص الرئيسي
// TextStyle getBodyStyle({bool isDark = false}) {
//   return TextStyle(
//     fontSize: 16,
//     color: isDark ? Colors.white : Colors.black87,
//     fontFamily: 'Cairo',
//   );
// }

// // أسلوب النص العادي
// TextStyle getRegularStyle({bool isDark = false}) {
//   return TextStyle(
//     fontSize: 14,
//     color: isDark ? Colors.white70 : Colors.black54,
//     fontFamily: 'Cairo',
//   );
// }

// // أسلوب عنوان AppBar
// TextStyle getAppBarTitleStyle({bool isDark = false}) {
//   return TextStyle(
//     fontSize: 20,
//     fontWeight: FontWeight.bold,
//     color: Colors.white,
//     fontFamily: 'Cairo',
//   );
// }

// // أسلوب زر
// TextStyle getButtonStyle() {
//   return const TextStyle(
//     fontSize: 16,
//     fontWeight: FontWeight.bold,
//     color: Colors.white,
//     fontFamily: 'Cairo',
//   );
// }

// // أسلوب الخطأ
// TextStyle getErrorStyle() {
//   return const TextStyle(fontSize: 14, color: Colors.red, fontFamily: 'Cairo');
// }
// ملف: presentation/resources/styles_manager.dart

import 'package:flutter/material.dart';
import 'package:naqliatdrive/presentation/resources/font_manager.dart';

// الأساليب العامة للنصوص
TextStyle _getTextStyle({
  required double fontSize,
  required FontWeight fontWeight,
  required Color color,
  required String fontFamily,
}) {
  return TextStyle(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
    fontFamily: fontFamily,
  );
}

// أسلوب النص الخفيف
TextStyle getLightStyle({
  double fontSize = FontSize.s14,
  required Color color,
  String fontFamily = FontConstants.fontFamily,
}) {
  return _getTextStyle(
    fontSize: fontSize,
    fontWeight: FontWeightManager.light,
    color: color,
    fontFamily: fontFamily,
  );
}

// أسلوب النص العادي
TextStyle getRegularStyle({
  double fontSize = FontSize.s14,
  required bool isDark,
  String fontFamily = FontConstants.fontFamily,
}) {
  return _getTextStyle(
    fontSize: fontSize,
    fontWeight: FontWeightManager.regular,
    color: isDark ? Colors.white : Colors.black,
    fontFamily: fontFamily,
  );
}

// أسلوب النص المتوسط
TextStyle getMediumStyle({
  double fontSize = FontSize.s14,
  required bool isDark,
  String fontFamily = FontConstants.fontFamily,
}) {
  return _getTextStyle(
    fontSize: fontSize,
    fontWeight: FontWeightManager.medium,
    color: isDark ? Colors.white : Colors.black,
    fontFamily: fontFamily,
  );
}

// أسلوب النص شبه الغامق
TextStyle getSemiBoldStyle({
  double fontSize = FontSize.s14,
  required bool isDark,
  String fontFamily = FontConstants.fontFamily,
}) {
  return _getTextStyle(
    fontSize: fontSize,
    fontWeight: FontWeightManager.semiBold,
    color: isDark ? Colors.white : Colors.black,
    fontFamily: fontFamily,
  );
}

// أسلوب النص الغامق
TextStyle getBoldStyle({
  double fontSize = FontSize.s14,
  required bool isDark,
  String fontFamily = FontConstants.fontFamily,
}) {
  return _getTextStyle(
    fontSize: fontSize,
    fontWeight: FontWeightManager.bold,
    color: isDark ? Colors.white : Colors.black,
    fontFamily: fontFamily,
  );
}

// أساليب العناوين
TextStyle getHeadlineStyle({required bool isDark}) {
  return getBoldStyle(fontSize: FontSize.s20, isDark: isDark);
}

// أساليب العناوين الفرعية
TextStyle getTitleStyle({required bool isDark}) {
  return getSemiBoldStyle(fontSize: FontSize.s18, isDark: isDark);
}

// أساليب المحتوى
TextStyle getBodyStyle({required bool isDark}) {
  return getRegularStyle(fontSize: FontSize.s16, isDark: isDark);
}
