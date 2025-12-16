import 'package:flutter/material.dart';

class CustomInputField extends StatefulWidget {
  final String? labelText;
  final IconData? prefixIcon;
  final TextEditingController? controller;
  final Function(String)? onChanged;
  final bool isFullWidth;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final VoidCallback? onTap;
  final String? placeholderText;

  const CustomInputField({
    super.key,
    this.labelText,
    this.prefixIcon,
    this.controller,
    required this.obscureText,
    this.onChanged,
    this.isFullWidth = false,
    this.keyboardType,
    this.textInputAction,
    this.onTap,
    this.placeholderText,
  });

  @override
  State<CustomInputField> createState() => _CustomInputFieldState();
}

class _CustomInputFieldState extends State<CustomInputField> {
  String? _errorText;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Material(
            elevation: 13.0,
            shadowColor: Colors.black,
            borderRadius: BorderRadius.circular(10.0),
            child: Padding(
              padding: const EdgeInsets.only(right: 20.0, left: 20.0),
              child: TextFormField(
                controller: widget.controller,
                obscureText: widget.obscureText,
                autofocus: false,
                keyboardType: widget.keyboardType,
                textInputAction: widget.textInputAction,
                onChanged: (val) {
                  if (widget.onChanged != null) widget.onChanged!(val);
                  if (val.isNotEmpty && _errorText != null) {
                    setState(() {
                      _errorText = null;
                    });
                  }
                },
                onTap: widget.onTap,
                readOnly: widget.keyboardType == TextInputType.datetime,
                decoration: InputDecoration(
                  icon:
                      widget.prefixIcon != null
                          ? Icon(
                            widget.prefixIcon,
                            color: Colors.black,
                            size: 25.0,
                          )
                          : null,
                  hintText: widget.placeholderText,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  border: InputBorder.none,
                ),
                validator: (val) {
                  if (val == null || val.isEmpty) {
                    setState(() {
                      _errorText = 'The text field is empty!';
                    });
                    // Don't return anything (or return null)
                    return null;
                  }
                  return null;
                },
              ),
            ),
          ),

          // ✅ This part is now completely OUTSIDE the input container
          if (_errorText != null)
            Padding(
              padding: const EdgeInsets.only(top: 8.0, left: 5.0),
              child: Text(
                _errorText!,
                style: const TextStyle(color: Colors.red, fontSize: 12),
              ),
            ),
        ],
      ),
    );
  }
}
