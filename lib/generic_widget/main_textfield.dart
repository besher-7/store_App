import 'package:flutter/material.dart';

class MainTextfield extends StatelessWidget {
  const MainTextfield({
    super.key,
    required this.hinttext,
    required this.text,
    required this.inputType,
    required this.onChanged,
    required this.controller,
  });

  final String text;
  final String hinttext;
  final Function(String)? onChanged;
  final TextInputType inputType;
  final TextEditingController controller; //

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: inputType,
      controller: controller, //
      onChanged: onChanged,
      decoration: InputDecoration(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
        label: Text(
          text,
          style: const TextStyle(
            color: Colors.black,
          ),
        ),
        hintText: hinttext,
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Colors.black,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Colors.black,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
