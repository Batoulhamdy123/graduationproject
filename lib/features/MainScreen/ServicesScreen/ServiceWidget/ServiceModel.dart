import 'package:flutter/material.dart';
import 'package:graduationproject/features/Course%20rec.%20service/CourseRecommendation/CourseRecommendationScreen.dart';
import 'package:graduationproject/features/Create%20Cv%20Service/CVCreateOverview/create_cv_screen.dart';
import 'package:graduationproject/features/JobRec&Services/JopRecommendationScreen.dart';
import 'package:graduationproject/features/Remaining%20services/AIInterviewSimulation/AIInterviewSimulationScreen.dart';
import 'package:graduationproject/features/Remaining%20services/CareerStrengths/CareerStrengthsScreen.dart';
import 'package:graduationproject/features/Remaining%20services/Career_path_Service/CareerPathScreen.dart';
import 'package:graduationproject/features/Remaining%20services/PersonalityQuestionServices/PersonalityTestScreen.dart';
import 'package:graduationproject/features/Remaining%20services/ResumeOverviewService/ResumeOverviewScreen.dart';
import 'package:graduationproject/features/Remaining%20services/SkillGapService/SkillGapOverviewScreen.dart';

class ServiceModel {
  final String title;
  final String subtitle;
  final String imagePath;
  final Widget nextScreen; // الشاشة اللي هيروح لها لما نضغط عليه

  ServiceModel({
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.nextScreen,
  });
}

// 📑 اللستة المؤقتة: دي اللي لما الـ API يجهز هتمسحي الداتا اللي جواها وتربطي علطول
List<ServiceModel> dummyServices = [
  ServiceModel(
    title: 'Job Recommendations',
    subtitle: 'Get jobs matched to your pro...',
    imagePath: 'assets/images/recommendedservices.png',
    nextScreen: const JopRecommendationScreen(), // الشاشة المستوردة عندك
  ),
  ServiceModel(
    title: 'Career Path Recom...',
    subtitle: 'Get AI career suggestions ba...',
    imagePath: 'assets/images/careerPath.png',
    nextScreen: const CareerPathScreen(), // حطي الشاشة بتاعتها لما تجهز
  ),
  ServiceModel(
    title: 'Create CV',
    subtitle: 'Generate your CV in seconds',
    imagePath: 'assets/images/CreateCVServices.png',
    nextScreen: const CreateCVScreen(), // الشاشة المستوردة عندك
  ),
  ServiceModel(
    title: 'Skill Gap Analysis',
    subtitle: 'Generate your CV in seconds',
    imagePath: 'assets/images/SkillGapServices.png',
    nextScreen: const SkillGapAnalysisScreen(),
  ),
  ServiceModel(
    title: 'Course Recomm...',
    subtitle: 'Find courses that boost your...',
    imagePath: 'assets/Icons/courseRECServices.png',
    nextScreen: const CourseRecommendationScreen(),
  ),
  ServiceModel(
    title: 'Resume Review',
    subtitle: 'get instant resume feedback ',
    imagePath: 'assets/Icons/ResumeReview.png',
    nextScreen: const ResumeOverviewScreen(),
  ),
  ServiceModel(
    title: 'Career Strengths Finder',
    subtitle: 'Practice real interview questions',
    imagePath: 'assets/Icons/careerstrength.png',
    nextScreen: const CareerStrengthsScreen(),
  ),
  ServiceModel(
    title: 'AI Interview Simulation',
    subtitle: 'Practice real interview questions',
    imagePath: 'assets/Icons/AIInterview.png',
    nextScreen: const AIInterviewSimulationScreen(),
  ),
  ServiceModel(
    title: 'Personality Career Test',
    subtitle: 'Match Your Personality',
    imagePath: 'assets/Icons/PersonalityCareer.png',
    nextScreen: const PersonalityTestScreen(),
  ),
];
