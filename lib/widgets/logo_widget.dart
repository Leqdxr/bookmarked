import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class Logo extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(
          "assets/images/logo_mark.png",
          width: 16,
          height: 20,
        ),
        SizedBox(width: 8),
        Text(
          "Bookmarked",
          style: GoogleFonts.inter(
            color: Color(0xFF1F1D1A),
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
