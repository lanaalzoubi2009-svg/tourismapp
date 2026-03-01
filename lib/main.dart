import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'pages/splash_screen.dart';

// قائمة الكاميرات المتاحة
List<CameraDescription> cameras = [];

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // الحصول على جميع الكاميرات قبل تشغيل التطبيق
  cameras = await availableCameras();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(), // البداية من هنا
    );
  }
}
