import 'package:flutter/material.dart';

class CustomFloatingInputField extends StatelessWidget {
  final String? labelText;
  final IconData? prefixIcon;
  final TextEditingController? controller;
  final Function(String)? onChanged;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final VoidCallback? onTap;
  final bool isFullWidth;

  const CustomFloatingInputField({
    super.key,
    this.labelText,
    this.prefixIcon,
    this.controller,
    this.onChanged,
    required this.obscureText,
    this.keyboardType,
    this.textInputAction,
    this.onTap,
    this.isFullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isFullWidth ? double.infinity : null,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        textInputAction: textInputAction,
        onChanged: onChanged,
        onTap: onTap,
        readOnly: keyboardType == TextInputType.datetime,
        decoration: InputDecoration(
          labelText: labelText,
          floatingLabelBehavior: FloatingLabelBehavior.auto,
          prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
          border: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
        ),
        validator: (val) {
          if (val == null || val.isEmpty) {
            return 'This field is required';
          }
          return null;
        },
      ),
    );
  }
}
