// ملف جديد: lib/presentation/screens/shipment_search/shipment_search_screen.dart

import 'package:flutter/material.dart';

import 'package:naqliatdrive/presentation/resources/color_manager.dart';
import 'package:naqliatdrive/presentation/screens/shipment/widget/dashed_line.dart';

// import 'package:naqliatdrive/presentation/widgets/dashed_line.dart';

class ShipmentSearchScreen extends StatefulWidget {
  const ShipmentSearchScreen({Key? key}) : super(key: key);

  @override
  State<ShipmentSearchScreen> createState() => _ShipmentSearchScreenState();
}

class _ShipmentSearchScreenState extends State<ShipmentSearchScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _originController = TextEditingController();
  final TextEditingController _destinationController = TextEditingController();

  final List<String> _popularCities = [
    'صنعاء',
    'عدن',
    'تعز',
    'الحديدة',
    'ذمار',
    'إب',
    'المكلا',
    'سيئون',
    'حضرموت',
  ];

  final List<Map<String, dynamic>> _recentSearches = [
    {'origin': 'صنعاء', 'destination': 'عدن'},
    {'origin': 'تعز', 'destination': 'الحديدة'},
    {'origin': 'المكلا', 'destination': 'صنعاء'},
  ];

  bool _showResults = false;
  bool _isLoading = false;
  List<Map<String, dynamic>> _searchResults = [];

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _originController.dispose();
    _destinationController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  void _searchShipments() {
    if (_originController.text.isEmpty || _destinationController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء إدخال مدينة المبدأ والمقصد')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
      _showResults = true;
    });

    // محاكاة البحث في قاعدة البيانات
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        _searchResults = [
          {
            'id': 'SH-2345',
            'origin': _originController.text,
            'destination': _destinationController.text,
            'distance': '350 كم',
            'price': '25000 ريال',
            'type': 'بضائع عامة',
            'weight': '1.5 طن',
            'date': 'اليوم، 10:30 ص',
          },
          {
            'id': 'SH-2346',
            'origin': _originController.text,
            'destination': _destinationController.text,
            'distance': '350 كم',
            'price': '27000 ريال',
            'type': 'أدوات كهربائية',
            'weight': '2 طن',
            'date': 'اليوم، 11:45 ص',
          },
          {
            'id': 'SH-2347',
            'origin': _originController.text,
            'destination': _destinationController.text,
            'distance': '350 كم',
            'price': '24000 ريال',
            'type': 'مواد غذائية',
            'weight': '1.8 طن',
            'date': 'غداً، 09:00 ص',
          },
        ];
        _isLoading = false;
      });
    });
  }

  void _swapLocations() {
    setState(() {
      final temp = _originController.text;
      _originController.text = _destinationController.text;
      _destinationController.text = temp;
    });
  }

  void _setLocationPair(String origin, String destination) {
    setState(() {
      _originController.text = origin;
      _destinationController.text = destination;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // شريط التطبيق مع صورة خلفية
          SliverAppBar(
            expandedHeight: 180.0,
            floating: false,
            pinned: true,
            backgroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // SvgImage(

                  // ),
                  // SvgPicture.asset(
                  //   "assets/images/logosasgooo.svg",
                  //   fit: BoxFit.contain,
                  // ),
                  Image.asset(
                    "assets/images/Lgosasgq.png",
                    width: 200,
                    height: 150,
                  ),
                  // صورة الخلفية مع تأثير التدرج
                  // Image.network(
                  //   'https://images.unsplash.com/photo-1612599538301-c4677a0a248e?q=80&w=1000',

                  // ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0.5),
                          Colors.transparent,
                          ColorManager.primary.withOpacity(0.8),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              title: const Text(
                'البحث عن الشحنات',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios),
              onPressed: () => Navigator.pop(context),
            ),
          ),

          // محتوى الصفحة
          SliverToBoxAdapter(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // بطاقة البحث
                  Container(
                    margin: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text(
                            'أين تريد الشحن؟',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.right,
                          ),
                          const SizedBox(height: 20),

                          // حقل المبدأ
                          _buildLocationField(
                            controller: _originController,
                            labelText: 'من (مدينة المبدأ)',
                            prefixIcon: Icon(
                              Icons.circle_outlined,
                              color: Colors.green,
                            ),
                            onClearPressed: () => _originController.clear(),
                          ),

                          // خط منقط مع زر التبديل
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 24,
                                  ),
                                  child: DashedLine(
                                    color: Colors.grey[400]!,
                                    dashWidth: 6,
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: ColorManager.primary.withOpacity(0.1),
                                  shape: BoxShape.circle,
                                ),
                                child: InkWell(
                                  onTap: _swapLocations,
                                  borderRadius: BorderRadius.circular(20),
                                  child: Icon(
                                    Icons.swap_vert,
                                    color: ColorManager.primary,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 24,
                                  ),
                                  child: DashedLine(
                                    color: Colors.grey[400]!,
                                    dashWidth: 6,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          // حقل المقصد
                          _buildLocationField(
                            controller: _destinationController,
                            labelText: 'إلى (مدينة المقصد)',
                            prefixIcon: Icon(
                              Icons.location_on,
                              color: ColorManager.primary,
                            ),
                            onClearPressed: () =>
                                _destinationController.clear(),
                          ),

                          const SizedBox(height: 24),

                          // زر البحث
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: _searchShipments,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: ColorManager.primary,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                elevation: 2,
                              ),
                              child: Text(
                                'بحث',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // إذا كانت النتائج معروضة، اعرض TabBar ونتائج البحث
                  if (_showResults)
                    _buildSearchResults()
                  else
                    _buildSuggestionsSection(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationField({
    required TextEditingController controller,
    required String labelText,
    required Widget prefixIcon,
    required VoidCallback onClearPressed,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: TextField(
        controller: controller,
        textAlign: TextAlign.right,
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          border: InputBorder.none,
          hintText: labelText,
          hintStyle: TextStyle(color: Colors.grey[500]),
          prefixIcon: IconButton(
            icon: const Icon(Icons.clear, size: 18),
            onPressed: onClearPressed,
          ),
          suffixIcon: prefixIcon,
        ),
      ),
    );
  }

  Widget _buildSuggestionsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // القسم 1: عمليات البحث الأخيرة
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () {
                  setState(() {
                    _recentSearches.clear();
                  });
                },
                child: Text(
                  'مسح الكل',
                  style: TextStyle(color: ColorManager.primary, fontSize: 12),
                ),
              ),
              Text(
                'عمليات البحث الأخيرة',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
        ),

        // قائمة عمليات البحث الأخيرة
        if (_recentSearches.isNotEmpty)
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _recentSearches.length,
            itemBuilder: (context, index) {
              final search = _recentSearches[index];
              return ListTile(
                onTap: () {
                  _setLocationPair(search['origin'], search['destination']);
                },
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      '${search['destination']}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Icon(Icons.arrow_back, size: 16),
                    ),
                    Text(
                      '${search['origin']}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                trailing: const Icon(Icons.history),
                leading: IconButton(
                  icon: const Icon(Icons.close, size: 16),
                  onPressed: () {
                    setState(() {
                      _recentSearches.removeAt(index);
                    });
                  },
                ),
              );
            },
          )
        else
          const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: Text('لا توجد عمليات بحث سابقة')),
          ),

        const Divider(),

        // القسم 2: المدن الشائعة
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Text(
            'المدن الشائعة',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            textAlign: TextAlign.right,
          ),
        ),

        // عرض المدن الشائعة على شكل رقائق (Chips)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.end,
            children: _popularCities.map((city) {
              return InkWell(
                onTap: () {
                  if (_originController.text.isEmpty) {
                    setState(() {
                      _originController.text = city;
                    });
                  } else {
                    setState(() {
                      _destinationController.text = city;
                    });
                  }
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: Text(
                    city,
                    style: TextStyle(
                      color: Colors.grey[800],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),

        // مساحة إضافية في الأسفل
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildSearchResults() {
    return Column(
      children: [
        // TabBar للتبديل بين النتائج والخريطة
        Container(
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 0),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(30),
          ),
          child: TabBar(
            controller: _tabController,
            indicator: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              color: ColorManager.primary,
            ),
            labelColor: Colors.white,
            unselectedLabelColor: Colors.grey[700],
            labelStyle: const TextStyle(fontWeight: FontWeight.bold),
            tabs: const [
              Tab(text: "الخريطة"),
              Tab(text: "القائمة"),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // عرض النتائج أو الخريطة حسب التاب المحدد
        SizedBox(
          height: 500, // ارتفاع ثابت للتاب
          child: TabBarView(
            controller: _tabController,
            children: [
              // عرض الخريطة
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.map, size: 80, color: Colors.grey[400]),
                      const SizedBox(height: 16),
                      Text(
                        'عرض خريطة من ${_originController.text} إلى ${_destinationController.text}',
                        style: TextStyle(color: Colors.grey[700], fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'سيتم تكامل الخريطة الفعلية هنا',
                        style: TextStyle(color: Colors.grey[500], fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ),

              // عرض نتائج البحث
              _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : _searchResults.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.search_off,
                            size: 80,
                            color: Colors.grey[400],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'لم يتم العثور على نتائج',
                            style: TextStyle(
                              color: Colors.grey[700],
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'حاول تغيير معايير البحث',
                            style: TextStyle(
                              color: Colors.grey[500],
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _searchResults.length,
                      itemBuilder: (context, index) {
                        final shipment = _searchResults[index];
                        return _buildShipmentCard(shipment);
                      },
                    ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildShipmentCard(Map<String, dynamic> shipment) {
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          // إظهار تفاصيل الشحنة
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // الجزء العلوي: السعر والتاريخ
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: ColorManager.primary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      shipment['price'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        shipment['date'],
                        style: TextStyle(color: Colors.grey[600], fontSize: 14),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.access_time,
                        size: 16,
                        color: Colors.grey[600],
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // المسار بالخط المنقط
              Row(
                children: [
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // المقصد
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.location_on,
                                    color: ColorManager.primary,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 4),
                                  const Text(
                                    'المقصد',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.grey,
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

                        // خط منقط
                        Expanded(
                          flex: 1,
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.arrow_back,
                                    size: 16,
                                    color: Colors.grey[400],
                                  ),
                                  Expanded(
                                    child: DashedLine(
                                      color: Colors.grey[400]!,
                                      dashWidth: 5,
                                      dashSpace: 3,
                                    ),
                                  ),
                                  Icon(
                                    Icons.arrow_forward,
                                    size: 16,
                                    color: Colors.grey[400],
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
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),

                        // المبدأ
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  const Text(
                                    'المبدأ',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.grey,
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
                                textAlign: TextAlign.right,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // معلومات إضافية
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildInfoChip(Icons.category, shipment['type']),
                  _buildInfoChip(Icons.scale, shipment['weight']),
                  _buildInfoChip(
                    Icons.local_shipping,
                    'الرقم: ${shipment['id']}',
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // زر عرض التفاصيل
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // عرض تفاصيل الشحنة
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: ColorManager.primary,
                    side: BorderSide(color: ColorManager.primary),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text('عرض التفاصيل'),
                ),
              ),
            ],
          ),
        ),
      ),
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
}
