import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:graduationproject/auth/Customs/CustomAuthAppBar.dart';
import 'package:graduationproject/features/CustomScafold.dart';
import 'PersonalWidget/custom_text_field.dart';
import 'PersonalWidget/selectable_chip.dart';

class PersonalDetailsScreen extends StatefulWidget {
  const PersonalDetailsScreen({Key? key}) : super(key: key);

  @override
  State<PersonalDetailsScreen> createState() => _PersonalDetailsScreenState();
}

class _PersonalDetailsScreenState extends State<PersonalDetailsScreen> {
  // 📝 الـ Controllers الثابتة الأساسية
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _professionalTitleController =
      TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();

  // 🗺️ ماب (Map) لحفظ الـ Controllers الخاصة بالحقول الديناميكية عشان متتمسحش الداتا وإنتي بتكتبي
  final Map<String, TextEditingController> _dynamicControllers = {};

  // 📸 متغير حفظ الصورة مؤقتاً
  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();

  // 📋 قوائم العناصر الأساسية من الديزاين
  final List<String> _personalInfoItems = [
    'Date of Birth',
    'Nationality',
    'Visa',
    'Passport or Id',
    'Military Service',
    'Driving License',
    'Gender',
    'Disability'
  ];

  final List<String> _linksItems = [
    'Website',
    'Linkedin',
    'Behance',
    'Canva',
    'Pinterest',
    'GitHub',
    'Skype',
    'Bluesky'
  ];

  // 🎯 القوائم المؤقتة لمتابعة العناصر الـ Selected وتوليد الحقول بناءً عليها
  final List<String> _tempSelectedPersonalInfo = [];
  final List<String> _tempSelectedLinks = [];

  Future<void> _pickImage() async {
    try {
      final XFile? pickedFile =
          await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        setState(() {
          _selectedImage =
              File(pickedFile.path); // بيحفظ مسار الصورة مؤقتاً في الـ UI
        });
      }
    } catch (e) {
      debugPrint("Error picking image: $e");
    }
  }

  // 🛠️ دالة مساعدة لإنشاء أو إحضار الـ Controller الخاص بالحقل الديناميكي لثبات الكتابة
  TextEditingController _getControllerFor(String key) {
    if (!_dynamicControllers.containsKey(key)) {
      _dynamicControllers[key] = TextEditingController();
    }
    return _dynamicControllers[key]!;
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _professionalTitleController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _locationController.dispose();
    // تنظيف الـ Controllers الديناميكية بالكامل منعاً للـ Memory Leak
    _dynamicControllers.forEach((key, controller) => controller.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAuthAppBar(
        title: 'Personal Details',
        actionImagePath: "assets/images/Search Icon.png",
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              children: [
                // صف الاسم العلوي بجانب دائرة الكاميرا
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          CustomTextField(
                            label: 'Full name',
                            hint: 'Enter your title, first- and last name',
                            controller: _fullNameController,
                          ),
                          const SizedBox(height: 16),
                          CustomTextField(
                            label: 'Professional title',
                            hint: 'Target position or current role',
                            controller: _professionalTitleController,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      children: [
                        const Text('Photo',
                            style: TextStyle(
                                fontSize: 13,
                                color: Color(0xFF1E1E1E),
                                fontWeight: FontWeight.w500,
                                fontFamily: 'Cairo')),
                        const SizedBox(height: 6),
                        GestureDetector(
                          onTap: _pickImage,
                          child: CircleAvatar(
                            radius: 44,
                            backgroundColor: const Color(0xFF53B1C7),
                            backgroundImage: _selectedImage != null
                                ? FileImage(_selectedImage!)
                                : null,
                            child: _selectedImage == null
                                ? const Icon(Icons.camera_alt_outlined,
                                    color: Colors.white, size: 28)
                                : null,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // باقي الحقول الثابتة
                CustomTextField(
                    label: 'Email',
                    hint: 'Enter email',
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress),
                const SizedBox(height: 16),
                CustomTextField(
                    label: 'Phone',
                    hint: 'Enter phone',
                    controller: _phoneController,
                    keyboardType: TextInputType.phone),
                const SizedBox(height: 16),
                CustomTextField(
                    label: 'Location',
                    hint: 'City, Country',
                    controller: _locationController),

                // 🌟🌟 3. هنا السحر كله: توليد الحقول الديناميكية تحت الـ Location مباشرة بالملي 🌟🌟
                if (_tempSelectedPersonalInfo.isNotEmpty ||
                    _tempSelectedLinks.isNotEmpty) ...[
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.0),
                    child: Divider(color: Color(0xFFE2E8F0), thickness: 1),
                  ),

                  // توليد الحقول الخاصة بـ Personal Information المختارة
                  ..._tempSelectedPersonalInfo.map((item) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: CustomTextField(
                        label: item,
                        hint: 'Enter your $item',
                        controller: _getControllerFor(item),
                      ),
                    );
                  }).toList(),

                  // توليد الحقول الخاصة بـ Links المختارة
                  ..._tempSelectedLinks.map((item) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: CustomTextField(
                        label: item,
                        hint: 'Enter your $item URL',
                        controller: _getControllerFor(item),
                      ),
                    );
                  }).toList(),
                ],

                const SizedBox(height: 24),

                // 👥 قسم الـ Personal Information الـ Chips
                const Text(
                  'Personal information',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E1E1E),
                      fontFamily: 'Cairo'),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _personalInfoItems.map((item) {
                    final isSelected = _tempSelectedPersonalInfo.contains(item);
                    return SelectableChip(
                      label: item,
                      isSelected: isSelected,
                      onTap: () {
                        setState(() {
                          if (isSelected) {
                            _tempSelectedPersonalInfo.remove(item);
                          } else {
                            _tempSelectedPersonalInfo.add(item);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),

                const SizedBox(height: 24),

                // 🔗 قسم الـ Links الـ Chips
                const Text(
                  'Links',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E1E1E),
                      fontFamily: 'Cairo'),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _linksItems.map((item) {
                    final isSelected = _tempSelectedLinks.contains(item);
                    return SelectableChip(
                      label: item,
                      isSelected: isSelected,
                      onTap: () {
                        setState(() {
                          if (isSelected) {
                            _tempSelectedLinks.remove(item);
                          } else {
                            _tempSelectedLinks.add(item);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),

                const SizedBox(height: 35),

                // 🏁 زر الـ Done
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      // شغال ومستقر للعرض المؤقت فقط
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF53B1C7),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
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
        ],
      ),
    );
  }
}
