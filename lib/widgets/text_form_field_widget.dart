import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class CustomTextFormField extends StatelessWidget {
  final String labelText;
  final String hintText;
  final String errorMessage;
  final Widget? prefixIcon;
  final String? prefixText;
  final bool obscureText;

  const new({
    super.key,
    required this.labelText,
    required this.hintText,
    required this.errorMessage,
    this.prefixIcon,
    this.prefixText,
    this.obscureText = false,
  });

  String? validateValues(String? value) {
    if (value == null || value.isEmpty) {
      return errorMessage;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          labelText,
          style: GoogleFonts.inter(
            color: Color(0xFF1F1D1A),
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 6),
        TextFormField(
          obscureText: obscureText,
          style: GoogleFonts.inter(
            color: Color(0xFF1F1D1A),
            fontSize: 16,
            fontWeight: FontWeight.normal,
          ),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: GoogleFonts.inter(
              color: Color(0xFFA39E94),
              fontSize: 16,
              fontWeight: FontWeight.normal,
            ),
            prefixIcon: prefixIcon,
            prefixText: prefixText,
            prefixStyle: GoogleFonts.inter(
              color: Color(0xFF6B655C),
              fontSize: 16,
              fontWeight: FontWeight.normal,
            ),
            floatingLabelBehavior: FloatingLabelBehavior.always,
            filled: true,
            fillColor: Color(0xFFFFFFFF),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xFFE4DED3), width: 1),
              borderRadius: BorderRadius.circular(8),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xFFE4DED3), width: 1),
              borderRadius: BorderRadius.circular(8),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xFF2D4A3E), width: 2),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          validator: validateValues,
        ),
      ],
    );
  }
}
