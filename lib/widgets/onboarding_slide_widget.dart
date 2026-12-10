import 'package:bookmarked/models/onboarding_item.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingSlide extends StatelessWidget {
  final OnboardingItem item;
  final Widget dots;

  const new({
    super.key,
    required this.item,
    required this.dots,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: .symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            SizedBox(height: 20),
            Container(
              width: double.infinity,
              height: 300,
              decoration: BoxDecoration(
                color: Color(0xFFEFEAE1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Image.asset(item.image),
            ),
            SizedBox(height: 32),
            dots,
            SizedBox(height: 20),
            Text(
              item.title,
              style: GoogleFonts.inter(
                color: Color(0xFF1F1D1A),
                fontSize: 32,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 12),
            Text(
              item.description,
              style: GoogleFonts.inter(
                color: Color(0xFF6B655C),
                fontSize: 17,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
