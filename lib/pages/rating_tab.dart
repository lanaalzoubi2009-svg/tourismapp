import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class RatingTab extends StatefulWidget {
  const RatingTab({super.key});

  @override
  State<RatingTab> createState() => _RatingTabState();
}

class _RatingTabState extends State<RatingTab> {
  int _rating = 0; // تخزين عدد النجوم
  final AudioPlayer _audioPlayer = AudioPlayer();

  void _handleRating() async {
    if (_rating >= 3) {
      // تشغيل الصوت
      await _audioPlayer.play(AssetSource('audio/rating (2).mp3'));
      // عرض نافذة شكر
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          backgroundColor: Colors.green[100],
          title: const Text("شكراً لتقييمك 🎉", textAlign: TextAlign.center),
          content: const Icon(Icons.thumb_up, color: Colors.green, size: 60),
          actions: [
            Center(
              child: TextButton(
                child: const Text("حسناً"),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ],
        ),
      );
    } else {
      // تقييم منخفض
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          backgroundColor: Colors.red[100],
          title: const Text(
            "سنعمل على تحسين الخطأ 😔",
            textAlign: TextAlign.center,
          ),
          content: const Icon(
            Icons.sentiment_dissatisfied,
            color: Colors.red,
            size: 60,
          ),
          actions: [
            Center(
              child: TextButton(
                child: const Text("حسناً"),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ],
        ),
      );
    }
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('قيّم التطبيق', style: TextStyle(fontSize: 20)),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(5, (index) {
            int starNumber = index + 1;
            return IconButton(
              icon: Icon(
                _rating >= starNumber ? Icons.star : Icons.star_border,
                color: Colors.amber,
                size: 32,
              ),
              onPressed: () {
                setState(() {
                  _rating = starNumber;
                });
                _handleRating(); // تنفيذ المنطق عند اختيار النجمة
              },
            );
          }),
        ),
      ],
    );
  }
}
