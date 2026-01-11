// import 'package:flutter/material.dart';
// import 'package:naqliatdrive/presentation/resources/color_manager.dart';
// // import 'package:naqliat/presentation/resources/color_manager.dart';

// class ThemeManager {
//   // سمة النهار: أبيض وبرتقالي
//   static ThemeData getLightTheme() {
//     return ThemeData(
//       brightness: Brightness.light,
//       primaryColor: ColorManager.primary,
//       primarySwatch: ColorManager.createMaterialColor(ColorManager.primary),
//       scaffoldBackgroundColor: ColorManager.background,
//       colorScheme: const ColorScheme.light(
//         primary: ColorManager.primary,
//         secondary: ColorManager.primary,
//         background: ColorManager.background,
//         surface: Colors.white,
//       ),
//       appBarTheme: const AppBarTheme(
//         backgroundColor: ColorManager.primary,
//         foregroundColor: Colors.white,
//         elevation: 0,
//       ),
//       textTheme: const TextTheme(
//         bodyLarge: TextStyle(color: ColorManager.textPrimary),
//         bodyMedium: TextStyle(color: ColorManager.textPrimary),
//       ),
//       inputDecorationTheme: InputDecorationTheme(
//         filled: true,
//         fillColor: ColorManager.background,
//         hintStyle: const TextStyle(color: Colors.grey),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8),
//           borderSide: BorderSide(color: Colors.grey[700]!),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8),
//           borderSide: const BorderSide(color: ColorManager.primary),
//         ),
//       ),
//       elevatedButtonTheme: ElevatedButtonThemeData(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: ColorManager.buttonEnabled,
//           foregroundColor: ColorManager.buttonText,
//           disabledBackgroundColor: ColorManager.buttonDisabled,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//           minimumSize: const Size(double.infinity, 50),
//         ),
//       ),
//     );
//   }

//   // سمة الليل: أسود وبرتقالي
//   static ThemeData getDarkTheme() {
//     return ThemeData(
//       brightness: Brightness.dark,
//       primaryColor: ColorManager.primary,
//       primarySwatch: ColorManager.createMaterialColor(ColorManager.primary),
//       scaffoldBackgroundColor: ColorManager.backgroundDark,
//       colorScheme: ColorScheme.dark(
//         primary: ColorManager.primary,
//         secondary: ColorManager.primary,
//         background: ColorManager.backgroundDark,
//         surface: Colors.grey[900]!,
//       ),
//       appBarTheme: AppBarTheme(
//         backgroundColor: Colors.grey[900],
//         foregroundColor: ColorManager.primary,
//         elevation: 0,
//       ),
//       textTheme: const TextTheme(
//         bodyLarge: TextStyle(color: ColorManager.textPrimaryDark),
//         bodyMedium: TextStyle(color: ColorManager.textPrimaryDark),
//       ),
//       inputDecorationTheme: InputDecorationTheme(
//         filled: true,
//         fillColor: ColorManager.backgroundDark,
//         hintStyle: const TextStyle(color: Colors.grey),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8),
//           borderSide: BorderSide(color: Colors.grey[700]!),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8),
//           borderSide: const BorderSide(color: ColorManager.primary),
//         ),
//       ),
//       elevatedButtonTheme: ElevatedButtonThemeData(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: ColorManager.buttonEnabled,
//           foregroundColor: ColorManager.buttonText,
//           disabledBackgroundColor: ColorManager.buttonDisabled,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//           minimumSize: const Size(double.infinity, 50),
//         ),
//       ),
//     );
//   }
// }
// ملف: presentation/resources/theme_manager.dart
// ملف: presentation/resources/theme_manager.dart
import 'package:flutter/material.dart';
import 'package:naqliatdrive/presentation/resources/color_manager.dart';
import 'package:naqliatdrive/presentation/resources/font_manager.dart';
import 'package:naqliatdrive/presentation/resources/styles_manager.dart';
import 'package:naqliatdrive/presentation/resources/values_manager.dart';

ThemeData getApplicationTheme({required bool isDark}) {
  return ThemeData(
    // الألوان الرئيسية
    primaryColor: ColorManager.primary,
    primaryColorLight: isDark
        ? ColorManager.darkPrimary
        : ColorManager.lightPrimary,
    primaryColorDark: isDark ? ColorManager.darkPrimary : ColorManager.primary,
    disabledColor: ColorManager.grey1,

    // لون الخلفية
    scaffoldBackgroundColor: isDark ? Colors.grey[900] : Colors.white,

    // لون الكارد - تم إصلاح النوع هنا
    // cardTheme: CardTheme(
    //   color: isDark ? Colors.grey[800] : Colors.white,
    //   shadowColor: isDark ? Colors.grey[700] : Colors.grey.shade300,
    //   elevation: 4,
    // ),
    // بدلاً من إنشاء كائن CardTheme مباشرة، نستخدم ThemeData.cardTheme
    // cardTheme: CardTheme(
    //   color: isDark ? Colors.grey[800] : Colors.white,
    //   shadowColor: isDark ? Colors.grey[700] : Colors.grey.shade300,
    //   elevation: 4,
    // ),

    // سمة AppBar
    appBarTheme: AppBarTheme(
      centerTitle: true,
      color: isDark ? Colors.grey[900] : Colors.white,
      elevation: 0,
      iconTheme: IconThemeData(color: isDark ? Colors.white : Colors.black),
      titleTextStyle: getRegularStyle(
        isDark: isDark, // تم إضافة معامل isDark
        fontSize: FontSize.s16,
      ),
    ),

    // سمة النص
    textTheme: TextTheme(
      displayLarge: getBoldStyle(
        isDark: isDark, // تم إضافة معامل isDark
        fontSize: FontSize.s20,
      ),
      headlineLarge: getSemiBoldStyle(
        isDark: isDark, // تم إضافة معامل isDark
        fontSize: FontSize.s18,
      ),
      titleMedium: getMediumStyle(
        isDark: isDark, // تم إضافة معامل isDark
        fontSize: FontSize.s16,
      ),
      bodyLarge: getRegularStyle(
        isDark: isDark, // تم إضافة معامل isDark
      ),
      bodySmall: getRegularStyle(
        isDark: isDark, // تم إضافة معامل isDark
        fontSize: FontSize.s12,
      ),
    ),

    // سمة الأزرار
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        textStyle: getRegularStyle(
          isDark: false,
          fontSize: FontSize.s16,
        ), // تم إضافة معامل isDark
        backgroundColor: ColorManager.primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSize.s8),
        ),
      ),
    ),

    // سمة أزرار النص
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        textStyle: getRegularStyle(isDark: isDark, fontSize: FontSize.s16),
        foregroundColor: ColorManager.primary,
      ),
    ),

    // سمة حقول الإدخال
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.all(AppPadding.p8),
      hintStyle: getRegularStyle(
        isDark: isDark, // تم إضافة معامل isDark
      ),
      labelStyle: getMediumStyle(
        isDark: isDark, // تم إضافة معامل isDark
        fontSize: FontSize.s14,
      ),
      errorStyle: getRegularStyle(isDark: isDark).copyWith(color: Colors.red),
      fillColor: isDark ? Colors.grey[800] : Colors.white,
      filled: true,

      // تم تصحيح المشكلة في BorderSide حيث كانت هناك مشكلة في القيم الثابتة
      border: OutlineInputBorder(
        borderSide: BorderSide(
          color: isDark ? Colors.grey.shade600 : Colors.grey.shade300,
          width: AppSize.s1_5,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(AppSize.s8)),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: isDark ? Colors.grey.shade600 : Colors.grey.shade300,
          width: AppSize.s1_5,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(AppSize.s8)),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: ColorManager.primary,
          width: AppSize.s1_5,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(AppSize.s8)),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.red, width: AppSize.s1_5),
        borderRadius: const BorderRadius.all(Radius.circular(AppSize.s8)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.redAccent, width: AppSize.s1_5),
        borderRadius: const BorderRadius.all(Radius.circular(AppSize.s8)),
      ),
    ),

    // الوضع
    brightness: isDark ? Brightness.dark : Brightness.light,
  );
}
