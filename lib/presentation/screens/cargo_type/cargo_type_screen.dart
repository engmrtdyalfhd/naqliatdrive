// ملف جديد: lib/presentation/screens/cargo_type/cargo_type_screen.dart

import 'package:flutter/material.dart';
import 'package:naqliatdrive/app/app_routes.dart';
import 'package:naqliatdrive/presentation/resources/color_manager.dart';
// import 'package:naqliatdrive/app/app_router.dart';

class CargoTypeScreen extends StatelessWidget {
  final String vehicleType;
  final int maxWeight;

  const CargoTypeScreen({
    Key? key,
    required this.vehicleType,
    required this.maxWeight,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("نوع الحمل"),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // عنوان "اختر نوع الحمولة"
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
            child: Text(
              "اختر نوع الحمولة",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
              textAlign: TextAlign.right,
            ),
          ),

          // قائمة أنواع الحمولة
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildCargoTypeItem(context, "جوانب عالية"),
                _buildCargoTypeItem(context, "جوانب العادي"),
                _buildCargoTypeItem(context, "سيارة"),
                _buildCargoTypeItem(context, "سطحة"),
                _buildCargoTypeItem(context, "برادة"),
                _buildCargoTypeItem(context, "ثلاجة"),
                _buildCargoTypeItem(context, "لودر"),
                _buildCargoTypeItem(context, "مقطورة حاوية"),
                _buildCargoTypeItem(context, "صهريج"),
                _buildCargoTypeItem(context, "حاوية"),
              ],
            ),
          ),
        ],
      ),
      backgroundColor: Colors.white70,
      //  Colors.grey[50],
    );
  }

  // بناء عنصر نوع الحمولة
  Widget _buildCargoTypeItem(BuildContext context, String title) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: Colors.grey[300]!),
      ),
      child: InkWell(
        onTap: () => _onCargoTypeSelected(context, title),
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  // // معالجة اختيار نوع الحمولة
  // void _onCargoTypeSelected(BuildContext context, String cargoType) {
  //   // انتقال إلى صفحة التفاصيل مع بيانات السيارة والحمولة
  //   Navigator.pushNamed(
  //     context,
  //     Routes.shipmentDetailsRoute,
  //     arguments: {
  //       'vehicleType': vehicleType,
  //       'maxWeight': maxWeight,
  //       'cargoType': cargoType,
  //     },
  //   );
  // }

  // تعديل دالة _onCargoTypeSelected في CargoTypeScreen

  void _onCargoTypeSelected(BuildContext context, String cargoType) {
    // إذا كان نوع الحمولة هو "حاوية"، انتقل إلى صفحة اختيار حجم الحاوية

    Navigator.pushNamed(
      context,
      Routes.containerSizeRoute,
      arguments: {
        'vehicleType': vehicleType,
        'maxWeight': maxWeight,
        'cargoType': cargoType,
      },
    );

    // لباقي أنواع الحمولة، انتقل مباشرة إلى صفحة التفاصيل
    // Navigator.pushNamed(
    //   context,
    //   Routes.shipmentDetailsRoute,
    //   arguments: {
    //     'vehicleType': vehicleType,
    //     'maxWeight': maxWeight,
    //     'cargoType': cargoType,
    //   },
    // );
  }
}
