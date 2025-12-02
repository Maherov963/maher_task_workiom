import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextField extends StatefulWidget {
  final Widget? suffex;
  final Widget? prefix;
  final String? label;
  final String? suffixText;
  final TextEditingController controller;
  final bool isRequired;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;

  const CustomTextField({
    super.key,
    this.suffex,
    required this.controller,
    this.label,
    this.isRequired = false,
    this.prefix,
    this.suffixText,
    this.keyboardType,
    this.inputFormatters,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      keyboardType: widget.keyboardType,
      inputFormatters: widget.inputFormatters,
      decoration: InputDecoration(
        hintText: (widget.label ?? '') + (widget.isRequired ? ' *' : ''),
        suffixText: widget.suffixText,
        prefixIcon: widget.prefix,
        suffixIcon: widget.suffex,
        border: UnderlineInputBorder(),
      ),
    );
  }
}
