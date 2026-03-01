import 'package:flutter/material.dart';
import 'home_tab.dart';
import 'sites_tab.dart';
import 'rating_tab.dart';
import 'nearest_landmark_page.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int selectedIndex = 0;

  // الصفحات (بدون صفحة الاختبار)
  late final List<Widget> pages;

  @override
  void initState() {
    super.initState();
    pages = [
      const HomeTab(), // الرئيسية
      const SitesTab(), // المعالم
      const RatingTab(), // التقييم
    ];
  }

  final List<String> titles = ['الرئيسية', 'المعالم', 'التقييم'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[selectedIndex]),
        backgroundColor: const Color(0xFF1E88E5),
      ),

      // القائمة الجانبية
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFF1E88E5)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleAvatar(
                    radius: 35,
                    backgroundImage: AssetImage('assets/images/logo.png'),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Jordan Landmarks',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'اكتشف أجمل المعالم السياحية في الأردن',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // 📍 زر أقرب معلم سياحي
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF43A047),
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 5,
                ),
                icon: const Icon(Icons.my_location),
                label: const Text(
                  'أقرب معلم سياحي',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NearestLandmarkPage(),
                    ),
                  );
                },
              ),
            ),

            ListTile(
              leading: const Icon(Icons.home, color: Color(0xFF1E88E5)),
              title: const Text('الرئيسية'),
              onTap: () {
                setState(() => selectedIndex = 0);
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(Icons.place, color: Color(0xFF1E88E5)),
              title: const Text('المعالم'),
              onTap: () {
                setState(() => selectedIndex = 1);
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(Icons.star, color: Color(0xFF1E88E5)),
              title: const Text('التقييم'),
              onTap: () {
                setState(() => selectedIndex = 2);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),

      // الصفحة الحالية
      body: pages[selectedIndex],

      // الشريط السفلي
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: const Color(0xFF1E88E5),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) => setState(() => selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
          BottomNavigationBarItem(icon: Icon(Icons.place), label: 'المعالم'),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'التقييم'),
        ],
      ),
    );
  }
}
