import 'package:flutter/material.dart' show ChangeNotifier;

import '../../../../../core/service/auth_service.dart';

class LoginViewModel with ChangeNotifier {
  final AuthService _authService;

  LoginViewModel(this._authService);

  String _phoneNumber = '';
  String _countryCode = '+967'; // كود اليمن افتراضي
  LoginState _state = LoginState.initial;
  String _errorMessage = '';

  // Getters
  String get phoneNumber => _phoneNumber;
  String get countryCode => _countryCode;
  LoginState get state => _state;
  String get errorMessage => _errorMessage;
  bool get isButtonEnabled => _phoneNumber.length >= 9;
  String get fullPhoneNumber => '$_countryCode$_phoneNumber';

  // Setters
  void setPhoneNumber(String value) {
    _phoneNumber = value;
    notifyListeners();
  }

  void setCountryCode(String value) {
    _countryCode = value;
    notifyListeners();
  }

  // Methods
  Future<bool> login() async {
    if (!isButtonEnabled) {
      return false;
    }

    try {
      _state = LoginState.loading;
      notifyListeners();

      final result = await _authService.sendOtp(fullPhoneNumber);

      _state = LoginState.success;
      notifyListeners();
      return result;
    } catch (e) {
      _state = LoginState.error;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  void resetState() {
    _state = LoginState.initial;
    _errorMessage = '';
    notifyListeners();
  }
}

enum LoginState { initial, loading, success, error }
