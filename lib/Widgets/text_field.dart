// ignore_for_file: must_be_immutable

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  CustomTextField({
    super.key,
    required this.isPass,
    required this.label,
    this.preicon,
    this.controller,
    required this.fillColor,
  });

  bool isPass;
  final String label;
  final IconData? preicon;
  final TextEditingController? controller;
  final Color fillColor;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

@override
class _CustomTextFieldState extends State<CustomTextField> {
  bool isVisable = false;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      style: TextStyle(color: Colors.white),
      cursorColor: Colors.white,
      obscureText: widget.isPass ? isVisable : false,
      validator: (v) {
        if (v == null || v.isEmpty) {
          return "This field is required";
        }
        return null;
      },
      decoration: InputDecoration(
        prefixIcon: Icon(widget.preicon, color: Colors.white),
        suffixIcon: widget.isPass
            ? IconButton(
                onPressed: () => setState(() => isVisable = !isVisable),
                icon: Icon(
                  isVisable ? CupertinoIcons.eye_slash : CupertinoIcons.eye,
                  color: Colors.white,
                ),
              )
            : null,
        labelText: widget.label,
        labelStyle: TextStyle(color: Colors.white),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.white),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.red),
        ),
        filled: true,
        fillColor: widget.fillColor,
      ),
    );
  }
}
