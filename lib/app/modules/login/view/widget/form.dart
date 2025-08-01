import 'package:flutter/material.dart';

class FormInput extends StatelessWidget {
  final String labeltext;
  final String hinttext;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;
  final IconData icon;
  final bool obsecureText;
  final VoidCallback? onSuffixTap;

  const FormInput({
    required this.labeltext,
    required this.hinttext,
    required this.icon,
    this.controller,
    this.focusNode,
    this.nextFocusNode,
    this.obsecureText = false,
    this.onSuffixTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(labeltext, style: Theme.of(context).textTheme.bodyLarge),
        TextFormField(
          controller: controller,
          focusNode: focusNode,
          onFieldSubmitted: (_) {
            nextFocusNode != null
                ? FocusScope.of(context).requestFocus(nextFocusNode)
                : FocusScope.of(context).unfocus();
          },
          obscureText: obsecureText,
          validator:
              (value) => value!.isEmpty ? "Field tidak boleh kosong" : null,
          decoration: InputDecoration(
            hintText: hinttext,
            hintStyle: Theme.of(context).textTheme.bodyMedium,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            prefixIcon: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Wrap(
                runAlignment: WrapAlignment.center,
                spacing: 8,
                children: [
                  Icon(icon),
                  Container(width: 1, height: 24, color: Colors.black),
                ],
              ),
            ),
            suffixIcon:
                onSuffixTap != null
                    ? IconButton(
                      onPressed: onSuffixTap,
                      icon: Icon(
                        obsecureText ? Icons.visibility_off : Icons.visibility,
                      ),
                    )
                    : null,
          ),
        ),
      ],
    );
  }
}
