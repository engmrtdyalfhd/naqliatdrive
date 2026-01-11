import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:naqliatdrive/presentation/resources/color_manager.dart'; // تحديث مسار الاستيراد

class PhoneTextField extends StatelessWidget {
  final TextEditingController controller;
  final Function(String) onPhoneChanged;
  final Function(String) onCountryChanged;

  const PhoneTextField({
    Key? key,
    required this.controller,
    required this.onPhoneChanged,
    required this.onCountryChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return IntlPhoneField(
      controller: controller,
      decoration: InputDecoration(
        hintText: '000 000 0000',
        border: InputBorder
            .none, // إزالة الحدود لأن الحاوية الخارجية تحتوي على حدود
        suffixIcon: controller.text.isNotEmpty
            ? IconButton(
                onPressed: () {
                  controller.clear();
                  onPhoneChanged('');
                },
                icon: const Icon(Icons.close, color: Colors.grey),
              )
            : null,
      ),
      initialCountryCode: 'YE',
      onChanged: (phone) {
        onPhoneChanged(phone.number);
        onCountryChanged(phone.countryCode);
      },
      dropdownIconPosition: IconPosition.trailing,
      flagsButtonPadding: const EdgeInsets.symmetric(horizontal: 8),
      showDropdownIcon: false,
      dropdownTextStyle: TextStyle(
        color: isDarkMode ? Colors.white : Colors.black,
      ),
      style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
    );
  }
}
