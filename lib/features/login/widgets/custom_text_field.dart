import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final String hintText;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final bool? obscureText;
  const CustomTextField({
    super.key,
    required this.hintText,
    this.suffixIcon,
    this.controller,
    this.obscureText,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: widget.obscureText ?? false,
      controller: widget.controller,
      validator: (value) =>
          value!.isEmpty ? 'Enter your ${widget.hintText}' : null,
      decoration: InputDecoration(
        suffixIcon: widget.suffixIcon,
        hintText: widget.hintText,
        hintStyle: const TextStyle(color: Color(0xFF898F9C)),
        filled: true,
        fillColor: const Color(0xFFD6DFF1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 15,
        ),
      ),
    );
  }
}
