import 'package:flutter/material.dart';

typedef Validator = String? Function(String?)?;

class CustomTextFormField extends StatelessWidget {
  final Validator validator;
  final bool? obscureText;
  final IconData? prefixIcon;
  final String? labelText;
  final IconData? suffixIcon;
  final int? maxLines;
  final String? hintText;
  final bool? isObsecured;
  final VoidCallback? onSuffexIconPressed;

  final TextEditingController? controller;

  final TextInputType? keyboardType;

  const CustomTextFormField({
    super.key,
    this.validator,
    this.obscureText,
    this.prefixIcon,
    this.onSuffexIconPressed,
    required this.labelText,
    this.suffixIcon,
    this.maxLines,
    this.hintText,
    this.isObsecured,
    this.controller,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          validator: validator,
          obscureText: obscureText ?? false,
          maxLines: maxLines,
          obscuringCharacter: "*",
          decoration: InputDecoration(
            hintText: hintText,

            labelText: labelText,
            prefixIcon: prefixIcon == null ? null : Icon(prefixIcon),
            suffixIcon: suffixIcon == null
                ? null
                : IconButton(
                    icon: Icon(suffixIcon),
                    onPressed: onSuffexIconPressed,
                  ),
            alignLabelWithHint: true,
          ),
        ),
      ],
    );
  }
}
