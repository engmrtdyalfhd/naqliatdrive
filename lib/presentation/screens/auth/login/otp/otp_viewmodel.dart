import 'dart:async';
import 'package:flutter/foundation.dart';
// import 'package:naqliat/core/services/auth_service.dart';

import '../../../../../core/service/auth_service.dart';

enum OtpState { initial, loading, success, error, timerRunning, timerEnded }

class OtpViewModel with ChangeNotifier {
  final AuthService _authService;

  OtpViewModel(this._authService);

  String _phoneNumber = '';
  List<String> _otpDigits = List.filled(6, '');
  OtpState _state = OtpState.initial;
  String _errorMessage = '';
  int _secondsRemaining = 60;
  Timer? _timer;

  // Getters
  String get phoneNumber => _phoneNumber;
  List<String> get otpDigits => _otpDigits;
  OtpState get state => _state;
  String get errorMessage => _errorMessage;
  int get secondsRemaining => _secondsRemaining;
  String get otpCode => _otpDigits.join();
  bool get isOtpComplete => !_otpDigits.contains('');
  bool get canResend => _state == OtpState.timerEnded;

  // Initialize
  void init(String phone) {
    _phoneNumber = phone;
    _startTimer();
  }

  // Setters
  void setOtpDigit(int index, String value) {
    if (index >= 0 && index < _otpDigits.length) {
      _otpDigits[index] = value;
      notifyListeners();
    }
  }

  // Timer
  void _startTimer() {
    _state = OtpState.timerRunning;
    _secondsRemaining = 60;
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        _secondsRemaining--;
        notifyListeners();
      } else {
        _state = OtpState.timerEnded;
        timer.cancel();
        notifyListeners();
      }
    });
  }

  // Methods
  Future<bool> verifyOtp() async {
    if (!isOtpComplete) {
      _errorMessage = 'الرجاء إدخال الرمز كاملاً';
      _state = OtpState.error;
      notifyListeners();
      return false;
    }

    try {
      _state = OtpState.loading;
      notifyListeners();

      final result = await _authService.verifyOtp(_phoneNumber, otpCode);

      if (result) {
        _state = OtpState.success;
      } else {
        _errorMessage = 'رمز التحقق غير صحيح';
        _state = OtpState.error;
      }

      notifyListeners();
      return result;
    } catch (e) {
      _errorMessage = e.toString();
      _state = OtpState.error;
      notifyListeners();
      return false;
    }
  }

  Future<void> resendOtp() async {
    try {
      await _authService.sendOtp(_phoneNumber);
      _startTimer();
    } catch (e) {
      _errorMessage = e.toString();
      _state = OtpState.error;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
