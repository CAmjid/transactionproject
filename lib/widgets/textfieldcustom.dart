import 'package:flutter/material.dart';

class Textfieldcustom extends StatelessWidget {
  final String? title;
  final String? name;
  final TextEditingController? controller;
  final TextInputType? keybordtype;
  final bool? obscuretext;
  final Icon? sufixicon;
  final Icon? prefixicon;
  final bool? filled;
  final Color? fillColor;
  final String? Function(String?)? validator;
  final Function(String)? onChanged;

  const Textfieldcustom({
    super.key,
    this.title,
    this.name,
    this.controller,
    this.keybordtype,
    this.obscuretext,
    this.prefixicon,
    this.sufixicon,
    this.fillColor,
    this.filled,
    this.validator,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keybordtype,
      obscureText: obscuretext ?? false,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: title,
        hintText: name,
        suffixIcon: sufixicon,
        prefixIcon: prefixicon,
        filled: filled,
        fillColor: fillColor ?? Colors.grey.shade200,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
