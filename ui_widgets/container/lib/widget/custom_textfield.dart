import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final Color placeholderColor;
  final Color textColor;
  final double? fontSize;
  final String? pleaceHolder;
  final FontWeight fontWeight;
  final String? fontFamily;
  final FontStyle fontStyle;
  final TextInputType keyboardType;
  final int? maxLength;
  final bool obscureText;
  final TextEditingController? controller;
  final TextDecoration? decoration;
  final TextInputAction? textInputAction;
  final void Function(String)? onSubmitted;

  const CustomTextField({
    super.key,
    required this.hintText,
    this.placeholderColor = Colors.grey,
    this.textColor = Colors.black,
    this.fontSize = 16,
    this.pleaceHolder,
    this.fontFamily,
    this.fontWeight = FontWeight.normal,
    this.fontStyle = FontStyle.normal,
    this.keyboardType = TextInputType.text,
    this.maxLength,
    this.obscureText = false,
    this.controller,
    this.decoration,
    this.textInputAction,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLength: maxLength,
      obscureText: obscureText,
      textInputAction: textInputAction,
      style: TextStyle(
        color: textColor,
        fontSize: fontSize,
        fontWeight: fontWeight,
        fontStyle: fontStyle,
        fontFamily: fontFamily,
        decoration: decoration,
      ),
      decoration: InputDecoration(
        hintText: pleaceHolder,
        hintStyle: TextStyle(
          color: placeholderColor,
          fontSize: fontSize,
          fontWeight: fontWeight,
          fontStyle: fontStyle,
          fontFamily: fontFamily,
        ),
        counterText: "",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.blue, width: 2),
        ),
      ),
    );
  }
}
