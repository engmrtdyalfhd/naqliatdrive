// ملف جديد: lib/presentation/screens/shipment/shipment_screen.dart

import 'package:flutter/material.dart';
import 'package:naqliatdrive/presentation/resources/color_manager.dart';
import 'package:naqliatdrive/presentation/screens/shipment/widget/dashed_line.dart';
import 'package:naqliatdrive/presentation/widgets/theme_toggle_icon.dart';

class ShipmentScreen extends StatefulWidget {
  const ShipmentScreen({Key? key}) : super(key: key);

  @override
  State<ShipmentScreen> createState() => _ShipmentScreenState();
}

class _ShipmentScreenState extends State<ShipmentScreen> {
  bool _isLoading = false;
  List<Map<String, dynamic>> _nearbyShipments = [];

  @override
  void initState() {
    super.initState();
    _loadNearbyShipments();
  }

  // محاكاة تحميل الشحنات القريبة
  Future<void> _loadNearbyShipments() async {
    setState(() {
      _isLoading = true;
    });

    // محاكاة طلب شبكة
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _nearbyShipments = [
        {
          'id': 'SH-1234',
          'origin': 'صنعاء',
          'destination': 'عدن',
          'distance': '350 كم',
          'price': '25000 ريال',
          'type': 'بضائع عامة',
          'weight': '1.5 طن',
        },
        {
          'id': 'SH-5678',
          'origin': 'تعز',
          'destination': 'الحديدة',
          'distance': '200 كم',
          'price': '18000 ريال',
          'type': 'مواد غذائية',
          'weight': '2 طن',
        },
        {
          'id': 'SH-9012',
          'origin': 'المكلا',
          'destination': 'صنعاء',
          'distance': '570 كم',
          'price': '40000 ريال',
          'type': 'إلكترونيات',
          'weight': '0.8 طن',
        },
      ];
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الشحنات القريبة'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: ColorManager.primary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
        actions: const [ThemeToggleIcon(), SizedBox(width: 8)],
      ),
      body: Column(
        children: [
          // جزء البحث والفلتر
          _buildSearchAndFilterSection(),

          // عرض الشحنات القريبة
          Expanded(
            child: _isLoading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: ColorManager.primary,
                    ),
                  )
                : _nearbyShipments.isEmpty
                ? _buildEmptyState()
                : _buildShipmentsList(),
          ),
        ],
      ),
      backgroundColor: Colors.grey[100],
      floatingActionButton: FloatingActionButton(
        backgroundColor: ColorManager.primary,
        onPressed: _loadNearbyShipments,
        child: const Icon(Icons.refresh),
      ),
    );
  }

  Widget _buildSearchAndFilterSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // مربع البحث
          TextField(
            textAlign: TextAlign.right,
            decoration: InputDecoration(
              hintText: 'البحث عن شحنات...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),

          // خيارات الفلتر
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildFilterChip(
                  label: 'الأقرب',
                  isSelected: true,
                  onTap: () {},
                ),
                _buildFilterChip(
                  label: 'السعر الأعلى',
                  isSelected: false,
                  onTap: () {},
                ),
                _buildFilterChip(
                  label: 'الأحدث',
                  isSelected: false,
                  onTap: () {},
                ),
                _buildFilterChip(
                  label: 'المزيد',
                  isSelected: false,
                  icon: Icons.tune,
                  onTap: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip({
    required String label,
    required bool isSelected,
    IconData? icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? ColorManager.primary : Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: ColorManager.primary.withOpacity(0.3),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            if (icon != null)
              Icon(
                icon,
                color: isSelected ? Colors.white : ColorManager.primary,
                size: 16,
              ),
            if (icon != null) const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.local_shipping_outlined,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 20),
          Text(
            "لا توجد شحنات قريبة",
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey[600],
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "حاول تغيير موقعك أو قم بتحديث الصفحة",
            style: TextStyle(fontSize: 14, color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }

  Widget _buildShipmentsList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _nearbyShipments.length,
      itemBuilder: (context, index) {
        final shipment = _nearbyShipments[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0.5,
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () {
              // التفاصيل عند النقر على الشحنة
              _showShipmentDetails(shipment);
            },
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // رقم الشحنة والسعر
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        shipment['price'],
                        style: TextStyle(
                          color: ColorManager.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        'رقم الشحنة: ${shipment['id']}',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),

                  const Divider(height: 24),

                  // // المسار والمسافة
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.end,
                  //   children: [
                  //     const SizedBox(width: 8),
                  //     Expanded(
                  //       child: Row(
                  //         mainAxisAlignment: MainAxisAlignment.spaceAround,
                  //         // crossAxisAlignment: CrossAxisAlignment.start,
                  //         children: [
                  //           _buildDirectionRow(
                  //             icon: Icons.location_on,
                  //             label: 'إلى',
                  //             value: shipment['destination'],

                  //             iconColor: ColorManager.primary,
                  //           ),
                  //           const SizedBox(height: 8),
                  //           _buildDirectionRow(
                  //             icon: Icons.circle_outlined,
                  //             label: 'من',
                  //             value: shipment['origin'],

                  //             iconColor: Colors.green,
                  //           ),
                  //         ],
                  //       ),
                  //     ),
                  //     Container(
                  //       padding: const EdgeInsets.all(10),
                  //       decoration: BoxDecoration(
                  //         color: ColorManager.primary.withOpacity(0.1),
                  //         borderRadius: BorderRadius.circular(10),
                  //       ),
                  //       child: const Icon(
                  //         Icons.alt_route,
                  //         color: ColorManager.primary,
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  // داخل shipment_screen.dart - تحديث جزء المسار في _buildShipmentsList()

                  // استبدل قسم "المسار والمسافة" بالكود التالي:
                  // المسار والمسافة
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // إلى (الوجهة)
                            Expanded(
                              flex: 1,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.location_on,
                                        color: ColorManager.primary,
                                        size: 18,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        'إلى',
                                        style: TextStyle(
                                          color: Colors.grey[700],
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    shipment['destination'],
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // الخط المنقط
                            Expanded(
                              flex: 2,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.arrow_back,
                                          size: 18,
                                          color: Colors.grey[500],
                                        ),
                                        Expanded(
                                          child: DashedLine(
                                            color: Colors.grey[500]!,
                                            dashWidth: 6,
                                            dashSpace: 4,
                                            height: 1.5,
                                          ),
                                        ),
                                        Icon(
                                          Icons.arrow_forward,
                                          size: 18,
                                          color: Colors.grey[500],
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      shipment['distance'],
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            // من (المصدر)
                            Expanded(
                              flex: 1,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Text(
                                        'من',
                                        style: TextStyle(
                                          color: Colors.grey[700],
                                          fontSize: 14,
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      Icon(
                                        Icons.circle_outlined,
                                        color: Colors.green,
                                        size: 18,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    shipment['origin'],
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                    textAlign: TextAlign.right,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: ColorManager.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.alt_route,
                          color: ColorManager.primary,
                        ),
                      ),
                    ],
                  ),
                  //lllllllllllllllllllllllllllllllllllllllll
                  const SizedBox(height: 16),

                  // المعلومات الإضافية
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildInfoChip(Icons.route, shipment['distance']),
                      _buildInfoChip(Icons.category, shipment['type']),
                      _buildInfoChip(Icons.scale, shipment['weight']),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // زر قبول الشحنة
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('تم قبول الشحنة ${shipment['id']}'),
                            backgroundColor: Colors.green,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorManager.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text('قبول الشحنة'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildDirectionRow({
    required String label,
    required String value,
    required IconData icon,
    required Color iconColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        const SizedBox(width: 8),
        Container(
          width: 45,
          child: Text(
            label,
            style: TextStyle(color: Colors.grey[700], fontSize: 14),
          ),
        ),
        const SizedBox(width: 4),
        Icon(icon, color: iconColor, size: 18),
      ],
    );
  }

  Widget _buildInfoChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(text, style: TextStyle(color: Colors.grey[800], fontSize: 13)),
          const SizedBox(width: 4),
          Icon(icon, color: ColorManager.primary, size: 16),
        ],
      ),
    );
  }

  // عرض تفاصيل الشحنة في نافذة منبثقة
  void _showShipmentDetails(Map<String, dynamic> shipment) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // عنوان
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Text(
                    'تفاصيل الشحنة',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),

              const Divider(height: 24),

              // تفاصيل الشحنة
              _buildDetailRow('رقم الشحنة', shipment['id']),
              _buildDetailRow('من', shipment['origin']),
              _buildDetailRow('إلى', shipment['destination']),
              _buildDetailRow('المسافة', shipment['distance']),
              _buildDetailRow('السعر', shipment['price']),
              _buildDetailRow('نوع البضاعة', shipment['type']),
              _buildDetailRow('الوزن', shipment['weight']),

              const Spacer(),

              // أزرار الإجراءات
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[300],
                        foregroundColor: Colors.black87,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text('رجوع'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'تم قبول الشحنة ${shipment['id']}',
                                ),
                                backgroundColor: Colors.green,
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ColorManager.primary,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text('قبول الشحنة'),
                        ),
                      ),
                      Spacer(),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'تم قبول الشحنة ${shipment['id']}',
                                ),
                                backgroundColor: Colors.green,
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ColorManager.primary,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text('اتصال'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(width: 12),
          Text(
            '$label:',
            style: TextStyle(color: Colors.grey[700], fontSize: 15),
          ),
        ],
      ),
    );
  }
}
