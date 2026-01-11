// ملف: lib/presentation/screens/vehicle_type/vehicle_type_screen.dart

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:naqliatdrive/app/app_routes.dart';
import 'package:naqliatdrive/presentation/resources/color_manager.dart';

class VehicleTypeScreen extends StatelessWidget {
  const VehicleTypeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("نوع السيارة"),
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
          // عنوان "اختر نوع السيارة"
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
            child: Text(
              "اختر نوع السيارة",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
              textAlign: TextAlign.right,
            ),
          ),

          // شبكة أنواع السيارات
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.3,
                children: [
                  _buildVehicleTypeCard(
                    context: context,
                    title: "سقس",
                    subtitle: "(٠-٥ طن)",
                    icon: FontAwesomeIcons.truck,
                    onTap: () {
                      _onVehicleTypeSelected(context, "مقطورة ", 5);
                    },
                  ),
                  _buildVehicleTypeCard(
                    context: context,
                    title: "نقل خفيف",
                    subtitle: "(حتى ٣ طن)",
                    icon: FontAwesomeIcons.truck,
                    onTap: () {
                      _onVehicleTypeSelected(context, "نقل خفيف", 3);
                    },
                  ),
                  _buildVehicleTypeCard(
                    context: context,
                    title: "تريلا",
                    subtitle: "(+٣٠ طن)",
                    icon: FontAwesomeIcons.truckMoving,
                    onTap: () {
                      _onVehicleTypeSelected(context, "تريلا", 30);
                    },
                  ),
                  _buildVehicleTypeCard(
                    context: context,
                    title: "دينا",
                    subtitle: "(٣-١٠ طن)",
                    icon: FontAwesomeIcons.truckRampBox,
                    onTap: () {
                      _onVehicleTypeSelected(context, "دينا", 10);
                    },
                  ),
                  _buildVehicleTypeCard(
                    context: context,
                    title: "لوري",
                    subtitle: "(٠-٥ طن)",
                    icon: FontAwesomeIcons.boxTissue,
                    onTap: () {
                      _onVehicleTypeSelected(context, "لوري", 5);
                    },
                  ),
                  _buildVehicleTypeCard(
                    context: context,
                    title: "فان - جلاس",
                    subtitle: "",
                    icon: FontAwesomeIcons.shuttleVan,
                    onTap: () {
                      _onVehicleTypeSelected(context, "فان - جلاس", 2);
                    },
                  ),
                  _buildVehicleTypeCard(
                    context: context,
                    title: "بيك آب",
                    subtitle: "(١ طن)",
                    icon: FontAwesomeIcons.truckPickup,
                    onTap: () {
                      _onVehicleTypeSelected(context, "بيك آب", 1);
                    },
                  ),
                  _buildVehicleTypeCard(
                    context: context,
                    title: "ناقلة سيارات",
                    subtitle: "",
                    icon: FontAwesomeIcons.truckMoving,
                    onTap: () {
                      _onVehicleTypeSelected(context, "ناقلة سيارات", 15);
                    },
                  ),
                  _buildVehicleTypeCard(
                    context: context,
                    title: "معدات الثقل",
                    subtitle: "",
                    // icon: FontAwesomeIcons.tractorUnit,
                    icon: FontAwesomeIcons.tractor,

                    onTap: () {
                      _onVehicleTypeSelected(context, "معدات الثقل", 20);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      backgroundColor: Colors.grey[50],
    );
  }

  // بناء بطاقة نوع السيارة باستخدام Font Awesome
  Widget _buildVehicleTypeCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: Colors.grey[300]!, width: 1),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // أيقونة Font Awesome
            FaIcon(icon, size: 32, color: Colors.black87),
            const SizedBox(height: 12),
            // عنوان نوع السيارة
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            // الحمولة إذا كانت موجودة
            if (subtitle.isNotEmpty)
              Text(
                subtitle,
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
          ],
        ),
      ),
    );
  }

  // تعديل في دالة _onVehicleTypeSelected في VehicleTypeScreen

  void _onVehicleTypeSelected(
    BuildContext context,
    String vehicleType,
    int maxWeight,
  ) {
    // التوجيه إلى صفحة اختيار نوع الحمولة
    Navigator.pushNamed(
      context,
      Routes.cargoTypeRoute,
      arguments: {'vehicleType': vehicleType, 'maxWeight': maxWeight},
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('تم اختيار: $vehicleType'),
        duration: const Duration(seconds: 1),
      ),
    );
    // }
  }
  // معالجة اختيار نوع السيارة
  //   void _onVehicleTypeSelected(
  //     BuildContext context,
  //     String vehicleType,
  //     int maxWeight,
  //   ) {
  //     // إرجاع البيانات للشاشة السابقة
  //     Navigator.pop(context, {'type': vehicleType, 'maxWeight': maxWeight});

  //     // إظهار رسالة للمستخدم
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text('تم اختيار: $vehicleType'),
  //         duration: const Duration(seconds: 1),
  //       ),
  //     );
  //   }
}
