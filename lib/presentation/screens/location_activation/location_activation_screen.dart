// // تعديل ملف: lib/presentation/screens/location_activation/location_activation_screen.dart

// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// // import 'package:naqliatdrive/app/app_router.dart';
// import 'package:naqliatdrive/presentation/resources/color_manager.dart';
// import 'package:naqliatdrive/presentation/widgets/theme_toggle_icon.dart';
// import 'package:naqliatdrive/presentation/screens/location_activation/location_activation_viewmodel.dart';

// import '../../../app/app_routes.dart';

// class LocationActivationScreen extends StatefulWidget {
//   const LocationActivationScreen({Key? key}) : super(key: key);

//   @override
//   State<LocationActivationScreen> createState() =>
//       _LocationActivationScreenState();
// }

// class _LocationActivationScreenState extends State<LocationActivationScreen> {
//   @override
//   void initState() {
//     super.initState();
//     // استدعاء فحص حالة الموقع عند بدء الشاشة
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Provider.of<LocationActivationViewModel>(
//         context,
//         listen: false,
//       ).checkLocationStatus();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isDarkMode = Theme.of(context).brightness == Brightness.dark;

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("تفعيل الموقع"),
//         centerTitle: true,
//         actions: const [ThemeToggleIcon(), SizedBox(width: 8)],
//       ),
//       body: Consumer<LocationActivationViewModel>(
//         builder: (context, viewModel, child) {
//           // عرض مؤشر التحميل إذا كانت العملية قيد التنفيذ
//           if (viewModel.isLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           return Center(
//             child: Padding(
//               padding: const EdgeInsets.all(20.0),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   // أيقونة الموقع
//                   Icon(
//                     viewModel.isLocationEnabled
//                         ? Icons.location_on
//                         : Icons.location_off,
//                     size: 80,
//                     color: viewModel.isLocationEnabled
//                         ? Colors.green
//                         : ColorManager.primary,
//                   ),
//                   const SizedBox(height: 30),

//                   // نص العنوان
//                   Text(
//                     viewModel.isLocationEnabled
//                         ? "تم تفعيل الموقع"
//                         : "تفعيل خدمة الموقع",
//                     style: TextStyle(
//                       fontSize: 24,
//                       fontWeight: FontWeight.bold,
//                       color: isDarkMode ? Colors.white : Colors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 20),

//                   // نص الشرح
//                   Text(
//                     "يحتاج التطبيق إلى تفعيل خدمة تحديد الموقع للعمل بشكل صحيح والوصول إلى العملاء.",
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: isDarkMode ? Colors.grey[300] : Colors.grey[700],
//                     ),
//                   ),
//                   const SizedBox(height: 50),

//                   // زر التفعيل أو المتابعة
//                   if (!viewModel.isLocationEnabled)
//                     SizedBox(
//                       width: double.infinity,
//                       height: 50,
//                       child: ElevatedButton(
//                         onPressed: () async {
//                           bool success = await viewModel.enableLocation();
//                           if (success && mounted) {
//                             Navigator.pushReplacementNamed(
//                               context,
//                               Routes.homeRoute,
//                             );
//                           }
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: ColorManager.primary,
//                           foregroundColor: Colors.white,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                         ),
//                         child: const Text(
//                           "تفعيل الموقع",
//                           style: TextStyle(fontSize: 16),
//                         ),
//                       ),
//                     ),

//                   if (viewModel.isLocationEnabled)
//                     SizedBox(
//                       width: double.infinity,
//                       height: 50,
//                       child: ElevatedButton(
//                         onPressed: () {
//                           Navigator.pushReplacementNamed(
//                             context,
//                             Routes.homeRoute,
//                           );
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.green,
//                           foregroundColor: Colors.white,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                         ),
//                         child: const Text(
//                           "متابعة",
//                           style: TextStyle(fontSize: 16),
//                         ),
//                       ),
//                     ),

//                   const SizedBox(height: 20),

//                   // زر التخطي
//                   if (!viewModel.isLocationEnabled)
//                     TextButton(
//                       onPressed: () {
//                         viewModel.skipLocationActivation();
//                         Navigator.pushReplacementNamed(
//                           context,
//                           Routes.homeRoute,
//                         );
//                       },
//                       child: const Text("تخطي", style: TextStyle(fontSize: 16)),
//                     ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
// ملف: lib/presentation/screens/location_activation/location_activation_screen.dart

import 'package:flutter/material.dart';
// import 'package:naqliatdrive/app/app_router.dart';
import 'package:naqliatdrive/app/app_routes.dart';
import 'package:naqliatdrive/presentation/resources/color_manager.dart';
import 'package:naqliatdrive/presentation/widgets/theme_toggle_icon.dart';

class LocationActivationScreen extends StatefulWidget {
  const LocationActivationScreen({Key? key}) : super(key: key);

  @override
  State<LocationActivationScreen> createState() =>
      _LocationActivationScreenState();
}

class _LocationActivationScreenState extends State<LocationActivationScreen> {
  bool _isLoading = false;
  bool _isLocationEnabled = false;

  @override
  void initState() {
    super.initState();
    _checkLocationStatus();
  }

  // التحقق من حالة الموقع
  Future<void> _checkLocationStatus() async {
    setState(() {
      _isLoading = true;
    });

    // هنا يمكنك إضافة منطق فعلي للتحقق من حالة الموقع
    // مثلاً استخدام مكتبة geolocator
    await Future.delayed(
      const Duration(milliseconds: 1000),
    ); // محاكاة تأخير الشبكة

    setState(() {
      _isLocationEnabled = false; // افتراضياً غير مُفعّل
      _isLoading = false;
    });
  }

  // تفعيل الموقع
  Future<void> _enableLocation() async {
    setState(() {
      _isLoading = true;
    });

    // هنا يمكنك إضافة منطق فعلي لطلب صلاحيات الموقع
    await Future.delayed(
      const Duration(milliseconds: 1500),
    ); // محاكاة تأخير الشبكة

    setState(() {
      _isLocationEnabled = true;
      _isLoading = false;
    });

    // الانتقال للشاشة الرئيسية بعد التفعيل
    if (mounted) {
      Navigator.pushReplacementNamed(context, Routes.homeRoute);
    }
  }

  // التخطي بدون تفعيل
  void _skipLocationActivation() {
    setState(() {
      _isLocationEnabled = false;
    });
    Navigator.pushReplacementNamed(context, Routes.vehicleTypeRoute);
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("تفعيل الموقع"),
        centerTitle: true,
        actions: const [ThemeToggleIcon(), SizedBox(width: 8)],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // أيقونة الموقع
                    Icon(
                      _isLocationEnabled
                          ? Icons.location_on
                          : Icons.location_off,
                      size: 80,
                      color: _isLocationEnabled
                          ? Colors.green
                          : ColorManager.primary,
                    ),
                    const SizedBox(height: 30),

                    // نص العنوان
                    Text(
                      _isLocationEnabled
                          ? "تم تفعيل الموقع"
                          : "تفعيل خدمة الموقع",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: isDarkMode ? Colors.white : Colors.black,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // نص الشرح
                    Text(
                      "يحتاج التطبيق إلى تفعيل خدمة تحديد الموقع للعمل بشكل صحيح والوصول إلى العملاء.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: isDarkMode ? Colors.grey[300] : Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 50),

                    // زر التفعيل أو المتابعة
                    if (!_isLocationEnabled)
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: _enableLocation,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ColorManager.primary,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            "تأكيد", // تم تغيير النص إلى "تأكيد" كما طلبت
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      ),

                    if (_isLocationEnabled)
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushReplacementNamed(
                              context,
                              Routes.vehicleTypeRoute,
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            "متابعة",
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      ),

                    const SizedBox(height: 20),

                    // زر التخطي
                    if (!_isLocationEnabled)
                      TextButton(
                        onPressed: _skipLocationActivation,
                        child: const Text(
                          "تخطي",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                  ],
                ),
              ),
            ),
    );
  }
}
