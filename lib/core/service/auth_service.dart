import 'package:flutter/foundation.dart';

class AuthService {
  // محاكاة إرسال رمز التحقق
  Future<bool> sendOtp(String phoneNumber) async {
    // محاكاة الاتصال بالخادم
    debugPrint('إرسال OTP إلى: $phoneNumber');
    await Future.delayed(const Duration(seconds: 2));
    return true;
  }

  // محاكاة التحقق من رمز التأكيد
  Future<bool> verifyOtp(String phoneNumber, String otpCode) async {
    debugPrint('التحقق من OTP: $otpCode للرقم: $phoneNumber');
    await Future.delayed(const Duration(seconds: 2));

    // للتجربة: الرمز 123456 هو الصحيح دائمًا
    return otpCode == '123456';
  }
}
