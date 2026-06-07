// موديل بيانات الأسئلة
class InterviewQuestionModel {
  final int id;
  final String question;
  final String answer;
  final String category; // 'technical' أو 'soft' أو 'problem_solving'

  InterviewQuestionModel({
    required this.id,
    required this.question,
    required this.answer,
    required this.category,
  });
}

// 📑 الداتا المؤقتة المطابقة للصور بالملي لحين ربط الـ API
List<InterviewQuestionModel> dummyQuestions = [
  // Technical Questions (image_91a4fd.png)
  InterviewQuestionModel(
    id: 1,
    category: 'technical',
    question: 'Explain a UX design system you created.',
    answer:
        'I built a design system with reusable components and consistent styles.',
  ),
  InterviewQuestionModel(
    id: 2,
    category: 'technical',
    question: 'How do you approach prototyping fast?',
    answer: 'I use tools like Figma to create interactive prototypes quickly.',
  ),
  InterviewQuestionModel(
    id: 3,
    category: 'technical',
    question: 'Describe your experience with Figma or XD.',
    answer:
        'I design interfaces, wireframes, and prototypes efficiently in both tools.',
  ),
  InterviewQuestionModel(
    id: 4,
    category: 'technical',
    question: 'How do you test usability effectively?',
    answer: 'I run user tests and gather feedback to improve flows.',
  ),

  // Soft Skills Questions (image_91b0de.png)
  InterviewQuestionModel(
    id: 1,
    category: 'soft',
    question: 'Describe a conflict you resolved successfully.',
    answer: 'I listened, understood both sides, and proposed a fair solution.',
  ),
  InterviewQuestionModel(
    id: 2,
    category: 'soft',
    question: 'How do you handle tight deadlines?',
    answer: 'I prioritize tasks and stay focused under pressure.',
  ),
  InterviewQuestionModel(
    id: 3,
    category: 'soft',
    question: 'How do you prioritize multiple tasks?',
    answer: 'I rank by urgency and impact, then tackle them systematically.',
  ),

  // Problem Solving Questions (image_91b403.png)
  InterviewQuestionModel(
    id: 1,
    category: 'problem_solving',
    question: 'How would you optimize user task completion?',
    answer: 'Streamline steps, remove distractions, and test user flows.',
  ),
  InterviewQuestionModel(
    id: 2,
    category: 'problem_solving',
    question: 'Resolve data overload in analytics dashboard.',
    answer: 'Resolve data overload in analytics dashboard.',
  ),
  InterviewQuestionModel(
    id: 3,
    category: 'problem_solving',
    question: 'Simplify a complicated registration process.',
    answer: 'Reduce steps, add guidance, and use progressive disclosure.',
  ),
];
