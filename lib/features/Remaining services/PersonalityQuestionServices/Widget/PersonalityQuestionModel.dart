class PersonalityQuestionModel {
  final int id;
  final String questionText;
  int selectedAnswer; // 0 تعني لم يختار بعد، ومن 1 لـ 7 تمثل الدوائر

  PersonalityQuestionModel({
    required this.id,
    required this.questionText,
    this.selectedAnswer = 0, // القيمة الابتدائية صفر (غير محدد)
  });

  // 🔄 ميثود جاهزة عشان لما تربطي بالـ API وتحولي الـ JSON لموديل بسهولة
  factory PersonalityQuestionModel.fromJson(Map<String, dynamic> json) {
    return PersonalityQuestionModel(
      id: json['id'] ?? 0,
      questionText: json['question_text'] ?? '',
      selectedAnswer: json['selected_answer'] ?? 0,
    );
  }
}

// 📑 الداتا المؤقتة (Dummy Data) بنفس نصوص الإسكرينة بالظبط
List<PersonalityQuestionModel> dummyPersonalityQuestions = [
  PersonalityQuestionModel(
      id: 1,
      questionText: '1- You prefer working independently or in a team',
      selectedAnswer: 4),
  PersonalityQuestionModel(
      id: 2,
      questionText: '2- How do you react to sudden project change',
      selectedAnswer: 2),
  PersonalityQuestionModel(
      id: 3,
      questionText: '3- Rate your comfort with leading a project.',
      selectedAnswer: 5),
  PersonalityQuestionModel(
      id: 4,
      questionText: '3-Rate your preference for structured task.',
      selectedAnswer: 0),
  PersonalityQuestionModel(
      id: 5,
      questionText: '4- Do you enjoy analyzing data before...',
      selectedAnswer: 0),
];
