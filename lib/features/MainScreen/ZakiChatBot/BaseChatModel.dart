// موديل الرسالة الموحد للشات
class ChatMessageModel {
  final String text;
  final String time;
  final bool isSender; // true لو المستخدم، false لو الـ AI أو البوت

  ChatMessageModel({
    required this.text,
    required this.time,
    required this.isSender,
  });
}

// 📑 1. الداتا المؤقتة الخاصة بالـ ChatBot العادي (Ask Zaki)
List<ChatMessageModel> dummyBotMessages = [
  ChatMessageModel(
    text:
        "No worries 😊\nI can help you find your career path, improve your skills, or match you with jobs.\nWhat would you like to start with?",
    time: "9:18 PM",
    isSender: false,
  ),
  ChatMessageModel(
    text: "Show me job opportunities",
    time: "9:19 PM",
    isSender: true,
  ),
  ChatMessageModel(
    text:
        "Great choice 👍\nI'll review your skills, experience, and interests to suggest the best career path for you.",
    time: "9:19 PM",
    isSender: false,
  ),
  ChatMessageModel(
    text: "Thanks Zaki! 😍",
    time: "9:20 PM",
    isSender: true,
  ),
];

// 📑 2. الداتا المؤقتة الخاصة بالـ AI Interview Simulation (مطابقة لصور المعاينة بالملي)
List<ChatMessageModel> dummyInterviewMessages = [
  ChatMessageModel(
    text:
        "Hello! Welcome to your AI Interview Simulation. I am your interviewer today. Are you ready to start with the Technical questions?",
    time: "10:00 AM",
    isSender: false,
  ),
  ChatMessageModel(
    text: "Yes, I am completely ready. Let's begin.",
    time: "10:01 AM",
    isSender: true,
  ),
  ChatMessageModel(
    text:
        "Great! First question:\nExplain a UX design system you created and how you maintained components consistency?",
    time: "10:01 AM",
    isSender: false,
  ),
];
