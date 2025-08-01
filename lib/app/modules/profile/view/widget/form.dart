import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FormInputPassword extends StatelessWidget {
  final String labeltext;
  final String hinttext;
  final IconData icon;
  final TextEditingController? controller;
  final ValueChanged<String>? onChange;
  final bool obsecureText;
  final VoidCallback? onSuffixTap;

  const FormInputPassword({
    required this.labeltext,
    required this.hinttext,
    required this.icon,
    this.controller,
    this.onChange,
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
        Text(
          labeltext,
          style: GoogleFonts.montserrat(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        TextFormField(
          onChanged: onChange,
          controller: controller,
          obscureText: obsecureText,
          validator:
              (value) => value!.isEmpty ? "Field tidak boleh kosong" : null,
          decoration: InputDecoration(
            hintText: hinttext,
            hintStyle: GoogleFonts.montserrat(fontSize: 14),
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
