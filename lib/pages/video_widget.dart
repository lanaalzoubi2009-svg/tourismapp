import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:app_tourism/pages/quiz_tab.dart';

class VideoBox extends StatefulWidget {
  final String assetPath;

  const VideoBox({super.key, required this.assetPath});

  @override
  State<VideoBox> createState() => _VideoBoxState();
}

class _VideoBoxState extends State<VideoBox> {
  late VideoPlayerController _controller;
  bool isPlaying = false;
  bool _videoWatched = false;
  bool _navigated = false; // لمنع التكرار

  @override
  void initState() {
    super.initState();

    _controller = VideoPlayerController.asset(widget.assetPath)
      ..initialize().then((_) {
        setState(() {});
      });

    // مراقبة نهاية الفيديو
    _controller.addListener(() {
      if (_controller.value.isInitialized &&
          _controller.value.position >= _controller.value.duration &&
          !_videoWatched &&
          !_navigated) {
        setState(() {
          _videoWatched = true;
          _navigated = true;
        });

        // الانتقال التلقائي لشاشة الاختبار
        Future.microtask(() {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const QuizTab()),
          );
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _startQuiz() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const QuizTab()));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            alignment: Alignment.center,
            children: [
              _controller.value.isInitialized
                  ? AspectRatio(
                      aspectRatio: _controller.value.aspectRatio,
                      child: VideoPlayer(_controller),
                    )
                  : Container(
                      height: 220,
                      color: Colors.black12,
                      child: const Center(child: CircularProgressIndicator()),
                    ),

              // زر تشغيل / إيقاف
              GestureDetector(
                onTap: () {
                  setState(() {
                    if (_controller.value.isPlaying) {
                      _controller.pause();
                      isPlaying = false;
                    } else {
                      _controller.play();
                      isPlaying = true;
                    }
                  });
                },
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black45,
                  ),
                  padding: const EdgeInsets.all(14),
                  child: Icon(
                    isPlaying ? Icons.pause : Icons.play_arrow,
                    size: 50,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // زر الاختبار اليدوي
        ElevatedButton(
          onPressed: _videoWatched ? _startQuiz : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: _videoWatched ? Colors.blue : Colors.grey,
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 26),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: const Text(
            'ابدأ الاختبار',
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),

        if (!_videoWatched)
          const Padding(
            padding: EdgeInsets.only(top: 8),
            child: Text(
              'يجب مشاهدة الفيديو بالكامل لتفعيل الاختبار',
              style: TextStyle(color: Colors.red),
            ),
          ),
      ],
    );
  }
}
