import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import '../main.dart'; // لاستدعاء قائمة الكاميرات العالمية

class CameraPage extends StatefulWidget {
  const CameraPage({super.key});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  CameraController? controller;
  bool isReady = false;

  @override
  void initState() {
    super.initState();
    initCamera();
  }

  Future<void> initCamera() async {
    if (cameras.isNotEmpty) {
      // اختيار الكاميرا الأمامية أو الخلفية حسب الحاجة (هنا الكاميرا الخلفية)
      controller = CameraController(cameras[0], ResolutionPreset.high);
      await controller!.initialize();
      setState(() {
        isReady = true;
      });
    }
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!isReady) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('كاميرا التطبيق')),
      body: CameraPreview(controller!),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.camera),
        onPressed: () async {
          final image = await controller!.takePicture();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('تم حفظ الصورة: ${image.path}')),
          );
        },
      ),
    );
  }
}
