import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:naqliatdrive/presentation/resources/color_manager.dart';
import 'package:naqliatdrive/presentation/screens/auth/login/otp/otp_viewmodel.dart';
import 'package:provider/provider.dart';

import '../../../../../app/app_routes.dart';
import '../../../../resources/string_manager.dart';
import '../../../../resources/styles_manager.dart';
import '../../../../widgets/custom_button.dart';

class OtpScreen extends StatefulWidget {
  final String phoneNumber;

  const OtpScreen({Key? key, required this.phoneNumber}) : super(key: key);

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  // قائمة من Controllers لحقول OTP
  final List<TextEditingController> _otpControllers = List.generate(
    6,
    (index) => TextEditingController(),
  );

  // قائمة من FocusNodes للتنقل بين الحقول
  final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());

  @override
  void initState() {
    super.initState();
    // تهيئة ViewModel بالرقم المستلم
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<OtpViewModel>().init(widget.phoneNumber);
    });
  }

  @override
  void dispose() {
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<OtpViewModel>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // استدعاء الدوال من خلال الدوال الموجودة في styles_manager.dart
    final headlineStyle = getHeadlineStyle(isDark: isDark);
    final titleStyle = getTitleStyle(isDark: isDark);
    final bodyStyle = getBodyStyle(isDark: isDark);

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.otpVerification),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              // أيقونة التحقق
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: ColorManager.primary.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.verified_user_outlined,
                  size: 50,
                  color: ColorManager.primary,
                ),
              ),

              const SizedBox(height: 32),

              // عنوان الصفحة
              Text(
                AppStrings.otpVerification,
                style: headlineStyle, // استخدام المتغير هنا
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 12),

              // رسالة توضيحية
              Text(
                AppStrings.otpDescription,
                style: bodyStyle, // استخدام المتغير هنا
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 8),

              // رقم الهاتف
              Text(
                widget.phoneNumber,
                style: titleStyle, // استخدام المتغير هنا
                textDirection: TextDirection.ltr,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 40),

              // حقول OTP
              Directionality(
                textDirection: TextDirection.ltr,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(6, (index) {
                    return _buildOtpField(index, viewModel, isDark);
                  }),
                ),
              ),

              const SizedBox(height: 32),

              // المؤقت وإعادة الإرسال
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    AppStrings.didntReceiveCode,
                    style: bodyStyle, // استخدام المتغير هنا
                  ),
                  const SizedBox(width: 8),
                  viewModel.canResend
                      ? GestureDetector(
                          onTap: () => viewModel.resendOtp(),
                          child: Text(
                            AppStrings.resendCode,
                            style: TextStyle(
                              color: ColorManager.primary,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        )
                      : Text(
                          '${viewModel.secondsRemaining}s',
                          style: TextStyle(
                            color: ColorManager.primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                ],
              ),

              const SizedBox(height: 40),

              // زر التحقق
              CustomButton(
                text: AppStrings.confirm,
                isLoading: viewModel.state == OtpState.loading,
                onPressed: viewModel.isOtpComplete
                    ? () async {
                        final isVerified = await viewModel.verifyOtp();

                        if (isVerified && mounted) {
                          Navigator.pushReplacementNamed(
                            context,
                            Routes.locationActivationRoute,
                          );
                        } else if (mounted) {
                          _showErrorSnackbar(context, viewModel.errorMessage);
                        }
                      }
                    : null,
              ),

              const SizedBox(height: 24),

              // زر تغيير رقم الهاتف
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  AppStrings.changePhoneNumber ??
                      "تغيير رقم الهاتف", // إضافة قيمة افتراضية
                  style: TextStyle(
                    color: isDark ? Colors.grey[400] : Colors.grey[600],
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // بناء حقل OTP واحد
  Widget _buildOtpField(int index, OtpViewModel viewModel, bool isDark) {
    return Container(
      width: 50,
      height: 60,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2A2A3E) : Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _focusNodes[index].hasFocus
              ? ColorManager.primary
              : Colors.transparent,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: _otpControllers[index],
        focusNode: _focusNodes[index],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: isDark ? Colors.white : Colors.black,
        ),
        decoration: const InputDecoration(
          counterText: '',
          border: InputBorder.none,
        ),
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        onChanged: (value) {
          if (value.isNotEmpty) {
            // تخزين القيمة في ViewModel
            viewModel.setOtpDigit(index, value);

            // الانتقال للحقل التالي
            if (index < 5) {
              FocusScope.of(context).requestFocus(_focusNodes[index + 1]);
            } else {
              FocusScope.of(context).unfocus();
            }
          } else if (index > 0) {
            // تخزين قيمة فارغة وعند الحذف
            viewModel.setOtpDigit(index, '');

            // الرجوع للحقل السابق
            FocusScope.of(context).requestFocus(_focusNodes[index - 1]);
          }
        },
      ),
    );
  }

  void _showErrorSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
