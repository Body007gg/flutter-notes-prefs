import 'package:flutter/material.dart';
import 'package:flutterhomework3notes/core/ui/colors.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.maxLines = 1,
    this.onChange,
  });

  final String label;
  final String hint;
  final TextEditingController controller;
  final int maxLines;
  final Function(String?)? onChange;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            maxLines: maxLines,
            onChanged: onChange,
            decoration: InputDecoration(
              hintText: hint,
              filled: true,
              fillColor: AppColors.neutralSurface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: const BorderSide(color: AppColors.neutralBorder),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
