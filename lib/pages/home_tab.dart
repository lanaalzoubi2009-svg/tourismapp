import 'package:flutter/material.dart';
import 'sites_tab.dart'; // صفحة المعالم
import 'video_widget.dart';
import 'nearest_landmark_page.dart'; // صفحة أقرب معلم سياحي
import 'camera_page.dart'; // صفحة الكاميرا الجديدة

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const SizedBox(height: 20),

        // 📝 المقدمة النصية
        const Text(
          'يعد الأردن وجهة سياحية عالمية استثنائية، تجمع بين عراقة التاريخ وسحر الطبيعة، '
          'حيث يضم مواقع أثرية خالدة كمدينة البتراء الوردية (إحدى عجائب الدنيا السبع)، '
          'وآثار جرش الرومانية، ووادي رم الساحر. كما يوفر تجارب استشفائية فريدة في البحر الميت.',
          style: TextStyle(fontSize: 16, height: 1.6),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 20),

        // ✨ الجملة التحفيزية
        const Text(
          'شاهد الفيديو لتعرف أكثر عن المعالم',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 16),

        // 🎥 الفيديو
        VideoBox(assetPath: "assets/video/jordan.mp4"),

        const SizedBox(height: 40),

        // 🚀 زر المعالم السياحية
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1E88E5),
              padding: const EdgeInsets.symmetric(vertical: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 5,
            ),
            onPressed: () {
              Navigator.of(context).push(_createRoute());
            },
            child: const Text(
              'ابدأ الرحلة السياحية',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
          ),
        ),

        const SizedBox(height: 20),

        // 📸📍 أزرار الكاميرا وGPS جنب بعض
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.camera_alt),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 5,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CameraPage()),
                  );
                },
                label: const Text(
                  'افتح الكاميرا',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(width: 16), // مسافة بين الزرين
            Expanded(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.location_on),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 5,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NearestLandmarkPage(),
                    ),
                  );
                },
                label: const Text(
                  'أقرب معلم سياحي',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 30),
      ],
    );
  }

  // 🎬 انتقال احترافي لصفحة المعالم
  Route _createRoute() {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => const SitesTab(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const beginOffset = Offset(0.0, 0.3);
        const endOffset = Offset.zero;
        const curve = Curves.easeInOut;

        var tween = Tween(
          begin: beginOffset,
          end: endOffset,
        ).chain(CurveTween(curve: curve));

        var fadeTween = Tween<double>(
          begin: 0,
          end: 1,
        ).chain(CurveTween(curve: curve));

        return SlideTransition(
          position: animation.drive(tween),
          child: FadeTransition(
            opacity: animation.drive(fadeTween),
            child: child,
          ),
        );
      },
    );
  }
}
