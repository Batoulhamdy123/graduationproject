import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart'
    as stt; // 1. استيراد مكتبة الصوت
import 'package:graduationproject/features/MainScreen/ZakiChatBot/widget/widgets/common_header.dart';
import 'package:graduationproject/features/Create%20Cv%20Service/CVCreateOverview/CVCreateWidget/BannerImageClipper.dart';
import 'BaseChatModel.dart'; // استيراد ملف الموديل والداتا المؤقتة الجديد

class ChatScreen extends StatefulWidget {
  final String chatType; // 'bot' للشات العادي أو 'interview' للمقابلة الذكية

  const ChatScreen(
      {super.key,
      this.chatType = 'bot'}); // القيمة الافتراضية 'bot' لحماية الصفحات القديمة

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  // 2. تعريف متحكمات النص والـ Speech to Text
  final TextEditingController _messageController = TextEditingController();
  late stt.SpeechToText _speech;
  bool _isListening = false;

  // لستة الرسائل النشطة التي سيتم عرضها وتحديثها ديناميكياً
  List<ChatMessageModel> activeMessages = [];

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText(); // تهيئة المكتبة

    // تحديد البيانات المعروضة بناءً على نوع الشات الممرر
    if (widget.chatType == 'interview') {
      activeMessages = List.from(dummyInterviewMessages);
    } else {
      activeMessages = List.from(dummyBotMessages);
    }
  }

  @override
  void dispose() {
    _messageController.dispose(); // تنظيف الذاكرة
    super.dispose();
  }

  // 3. دالة بدء الاستماع وكتابة النص في الـ TextField فوراً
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
            // هنا السحر! النص بيتحط مباشرة جوه الـ Controller فيظهر في الـ TextField
            _messageController.text = result.recognizedWords;
          });
        },
      );
    }
  }

  // 4. دالة إيقاف المايك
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
          // تغيير العنوان تلقائياً بناءً على النوع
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
          // 🔄 تبديل الهيدر العلوي: لو interview نعرض البانر المخصص، لو bot نعرض الهيدر القديم
          if (widget.chatType != 'bot')
            const CommonHeader()
          else
            Container(
              child: Center(
                child: SizedBox(
                  height: 180, // تم تصغيره قليلاً ليتناسب مع شاشة الشات
                  child: Image.asset('assets/images/zakiChatImage.png',
                      fit: BoxFit.contain),
                ),
              ),
            ),

          // منطقة الرسائل المرنة والديناميكية بناءً على اللستة المشتركة
          Expanded(
            child: Container(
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
          ),

          // شريط الإدخال بالأسفل (مرتبط بالـ Speech to Text)
          _buildChatInput(),
        ],
      ),
    );
  }

  // ويدجت رسالة البوت أو الـ AI
  Widget _buildBotMessage(String text, String time) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 15,
            backgroundColor: const Color(0xff004d61),
            child: Icon(
                // تغيير الأيقونة الرمزية حسب الوضع
                widget.chatType == 'interview'
                    ? Icons.badge_outlined
                    : Icons.smart_toy_outlined,
                color: Colors.white,
                size: 16),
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
                  Text(text,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          height: 1.3,
                          fontFamily: 'Cairo')),
                  const SizedBox(height: 6),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Text(time,
                        style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 10,
                            fontFamily: 'Cairo')),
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
                    child: Text(text,
                        style: const TextStyle(
                            color: Color(0xff5cb2c6),
                            fontSize: 14,
                            fontFamily: 'Cairo')),
                  ),
                  const SizedBox(width: 15),
                  Text(time,
                      style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 10,
                          fontFamily: 'Cairo')),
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

  // شريط الإدخال الملون بالكامل مع ربط زرار المايك والتحديث التفاعلي للـ UI
  Widget _buildChatInput() {
    return Container(
      padding: const EdgeInsets.only(left: 12, right: 12, bottom: 24, top: 10),
      color: Colors.transparent,
      child: Row(
        children: [
          // حقل النص الرئيسي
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
                      controller:
                          _messageController, // 5. ربط حقل الكتابة بالمتحكم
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
                          // إضافة الرسالة الحالية إلى شاشة المعاينة التفاعلية فوراً
                          activeMessages.add(
                            ChatMessageModel(
                              text: _messageController.text,
                              time: "Just Now",
                              isSender: true,
                            ),
                          );
                        });
                        _messageController.clear(); // مسح الخانة بعد الإرسال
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

          // أيقونة الدبوس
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

          // 6. أيقونة المايك التفاعلية (بتنور أحمر لما تسجلي وتكتب جوه الـ TextField تلقائي)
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
                color: _isListening
                    ? Colors.white
                    : null, // تغيير بسيط للشكل عند التسجيل
              ),
            ),
          ),
        ],
      ),
    );
  }
}
