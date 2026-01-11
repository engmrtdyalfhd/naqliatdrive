// ملف جديد: lib/presentation/screens/container_size/container_size_screen.dart

import 'package:flutter/material.dart';

import '../../../app/app_routes.dart';

class ContainerSizeScreen extends StatelessWidget {
  final String vehicleType;
  final int maxWeight;
  final String cargoType;

  const ContainerSizeScreen({
    Key? key,
    required this.vehicleType,
    required this.maxWeight,
    required this.cargoType,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("حاوية المحمل"),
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
          // عنوان "اختر حاوية المحمل"
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
            child: Text(
              "اختر حاوية المحمّل",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
              textAlign: TextAlign.right,
            ),
          ),

          // قائمة أحجام الحاويات
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildContainerSizeItem(context, "٢٠م"),
                _buildContainerSizeItem(context, "٣٠-٤٠م"),
                _buildContainerSizeItem(context, "٥٠-٧٠م"),
              ],
            ),
          ),
        ],
      ),
      backgroundColor: Colors.grey[50],
    );
  }

  // بناء عنصر حجم الحاوية
  Widget _buildContainerSizeItem(BuildContext context, String size) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: Colors.grey[300]!),
      ),
      child: InkWell(
        onTap: () => _onContainerSizeSelected(context, size),
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Text(
            size,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  // معالجة اختيار حجم الحاوية
  void _onContainerSizeSelected(BuildContext context, String containerSize) {
    // انتقال إلى صفحة التفاصيل مع بيانات السيارة والحمولة وحجم الحاوية
    Navigator.pushNamed(
      context,
      Routes.shipmentDetailsRoute,
      arguments: {
        'vehicleType': vehicleType,
        'maxWeight': maxWeight,
        'cargoType': cargoType,
        'containerSize': containerSize,
      },
    );
  }
}
