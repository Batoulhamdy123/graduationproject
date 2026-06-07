import 'package:flutter/material.dart';
import 'package:graduationproject/auth/Customs/CustomAuthAppBar.dart';
import 'package:graduationproject/features/Create%20Cv%20Service/RelatedCVScreens/cv_form_text_field.dart';
import 'package:graduationproject/features/CustomScafold.dart';
import 'package:graduationproject/widget/Validator.dart';

class BaseCvFormScreen extends StatelessWidget {
  final String appBarTitle;
  final _formKey = GlobalKey<FormState>();

  final TextEditingController field1Controller;
  final TextEditingController field2Controller;
  final TextEditingController startDateController;
  final TextEditingController endDateController;
  final TextEditingController locationController;
  final TextEditingController descriptionController;

  final String label1;
  final String hint1;
  final String label2;
  final String hint2;
  final String? iconPath1;
  final String? iconPath2;

  final String date1Label;
  final String date2Label;
  final String locationLabel;
  final String locationHint;
  final String descriptionHint;

  final VoidCallback onDonePressed;

  BaseCvFormScreen({
    Key? key,
    required this.appBarTitle,
    required this.field1Controller,
    required this.field2Controller,
    required this.startDateController,
    required this.locationController,
    required this.descriptionController,
    required this.endDateController,
    required this.label1,
    required this.hint1,
    required this.label2,
    required this.hint2,
    this.iconPath1,
    this.iconPath2,
    this.date1Label = 'Start Date',
    this.date2Label = 'End Date',
    this.locationLabel = 'Location',
    this.locationHint = 'City,Country',
    required this.descriptionHint,
    required this.onDonePressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAuthAppBar(
        title: appBarTitle,
        actionImagePath: "assets/images/Search Icon.png",
      ),
      body: Column(
        children: [
          // 📜 الفورم
          Expanded(
            child: Form(
              key: _formKey,
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                children: [
                  CvFormTextField(
                    label: label1,
                    hint: hint1,
                    controller: field1Controller,
                    suffixIconPath: iconPath1,
                  ),
                  const SizedBox(height: 16),
                  CvFormTextField(
                    label: label2,
                    hint: hint2,
                    controller: field2Controller,
                    suffixIconPath: iconPath2,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      // 📅 1. حقل الـ Start Date تم ربطه بالـ Validator والأرقام
                      Expanded(
                        flex: 10,
                        child: CvFormTextField(
                          label: date1Label,
                          hint: 'MM/YYYY',
                          controller: startDateController,
                          keyboardType:
                              TextInputType.number, // يفتح كيبورد أرقام
                          validator: ValidationHelper
                              .validateDate, // يستدعي الفانكشن بتاعتك
                        ),
                      ),
                      const SizedBox(width: 10),
                      // 📅 2. حقل الـ End Date تم ربطه بالـ Validator والأرقام
                      Expanded(
                        flex: 10,
                        child: CvFormTextField(
                          label: date2Label,
                          hint: 'MM/YYYY',
                          controller: endDateController,
                          keyboardType:
                              TextInputType.number, // يفتح كيبورد أرقام
                          validator: ValidationHelper
                              .validateDate, // يستدعي الفانكشن بتاعتك
                        ),
                      ),
                      const SizedBox(width: 10),
                      // 📍 3. حقل الـ Location (شيلنا منه فاليديشن التاريخ بالخطأ)
                      Expanded(
                        flex: 11,
                        child: CvFormTextField(
                          label: locationLabel,
                          hint: locationHint,
                          controller: locationController,
                          // تقدري تحطي هنا ValidationHelper.validateLocation لو عندك في الفايل
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  CvFormTextField(
                    label: 'Description',
                    hint: descriptionHint,
                    controller: descriptionController,
                    isDescription: true,
                  ),
                  const SizedBox(height: 30),

                  // 🏁 زر الـ Done اللي بيعمل تشيك الأول قبل الـ API
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        // 🔐 تشيك الفاليديشن: لو الحقول صحيحة هينادي الـ API، لو غلط هيظهر الإيرور باللون الأحمر
                        if (_formKey.currentState!.validate()) {
                          onDonePressed();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF53B1C7),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16)),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Done',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontFamily: 'Cairo'),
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
}
