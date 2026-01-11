// // import 'package:flutter/material.dart';
// // import 'package:permission_handler/permission_handler.dart';
// // import 'package:geolocator/geolocator.dart';

// // class LocationActivationViewModel with ChangeNotifier {
// //   bool _isLoading = false;
// //   bool _isPermissionGranted = false;
// //   bool _isPermissionDenied = false;

// //   // Getters
// //   bool get isLoading => _isLoading;
// //   bool get isPermissionGranted => _isPermissionGranted;
// //   bool get isPermissionDenied => _isPermissionDenied;

// //   // التحقق من حالة إذن الموقع
// //   Future<void> checkLocationPermission() async {
// //     _isLoading = true;
// //     notifyListeners();

// //     final status = await Permission.location.status;
// //     _isPermissionGranted = status.isGranted;
// //     _isPermissionDenied = status.isPermanentlyDenied;

// //     _isLoading = false;
// //     notifyListeners();
// //   }

// //   // طلب إذن الوصول للموقع
// //   Future<bool> requestLocationPermission() async {
// //     _isLoading = true;
// //     notifyListeners();

// //     bool granted = false;

// //     try {
// //       final status = await Permission.location.request();

// //       if (status.isGranted) {
// //         // محاولة تشغيل خدمة الموقع إذا كانت متوقفة
// //         await Geolocator.getCurrentPosition();
// //         _isPermissionGranted = true;
// //         _isPermissionDenied = false;
// //         granted = true;
// //       } else if (status.isPermanentlyDenied) {
// //         _isPermissionDenied = true;
// //       }
// //     } catch (e) {
// //       debugPrint('خطأ في طلب إذن الموقع: $e');
// //     }

// //     _isLoading = false;
// //     notifyListeners();
// //     return granted;
// //   }

// //   // فتح إعدادات التطبيق
// //   Future<void> openAppSettings() async {
// //     await openAppSettings();
// //   }
// // }
// // ملف جديد: lib/presentation/screens/location_activation/location_activation_viewmodel.dart

// import 'package:flutter/material.dart';

// class LocationActivationViewModel with ChangeNotifier {
//   bool _isLocationEnabled = false;
//   bool _isLoading = false;

//   bool get isLocationEnabled => _isLocationEnabled;
//   bool get isLoading => _isLoading;

//   // التحقق من حالة الموقع
//   Future<void> checkLocationStatus() async {
//     _isLoading = true;
//     notifyListeners();

//     // هنا يمكنك إضافة منطق فعلي للتحقق من حالة الموقع
//     // مثل استخدام مكتبة geolocator أو permission_handler
//     await Future.delayed(const Duration(seconds: 1)); // محاكاة تأخير الشبكة

//     _isLocationEnabled = false; // افتراضياً غير مُفعّل
//     _isLoading = false;
//     notifyListeners();
//   }

//   // تفعيل الموقع
//   Future<bool> enableLocation() async {
//     _isLoading = true;
//     notifyListeners();

//     // هنا يمكنك إضافة منطق فعلي لطلب صلاحيات الموقع
//     await Future.delayed(const Duration(seconds: 2)); // محاكاة تأخير الشبكة

//     // افتراضياً نعتبر أن التفعيل نجح
//     _isLocationEnabled = true;
//     _isLoading = false;
//     notifyListeners();

//     return _isLocationEnabled;
//   }

//   // التخطي وعدم تفعيل الموقع
//   void skipLocationActivation() {
//     _isLocationEnabled = false;
//     notifyListeners();
//   }
// }
