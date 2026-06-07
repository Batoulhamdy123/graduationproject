import 'package:flutter/material.dart';
import 'package:graduationproject/features/Create%20Cv%20Service/RelatedCVScreens/base_cv_form_screen.dart';

class CvScreensFactory {
  // 💼 1. شاشة الخبرات المهنية (Professional Experience)
  static Widget buildProfessionalExperienceScreen() {
    final TextEditingController jobTitleController = TextEditingController();
    final TextEditingController employerController = TextEditingController();
    final TextEditingController startDateController = TextEditingController();
    final TextEditingController endDateController = TextEditingController();
    final TextEditingController locationController = TextEditingController();
    final TextEditingController descriptionController = TextEditingController();

    return BaseCvFormScreen(
      appBarTitle: 'Professional Experience',
      field1Controller: jobTitleController,
      field2Controller: employerController,
      startDateController: startDateController,
      endDateController: endDateController,
      locationController: locationController,
      descriptionController: descriptionController,
      label1: 'Job title',
      hint1: 'Enter job title',
      label2: 'Employer',
      hint2: 'Enter employer',
      descriptionHint:
          'Describe your work experience, including your role, and achievements.',
      onDonePressed: () {
        // 🔌 هنا هتربطي الـ API بتاع الـ Experience يابو الصحاب:
        print("Sending Experience API:");
        print(
            "Job: ${jobTitleController.text}, Employer: ${employerController.text}");
      },
    );
  }

  // 🎓 2. شاشة التعليم (Education)
  static Widget buildEducationScreen() {
    final TextEditingController degreeController = TextEditingController();
    final TextEditingController schoolController = TextEditingController();
    final TextEditingController startDateController = TextEditingController();
    final TextEditingController endDateController = TextEditingController();
    final TextEditingController locationController = TextEditingController();
    final TextEditingController descriptionController = TextEditingController();

    return BaseCvFormScreen(
      appBarTitle: 'Education',
      field1Controller: degreeController,
      field2Controller: schoolController,
      startDateController: startDateController,
      endDateController: endDateController,
      locationController: locationController,
      descriptionController: descriptionController,
      label1: 'Degree',
      hint1: 'Enter Degree / field of study',
      label2: 'School',
      hint2: 'Enter school / university',
      iconPath2: 'assets/Icons/linkIcon (2).png',
      descriptionHint:
          'Enter your education details as they should appear on your CV.',
      onDonePressed: () {
        // 🔌 هنا هتربطي الـ API بتاع الـ Education:
        print("Sending Education API:");
        print(
            "Degree: ${degreeController.text}, School: ${schoolController.text}");
      },
    );
  }

  // 🚀 3. شاشة المشاريع (Projects)
  static Widget buildProjectsScreen() {
    final TextEditingController projectTitleController =
        TextEditingController();
    final TextEditingController subtitleController = TextEditingController();
    final TextEditingController startDateController = TextEditingController();
    final TextEditingController endDateController = TextEditingController();
    final TextEditingController locationController = TextEditingController();
    final TextEditingController descriptionController = TextEditingController();

    return BaseCvFormScreen(
      appBarTitle: 'Projects',
      field1Controller: projectTitleController,
      field2Controller: subtitleController,
      startDateController: startDateController,
      endDateController: endDateController,
      locationController: locationController,
      descriptionController: descriptionController,
      label1: 'Project title',
      hint1: 'Enter project title',
      iconPath1: 'assets/Icons/linkIcon (2).png',
      label2: 'Sub title',
      hint2: 'Enter sub title',
      descriptionHint: 'Describe the project, your role, and its outcomes....',
      onDonePressed: () {
        // 🔌 هنا هتربطي الـ API بتاع الـ Projects:
        print("Sending Projects API:");
        print("Project: ${projectTitleController.text}");
      },
    );
  }

  // 📚 4. شاشة الكورسات (Courses)
  static Widget buildCoursesScreen() {
    final TextEditingController courseTitleController = TextEditingController();
    final TextEditingController institutionController = TextEditingController();
    final TextEditingController startDateController = TextEditingController();
    final TextEditingController endDateController = TextEditingController();
    final TextEditingController locationController = TextEditingController();
    final TextEditingController descriptionController = TextEditingController();

    return BaseCvFormScreen(
      appBarTitle: 'Courses',
      field1Controller: courseTitleController,
      field2Controller: institutionController,
      startDateController: startDateController,
      endDateController: endDateController,
      locationController: locationController,
      descriptionController: descriptionController,
      label1: 'Course title',
      hint1: 'Enter course title',
      iconPath1: 'assets/Icons/linkIcon (2).png',
      label2: 'Institution',
      hint2: 'Enter Institution',
      descriptionHint: 'List professional or academic courses you\'ve taken.',
      onDonePressed: () {
        // 🔌 هنا هتربطي الـ API بتاع الـ Courses:
        print("Sending Courses API:");
        print("Course: ${courseTitleController.text}");
      },
    );
  }
}
