import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class QuizTab extends StatefulWidget {
  const QuizTab({super.key});

  @override
  State<QuizTab> createState() => _QuizTabState();
}

class _QuizTabState extends State<QuizTab> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _answered = false;

  // الأصوات المحلية
  final String correctSoundAsset = 'audio/success.mp3';
  final String wrongSoundAsset = 'audio/loss.mp3';

  final List<Question> _questions = [
    Question(
      text: 'ما هي عاصمة الأردن؟',
      options: ['عمّان', 'البتراء', 'جرش', 'وادي رم'],
      correctIndex: 0,
    ),
    Question(
      text: 'أين تقع مدينة البتراء؟',
      options: ['شمال الأردن', 'جنوب الأردن', 'وسط الأردن', 'غرب الأردن'],
      correctIndex: 1,
    ),
    Question(
      text: 'ما هو أخفض مكان على سطح الأرض في الأردن؟',
      options: ['وادي رم', 'البحر الميت', 'جبل القلعة', 'جرش'],
      correctIndex: 1,
    ),
    Question(
      text: 'ما نوع الأسلوب المعماري في جرش؟',
      options: ['روماني', 'إسلامي', 'بيزنطي', 'حديث'],
      correctIndex: 0,
    ),
    Question(
      text: 'أي معلم يعتبر من عجائب الدنيا السبع؟',
      options: ['وادي رم', 'البتراء', 'البحر الميت', 'جبل القلعة'],
      correctIndex: 1,
    ),
  ];

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  void _answerQuestion(int selectedIndex) async {
    if (_answered) return;

    setState(() => _answered = true);

    final question = _questions[_currentQuestionIndex];

    if (selectedIndex == question.correctIndex) {
      _score++;
      await _audioPlayer.play(AssetSource(correctSoundAsset));
    } else {
      await _audioPlayer.play(AssetSource(wrongSoundAsset));
    }

    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      if (_currentQuestionIndex < _questions.length - 1) {
        _currentQuestionIndex++;
        _answered = false;
      } else {
        _showResult();
      }
    });
  }

  void _showResult() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('النتيجة النهائية'),
        content: Text(
          'لقد أجبت $_score من ${_questions.length} أسئلة بشكل صحيح!',
          style: const TextStyle(fontSize: 18),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              setState(() {
                _currentQuestionIndex = 0;
                _score = 0;
                _answered = false;
              });
            },
            child: const Text('إعادة الاختبار'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final question = _questions[_currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(title: const Text('الاختبار')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LinearProgressIndicator(
              value: (_currentQuestionIndex + 1) / _questions.length,
            ),
            const SizedBox(height: 16),

            Text(
              'السؤال ${_currentQuestionIndex + 1} من ${_questions.length}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  question.text,
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            ),

            const SizedBox(height: 16),

            ...List.generate(question.options.length, (index) {
              final option = question.options[index];
              Color bgColor = Colors.white;
              Icon? icon;

              if (_answered) {
                if (index == question.correctIndex) {
                  bgColor = Colors.green.shade300;
                  icon = const Icon(Icons.check, color: Colors.white);
                } else if (index != question.correctIndex && index == index) {
                  bgColor = Colors.red.shade300;
                  icon = const Icon(Icons.close, color: Colors.white);
                }
              }

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: bgColor,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () => _answerQuestion(index),
                  icon: icon ?? const SizedBox.shrink(),
                  label: Text(
                    option,
                    style: const TextStyle(fontSize: 16, color: Colors.black87),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class Question {
  final String text;
  final List<String> options;
  final int correctIndex;

  Question({
    required this.text,
    required this.options,
    required this.correctIndex,
  });
}
