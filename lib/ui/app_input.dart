import 'package:flutter/material.dart';

class AppInput extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final IconData? suffixIcon;

  const AppInput({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty)
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        if (label.isNotEmpty) const SizedBox(height: 4),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(fontSize: 12),
            suffixIcon: suffixIcon == null ? null : Icon(suffixIcon, size: 18),
            filled: true,
            fillColor: const Color(0xffd9d9d9),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 10),
      ],
  // @override
  // Widget build(BuildContext context) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Text(
  //         label,
  //         style: const TextStyle(
  //           fontSize: 11,
  //           fontWeight: FontWeight.bold,
  //           color: Colors.black,
  //         ),
  //       ),
  //       const SizedBox(height: 4),
  //       TextField(
  //         controller: controller,
  //         decoration: InputDecoration(
  //           hintText: hint,
  //           hintStyle: const TextStyle(fontSize: 12),
  //           suffixIcon: suffixIcon == null ? null : Icon(suffixIcon, size: 18),
  //           filled: true,
  //           fillColor: const Color(0xffd9d9d9),
  //           contentPadding: const EdgeInsets.symmetric(
  //             horizontal: 12,
  //             vertical: 8,
  //           ),
  //           border: OutlineInputBorder(
  //             borderRadius: BorderRadius.circular(6),
  //             borderSide: BorderSide.none,
  //           ),
  //         ),
  //       ),
  //       const SizedBox(height: 10),
  //     ],
    );
  }
}