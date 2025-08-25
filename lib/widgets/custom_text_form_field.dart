import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.labelText,
    required this.prefixText,
    required this.function,
    required this.controller,
  });

  final TextEditingController controller;
  final String labelText;
  final String prefixText;
  final Function(String) function;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: labelText,
        labelStyle: TextStyle(color: Colors.amber),
        border: OutlineInputBorder(),
        prefixText: prefixText,
      ),
      style: TextStyle(color: Colors.amber, fontSize: 25),
      keyboardType: TextInputType.number,
      onChanged: function,
    );
  }
}
