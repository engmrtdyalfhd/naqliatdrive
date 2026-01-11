// import 'package:flutter/material.dart';
// // import 'package:naqliat/presentation/screens/auth/login/login_screen.dart';
// // import 'package:naqliat/presentation/screens/auth/otp/otp_screen.dart';
// // import 'package:naqliat/presentation/screens/home/home_screen.dart';
// // import 'package:naqliat/presentation/screens/location_activation/location_activation_screen.dart';
// // import 'package:naqliat/presentation/screens/splash/splash_screen.dart';
// import 'package:naqliatdrive/presentation/screens/auth/login/login_screen.dart';
// import 'package:naqliatdrive/presentation/screens/auth/login/otp/otp_screen.dart';

// class Routes {
//   static const String splashRoute = "/";
//   static const String loginRoute = "/login";
//   static const String otpRoute = "/otp";
//   static const String locationActivationRoute = "/location";
//   static const String homeRoute = "/home";
// }

// class AppRouter {
//   static Route<dynamic> onGenerateRoute(RouteSettings settings) {
//     switch (settings.name) {
//       case Routes.splashRoute:
//       return MaterialPageRoute(builder: (_) => const SplashScreen());

//       case Routes.loginRoute:
//         return MaterialPageRoute(builder: (_) => const LoginScreen());

//       case Routes.otpRoute:
//         final phoneNumber = settings.arguments as String;
//         return MaterialPageRoute(
//           builder: (_) => OtpScreen(phoneNumber: phoneNumber),
//         );

//       // case Routes.locationActivationRoute:
//       //   return MaterialPageRoute(builder: (_) => const LocationActivationScreen());

//       // case Routes.homeRoute:
//       //   return MaterialPageRoute(builder: (_) => const HomeScreen());

//       default:
//         return MaterialPageRoute(
//           builder: (_) => Scaffold(
//             body: Center(child: Text("لا يوجد مسار محدد: ${settings.name}")),
//           ),
//         );
//     }
//   }
// }
// ملف: lib/app/app_router.dart
// ملف: lib/app/app_router.dart

import 'package:flutter/material.dart';
import 'package:naqliatdrive/presentation/screens/auth/login/otp/otp_screen.dart';
import 'package:naqliatdrive/presentation/screens/cargo_type/cargo_type_screen.dart';
import 'package:naqliatdrive/presentation/screens/container_size/container_size_screen.dart';
import 'package:naqliatdrive/presentation/screens/shipment/shipment_screen.dart';
import 'package:naqliatdrive/presentation/screens/shipment_details/shipment_details_screen.dart';
import 'package:naqliatdrive/presentation/screens/shipment_search/shipment_search_screen.dart';
import 'package:naqliatdrive/presentation/screens/splash/splash_screen.dart';
import 'package:naqliatdrive/presentation/screens/auth/login/login/login_screen.dart';
// import 'package:naqliatdrive/presentation/screens/auth/otp/otp_screen.dart';
import 'package:naqliatdrive/presentation/screens/home/home_screen.dart';
import 'package:naqliatdrive/presentation/screens/location_activation/location_activation_screen.dart';
import 'package:naqliatdrive/presentation/screens/vehicle_type/vehicle_type_screen.dart';

class Routes {
  // ثوابت المسارات
  static const String splashRoute = "/";
  static const String loginRoute = "/login";
  static const String otpRoute = "/otp";
  static const String homeRoute = "/home";
  static const String locationActivationRoute = "/location-activation";
  static const String shipmentRoute = "/shipment";

  // إضافة مسار جديد
  static const String shipmentSearchRoute = "/shipment-search";
  static const String vehicleTypeRoute = "/vehicle-type";

  static const String cargoTypeRoute = "/cargo-type";
  static const String shipmentDetailsRoute = "/shipment-details";
  static const String containerSizeRoute = "/container-size";

  // المسارات الأخرى...
}

// المسارات الأخرى...

// المسارات الأخرى
class RouteGenerator {
  static Route<dynamic> getRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.splashRoute:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case Routes.loginRoute:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case Routes.otpRoute:
        final phoneNumber = settings.arguments as String?;
        return MaterialPageRoute(
          builder: (_) => OtpScreen(phoneNumber: phoneNumber ?? ""),
        );
      case Routes.vehicleTypeRoute:
        return MaterialPageRoute(builder: (_) => const VehicleTypeScreen());
      case Routes.homeRoute:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      case Routes.shipmentRoute:
        return MaterialPageRoute(builder: (_) => ShipmentScreen());

      case Routes.shipmentSearchRoute:
        return MaterialPageRoute(builder: (_) => const ShipmentSearchScreen());
      case Routes.locationActivationRoute:
        return MaterialPageRoute(
          builder: (_) => const LocationActivationScreen(),
        );

      // معالجة مسار صفحة نوع الحمولة
      case Routes.cargoTypeRoute:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => CargoTypeScreen(
            vehicleType: args['vehicleType'],
            maxWeight: args['maxWeight'],
          ),
        );

      // معالجة مسار صفحة تفاصيل الشحنة

      case Routes.containerSizeRoute:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => ContainerSizeScreen(
            vehicleType: args['vehicleType'],
            maxWeight: args['maxWeight'],
            cargoType: args['cargoType'],
          ),
        );

      // تعديل معالجة مسار صفحة تفاصيل الشحنة
      case Routes.shipmentDetailsRoute:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => ShipmentDetailsScreen(
            vehicleType: args['vehicleType'],
            maxWeight: args['maxWeight'],
            cargoType: args['cargoType'],
            containerSize:
                args['containerSize'], // قد تكون هذه القيمة null لأنواع الحمولات الأخرى
          ),
        );

      default:
        return unDefinedRoute();
    }
  }

  static Route<dynamic> unDefinedRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text("لا يوجد مسار!")),
        body: const Center(child: Text("لا يوجد مسار!")),
      ),
    );
  }
}
