import 'package:get_it/get_it.dart';
// import 'package:naqliat/core/services/auth_service.dart';
// ignore: depend_on_referenced_packages
// import 'package:naqliat/core/services/theme_service.dart';
import 'package:naqliatdrive/core/service/auth_service.dart';
import 'package:naqliatdrive/core/service/theme_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // الخدمات (Services)
  sl.registerLazySingleton<ThemeService>(() => ThemeService());
  sl.registerLazySingleton<AuthService>(() => AuthService());

  // مكتبات خارجية (External)
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => AuthService());
  sl.registerLazySingleton(() => ThemeService());

  // // ViewModels
  // sl.registerFactory(() => LoginViewModel(sl<AuthService>()));
  // sl.registerFactory(() => OtpViewModel(sl<AuthService>()));
}


// في LoginViewModel
// استخدم LoginViewModel(GetIt.I<AuthService>()) بدلاً من الاعتماد على Provider