// import 'package:flutter/material.dart';
// import 'package:naqliatdrive/presentation/screens/home/home_viewmodel.dart';
// import 'package:provider/provider.dart';
// import 'package:naqliatdrive/presentation/resources/color_manager.dart';
// import 'package:naqliatdrive/presentation/resources/styles_manager.dart';

// import '../../widgets/theme_toggle_icon.dart';
// // import 'package:naqliatdrive/presentation/screens/home/home_viewmodel.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({Key? key}) : super(key: key);

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   @override
//   Widget build(BuildContext context) {
//     final viewModel = context.watch<HomeViewModel>();
//     final isDark = Theme.of(context).brightness == Brightness.dark;

//     return Scaffold(
//       appBar: AppBar(
//         title: Image.asset('assets/images/naqliat_logo.png', height: 40),
//         centerTitle: true,
//         // backgroundColor: Colors.white,
//         elevation: 0,

//         backgroundColor: isDark ? Colors.grey[900] : Colors.white,

//         actions: const [
//           // أيقونة تبديل السمة
//           ThemeToggleIcon(),
//           SizedBox(width: 8), // مسافة للتباعد
//         ],
//       ),

//       body: SafeArea(
//         child: Column(
//           children: [
//             Expanded(
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   children: [
//                     // القائمة الرئيسية بناءً على الصورة المرفقة
//                     _buildMenuItem(
//                       context: context,
//                       icon: Icons.location_on_outlined,
//                       title: 'تتبع الشحنات من موقعك الحالي',
//                       onTap: () {},
//                     ),

//                     _buildMenuItem(
//                       context: context,
//                       icon: Icons.search_outlined,
//                       title: 'البحث عن الشحنات حسب المبدأ والمقصد',
//                       onTap: () {},
//                     ),

//                     _buildMenuItem(
//                       context: context,
//                       icon: Icons.history_outlined,
//                       title: 'سجل الشحنات الحالي و طلبات الشحن الخاصة بك هنا',
//                       onTap: () {},
//                     ),

//                     _buildMenuItem(
//                       context: context,
//                       icon: Icons.person_outline,
//                       title: 'الحساب وتعديل معلومات حسابك هنا',
//                       onTap: () {},
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             // شريط التنقل السفلي
//             Container(
//               height: 60,
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.05),
//                     blurRadius: 10,
//                     offset: const Offset(0, -5),
//                   ),
//                 ],
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   _buildNavBarItem(
//                     icon: Icons.home_outlined,
//                     label: 'الرئيسية',
//                     isSelected: viewModel.currentIndex == 0,
//                     onTap: () => viewModel.setIndex(0),
//                   ),
//                   _buildNavBarItem(
//                     icon: Icons.history_outlined,
//                     label: 'الطلبات',
//                     isSelected: viewModel.currentIndex == 1,
//                     onTap: () => viewModel.setIndex(1),
//                   ),
//                   _buildNavBarItem(
//                     icon: Icons.person_outline,
//                     label: 'الحساب',
//                     isSelected: viewModel.currentIndex == 2,
//                     onTap: () => viewModel.setIndex(2),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildMenuItem({
//     required BuildContext context,
//     required IconData icon,
//     required String title,
//     required VoidCallback onTap,
//   }) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;

//     return Card(
//       margin: const EdgeInsets.only(bottom: 12),
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: ListTile(
//         leading: Icon(icon, color: ColorManager.primary),
//         title: Text(title, style: getRegularStyle(isDark: isDark)),
//         trailing: const Icon(Icons.arrow_back_ios, size: 16),
//         onTap: onTap,
//       ),
//     );
//   }

//   Widget _buildNavBarItem({
//     required IconData icon,
//     required String label,
//     required bool isSelected,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(icon, color: isSelected ? ColorManager.primary : Colors.grey),
//           const SizedBox(height: 4),
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 12,
//               color: isSelected ? ColorManager.primary : Colors.grey,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
// ملف: lib/presentation/screens/home/home_screen.dart
// ملف: lib/presentation/screens/home/home_screen.dart

import 'package:flutter/material.dart';
import 'package:naqliatdrive/presentation/resources/color_manager.dart';
import 'package:naqliatdrive/presentation/widgets/theme_toggle_icon.dart';

import '../../../app/app_routes.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Image.asset('assets/images/Lgosasgq.png', width: 90, height: 60),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        actions: const [ThemeToggleIcon(), SizedBox(width: 8)],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // بطاقات الخيارات الرئيسية
            // _buildOptionCard(
            //   context: context,
            //   icon: Icons.local_shipping,
            //   title: "شحن",
            //   subtitle: "تتبع الشحنات من موقعك وأكثر",
            //   onTap: () {

            //     // اكتب هنا الكود الذي تريد تنفيذه عند النقر
            //   },
            // ),
            // تعديل دالة _buildOptionCard في HomeScreen
            _buildOptionCard(
              context: context,
              icon: Icons.local_shipping,
              title: "شحن",
              subtitle: "تتبع الشحنات من موقعك وأكثر",
              onTap: () {
                // التوجيه إلى صفحة الشحن
                Navigator.pushNamed(context, Routes.shipmentRoute);
              },
            ),

            // _buildOptionCard(
            //   context: context,
            //   icon: Icons.search,
            //   title: "البحث عن الشحنات حسب المبدأ والمقصد",
            //   subtitle: "",
            //   onTap: () {
            //     // اكتب هنا الكود الذي تريد تنفيذه عند النقر
            //   },
            // ),
            // في HomeScreen
            _buildOptionCard(
              context: context,
              icon: Icons.search,
              title: "البحث عن الشحنات حسب المبدأ والمقصد",
              subtitle: "",
              onTap: () {
                // التوجيه إلى صفحة البحث عن الشحنات
                Navigator.pushNamed(context, Routes.shipmentSearchRoute);
              },
            ),
            _buildOptionCard(
              context: context,
              icon: Icons.history,
              title: "سجل الشحنات الحاضرة",
              subtitle: "عرض بيانات الشحن الخاصة بك هنا",
              onTap: () {
                // اكتب هنا الكود الذي تريد تنفيذه عند النقر
              },
            ),

            _buildOptionCard(
              context: context,
              icon: Icons.person,
              title: "الحساب",
              subtitle: "تتبع معلومات حسابك هنا",
              onTap: () {
                // اكتب هنا الكود الذي تريد تنفيذه عند النقر
              },
            ),
          ],
        ),
      ),
      backgroundColor: Colors.white,
      //  Colors.grey[100], // خلفية رمادية فاتحة مثل الصورة
    );
  }

  // دالة لإنشاء بطاقة خيار
  Widget _buildOptionCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 0.5,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // سهم للإشارة إلى أنها قابلة للنقر
              const Icon(Icons.chevron_left, color: Colors.grey),

              // العنوان والوصف
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.end, // محاذاة النص إلى اليمين
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                        textAlign: TextAlign.right,
                      ),
                      if (subtitle.isNotEmpty)
                        Text(
                          subtitle,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 13,
                          ),
                          textAlign: TextAlign.right,
                        ),
                    ],
                  ),
                ),
              ),

              // أيقونة على اليمين
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: Colors.orange, size: 22),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
