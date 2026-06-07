import 'package:flutter/material.dart';

class LanguageLevelDropdown extends StatelessWidget {
  final String? value;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  final String? Function(String?)? validator;

  const LanguageLevelDropdown({
    Key? key,
    required this.value,
    required this.items,
    required this.onChanged,
    this.validator,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      dropdownColor: Colors.white,
      value: value,
      hint: const Text(
        'Select Language level',
        style: TextStyle(color: Colors.black26, fontSize: 13),
      ),
      icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF62686A)),
      decoration: InputDecoration(
        labelText: 'Language level',
        labelStyle: const TextStyle(
          color: Color(0xFF62686A),
          fontSize: 18,
          fontWeight: FontWeight.w600,
          fontFamily: 'Cairo',
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFF53B1C7), width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFF53B1C7), width: 1.8),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.red, width: 1.2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.red, width: 1.8),
        ),
      ),
      items: items.map((String level) {
        return DropdownMenuItem<String>(
          value: level,
          child: Text(
            level,
            style: const TextStyle(fontSize: 14, color: Color(0xFF1E1E1E)),
          ),
        );
      }).toList(),
      validator: validator,
      onChanged: onChanged,
    );
  }
}
