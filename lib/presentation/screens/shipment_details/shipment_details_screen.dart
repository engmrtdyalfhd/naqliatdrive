// تعديل ملف: lib/presentation/screens/shipment_details/shipment_details_screen.dart

import 'package:flutter/material.dart';
import 'package:naqliatdrive/presentation/resources/color_manager.dart';
import 'package:naqliatdrive/presentation/screens/home/home_screen.dart';

import '../../../app/app_routes.dart';

class ShipmentDetailsScreen extends StatefulWidget {
  final String vehicleType;
  final int maxWeight;
  final String cargoType;
  final String? containerSize; // إضافة حجم الحاوية كمعلمة اختيارية

  const ShipmentDetailsScreen({
    Key? key,
    required this.vehicleType,
    required this.maxWeight,
    required this.cargoType,
    this.containerSize,
  }) : super(key: key);

  @override
  State<ShipmentDetailsScreen> createState() => _ShipmentDetailsScreenState();
}

class _ShipmentDetailsScreenState extends State<ShipmentDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("تفاصيل الشحنة"),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // بطاقة معلومات الشحنة
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // عنوان البطاقة
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: ColorManager.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          "الحمولة القصوى: ${widget.maxWeight} طن",
                          style: TextStyle(
                            color: ColorManager.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const Text(
                        "معلومات الشحنة",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const Divider(height: 32),

                  // تفاصيل الشحنة
                  _buildDetailRow("نوع السيارة", widget.vehicleType),
                  _buildDetailRow("نوع الحمولة", widget.cargoType),

                  // عرض حجم الحاوية إذا كان متوفرًا
                  if (widget.containerSize != null)
                    _buildDetailRow("حجم الحاوية", widget.containerSize!),

                  const SizedBox(height: 24),

                  // معلومات إضافية للشحنة (كمثال)
                  const Text(
                    "معلومات إضافية",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.right,
                  ),

                  const SizedBox(height: 12),

                  // مثال على المعلومات الإضافية
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        _buildInfoItem(
                          Icons.swap_horiz,
                          "المسافة المتوقعة: 350 كم",
                        ),
                        _buildInfoItem(
                          Icons.access_time,
                          "زمن التوصيل المتوقع: 4 ساعات",
                        ),
                        _buildInfoItem(
                          Icons.attach_money,
                          "التكلفة التقديرية: 2500 ريال",
                        ),
                        _buildInfoItem(
                          Icons.calendar_today,
                          "تاريخ الاستلام: 12/01/2026",
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // زر المتابعة
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  // إظهار رسالة تأكيد
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("تم حفظ معلومات الشحنة بنجاح!"),
                      backgroundColor: Colors.green,
                    ),
                  );

                  // العودة إلى الصفحة الرئيسية
                  Navigator.pushNamed(context, Routes.homeRoute);
                  // Navigator.popUntil(context, (route) => route.isFirst);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorManager.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  "حفظ ومتابعة",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
      backgroundColor: Colors.grey[50],
    );
  }

  // بناء صف تفاصيل
  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(width: 8),
          Text(
            "$label:",
            style: TextStyle(color: Colors.grey[700], fontSize: 16),
          ),
        ],
      ),
    );
  }

  // بناء عنصر معلومات
  Widget _buildInfoItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(text, style: TextStyle(color: Colors.grey[800], fontSize: 14)),
          const SizedBox(width: 8),
          Icon(icon, color: ColorManager.primary, size: 20),
        ],
      ),
    );
  }

  // تعديل دالة _onCargoTypeSelected في CargoTypeScreen

  void _onCargoTypeSelected(BuildContext context, String cargoType) {
    // إذا كان نوع الحمولة هو "حاوية"، انتقل إلى صفحة اختيار حجم الحاوية
    if (cargoType == "حاوية") {
      Navigator.pushNamed(
        context,
        Routes.containerSizeRoute,
        arguments: {
          'vehicleType': "vehicleType",
          'maxWeight': "maxWeight",
          'cargoType': cargoType,
        },
      );
    } else {
      // لباقي أنواع الحمولة، انتقل مباشرة إلى صفحة التفاصيل
      Navigator.pushNamed(
        context,
        Routes.shipmentDetailsRoute,
        arguments: {
          'vehicleType': "vehicleType",
          'maxWeight': "maxWeight",
          'cargoType': cargoType,
        },
      );
    }
  }

  // تعديل دالة _onCargoTypeSelected في CargoTypeScreen
}
