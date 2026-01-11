import 'package:flutter/material.dart';

import 'package:naqliatdrive/presentation/resources/color_manager.dart';
import 'package:naqliatdrive/presentation/screens/auth/login/login/login_viewmodel.dart';
import 'package:naqliatdrive/presentation/widgets/phone_text_field.dart';
import 'package:provider/provider.dart';

import '../../../../../app/app_routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final phoneController = TextEditingController();

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<LoginViewModel>();
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 60),

              // الشعار
              Center(
                child: Image.asset(
                  "assets/images/Lgosasgq.png",
                  width: 200,
                  height: 200,
                ),
              ),
              const SizedBox(height: 15),

              // نص الترحيب
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'مرحبًا بك في ',
                      style: TextStyle(
                        color: isDarkMode ? Colors.white : Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    TextSpan(
                      text: 'ساس للنقليات!',
                      style: TextStyle(
                        color: ColorManager.primary,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              // نص إدخال رقم الهاتف
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'أدخل رقم الهاتف المحمول',
                  style: TextStyle(
                    color: isDarkMode ? Colors.white : Colors.black,
                    fontSize: 16,
                  ),
                ),
              ),
              const SizedBox(height: 15),

              // حقل إدخال رقم الهاتف - استخدام المكون المخصص
              Directionality(
                // استخدام LTR للتأكد من ظهور كود الدولة على اليسار في التطبيقات العربية
                textDirection: TextDirection.ltr,
                child: Container(
                  decoration: BoxDecoration(
                    // border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: PhoneTextField(
                    controller: phoneController,
                    onPhoneChanged: (phoneNumber) {
                      viewModel.setPhoneNumber(phoneNumber);
                    },
                    onCountryChanged: (countryCode) {
                      viewModel.setCountryCode('+$countryCode');
                    },
                  ),
                ),
              ),

              const Spacer(),

              // زر المتابعة
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: viewModel.isButtonEnabled
                      ? () async {
                          final success = await viewModel.login();
                          if (success && mounted) {
                            Navigator.pushNamed(
                              context,
                              Routes.otpRoute,
                              arguments: viewModel.fullPhoneNumber,
                            );
                          }
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorManager.buttonEnabled,
                    disabledBackgroundColor: ColorManager.buttonDisabled,
                    foregroundColor: ColorManager.buttonText,
                  ),
                  child: viewModel.state == LoginState.loading
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            color: Colors.black,
                            strokeWidth: 2,
                          ),
                        )
                      : const Text('متابعة', style: TextStyle(fontSize: 16)),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
