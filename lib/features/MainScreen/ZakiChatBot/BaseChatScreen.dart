import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:graduationproject/features/MainScreen/ZakiChatBot/widget/widgets/common_header.dart';
import 'BaseChatModel.dart';

class BaseChatScreen extends StatefulWidget {
  final String chatType; // 'bot' للشات العادي أو 'interview' للمقابلة الذكية

  const BaseChatScreen({super.key, required this.chatType});

  @override
  State<BaseChatScreen> createState() => _BaseChatScreenState();
}

class _BaseChatScreenState extends State<BaseChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  late stt.SpeechToText _speech;
  bool _isListening = false;

  List<ChatMessageModel> activeMessages = [];

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();

    if (widget.chatType == 'interview') {
      activeMessages = List.from(dummyInterviewMessages);
    } else {
      activeMessages = List.from(dummyBotMessages);
    }
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _startListening() async {
    bool available = await _speech.initialize(
      onStatus: (status) => print('Speech Status: $status'),
      onError: (errorNotification) => print('Speech Error: $errorNotification'),
    );

    if (available) {
      setState(() => _isListening = true);
      _speech.listen(
        onResult: (result) {
          setState(() {
            _messageController.text = result.recognizedWords;
          });
        },
      );
    }
  }

  void _stopListening() async {
    await _speech.stop();
    setState(() => _isListening = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5fafd),
      appBar: AppBar(
        backgroundColor: const Color(0xfff5fafd),
        elevation: 0,
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new,
              color: Colors.black87, size: 20),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: Text(
          widget.chatType == 'interview' ? 'AI Interview' : 'Ask Zaki !',
          style: const TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 20,
            fontFamily: 'Cairo',
          ),
        ),
      ),
      body: Column(
        children: [
          // 🔄 عرض البانر بناءً على الـ chatType
          if (widget.chatType == 'interview')
            _buildInterviewHeader() // البانر الأزرق الممتد المظبوط
          else
            const CommonHeader(), // هيدر البوت القديم بتاعك

          // منطقة الشات الديناميكية مظبوطة بـ Stack عشان صورة الروبوت تظهر في الخلفية بالمنتصف
          Expanded(
            child: Stack(
              children: [
                // 🤖 صورة الروبوت الترحيبية في منتصف الخلفية بالظبط
                Center(
                  child: Opacity(
                    opacity: activeMessages.isEmpty
                        ? 1.0
                        : 0.15, // لو الشات فاضي تظهر واضحة، لو فيه رسائل تبقي خفيفة في الخلفية
                    child: Image.asset(
                      'assets/images/zaki_robot.png', // تأكدي من مسار الصورة الصحيح عندك
                      width: 220,
                      height: 220,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                // قائمة الرسائل تظهر فوق الروبوت الخلفي بسلاسة
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: activeMessages.length,
                    itemBuilder: (context, index) {
                      final message = activeMessages[index];
                      if (message.isSender) {
                        return _buildUserMessage(message.text, message.time);
                      } else {
                        return _buildBotMessage(message.text, message.time);
                      }
                    },
                  ),
                ),
              ],
            ),
          ),

          // شريط الإدخال الموحد بالأسفل
          _buildChatInput(),
        ],
      ),
    );
  }

  // 📝 البانر الأزرق الممتد الخاص بالـ Interview ليطابق التصميم بالظبط
  Widget _buildInterviewHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
      color: const Color(0xff5cb2c6), // نفس درجة اللون الأزرق الخاصة بالتطبيق
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Interview Simulation',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              fontFamily: 'Cairo',
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Speak clearly into your microphone.',
            style: TextStyle(
              color: Colors.white, // لون أبيض شفاف خفيف
              fontSize: 13,
              //color: Colors.white,
              fontFamily: 'Cairo',
            ),
          ),
        ],
      ),
    );
  }

  // ويدجت رسالة البوت / الـ AI مع أيقونة الروبوت الصغير
  Widget _buildBotMessage(String text, String time) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CircleAvatar(
            radius: 15,
            backgroundColor: Color(0xff004d61),
            child: Icon(
              Icons
                  .smart_toy_outlined, // أيقونة الروبوت الصغير بجانب الرسائل في الحالتين
              color: Colors.white,
              size: 16,
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: const BoxDecoration(
                color: Color(0xff5cb2c6),
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    text,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      height: 1.3,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  const SizedBox(height: 6),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Text(
                      time,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 10,
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ويدجت رسالة المستخدم
  Widget _buildUserMessage(String text, String time) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
                border: Border.all(
                  color: const Color(0xff5cb2c6).withOpacity(0.6),
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Flexible(
                    child: Text(
                      text,
                      style: const TextStyle(
                        color: Color(0xff5cb2c6),
                        fontSize: 14,
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Text(
                    time,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 10,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          const CircleAvatar(
            radius: 15,
            backgroundColor: Colors.grey,
            child: Icon(Icons.person, color: Colors.white, size: 16),
          ),
        ],
      ),
    );
  }

  // شريط الإدخال الموحد بالأسفل المقاوم للـ Overflow
  Widget _buildChatInput() {
    return Container(
      padding: const EdgeInsets.only(left: 12, right: 12, bottom: 24, top: 10),
      color: Colors.transparent,
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xff5cb2c6),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        hintText: "Message....",
                        hintStyle: TextStyle(color: Colors.white70),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      if (_messageController.text.isNotEmpty) {
                        setState(() {
                          activeMessages.add(
                            ChatMessageModel(
                              text: _messageController.text,
                              time: "Just Now",
                              isSender: true,
                            ),
                          );
                        });
                        _messageController.clear();
                      }
                    },
                    child: const Icon(Icons.send_rounded,
                        color: Colors.white, size: 22),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () {},
            child: CircleAvatar(
              radius: 21,
              backgroundColor: const Color(0xff5cb2c6),
              child: Image.asset('assets/images/linkicon.png',
                  width: 42, height: 42),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () {
              if (!_isListening) {
                _startListening();
              } else {
                _stopListening();
              }
            },
            child: CircleAvatar(
              radius: 21,
              backgroundColor:
                  _isListening ? Colors.redAccent : const Color(0xff5cb2c6),
              child: Image.asset(
                'assets/images/micIcon.png',
                width: 42,
                height: 42,
                color: _isListening ? Colors.white : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
