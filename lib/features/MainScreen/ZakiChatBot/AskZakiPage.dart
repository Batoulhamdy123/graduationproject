import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart'
    as stt; // استيراد مكتبة الصوت
import 'package:graduationproject/features/MainScreen/ZakiChatBot/ShowDialogMessage.dart';
import 'package:graduationproject/features/MainScreen/ZakiChatBot/widget/widgets/common_header.dart';

class AskZakiPage extends StatefulWidget {
  const AskZakiPage({super.key});

  @override
  State<AskZakiPage> createState() => _AskZakiPageState();
}

class _AskZakiPageState extends State<AskZakiPage> {
  late stt.SpeechToText _speech;
  bool _isListening = false;
  String _wordsSpoken = ""; // النص الناتج من الصوت هيتحفظ هنا جاهز للـ AI

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
  }

  // دالة تشغيل المايك
  void _startListening() async {
    bool available = await _speech.initialize(
      onStatus: (status) => print('Status: $status'),
      onError: (errorNotification) => print('Error: $errorNotification'),
    );

    if (available) {
      setState(() => _isListening = true);
      _speech.listen(
        onResult: (result) {
          setState(() {
            _wordsSpoken = result.recognizedWords;
          });
        },
      );
    }
  }

  // دالة إيقاف المايك
  void _stopListening() async {
    await _speech.stop();
    setState(() => _isListening = false);

    // هنا النص جاهز تقدري تطبعيه أو تبعتيه للـ AI بعدين
    print("النص الجاهز للـ AI هو: $_wordsSpoken");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: buildCommonAppBar(context),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const CommonHeader(),

              // زر المايكروفون التفاعلي وجاهز للأكسس
              GestureDetector(
                onTap: () {
                  if (!_isListening) {
                    _startListening();
                  } else {
                    _stopListening();
                  }
                },
                child: Column(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: _isListening
                            ? Colors.redAccent
                            : const Color(0xff5cb2c6),
                        shape: BoxShape.circle,
                        boxShadow: _isListening
                            ? [
                                BoxShadow(
                                  color: Colors.redAccent.withOpacity(0.4),
                                  blurRadius: 15,
                                  spreadRadius: 5,
                                )
                              ]
                            : [],
                      ),
                      child: Icon(
                        _isListening ? Icons.mic : Icons.mic_none_outlined,
                        color: Colors.white,
                        size: 36,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _isListening ? 'Listening...' : 'Tap to Speak!',
                      style: const TextStyle(
                        color: Color(0xFF62686A),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // ويدجت اختيارية لمتابعة النص أثناء الكلام (تقدري تحذفيها لو مش في التصميم)
              if (_wordsSpoken.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "You said: $_wordsSpoken",
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                ),

              // زر الكتابة (Write Button)
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    showAskQuestionDialog(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff5cb2c6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Write',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // قسم الأسئلة الشائعة/الأخيرة
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Recent Questions',
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildQuestionItem(
                        "What's the weather forecast for tomorrow?"),
                    const SizedBox(height: 12),
                    _buildQuestionItem(
                        "Can you recommend a good restaurant nearby?"),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuestionItem(String question) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Text(
        question,
        style: TextStyle(
          color: Colors.grey.shade600,
          fontSize: 14,
        ),
      ),
    );
  }
}
