import 'package:bookmarked/models/onboarding_item.dart';
import 'package:bookmarked/pages/login_page.dart';
import 'package:bookmarked/pages/registration_page.dart';
import 'package:bookmarked/widgets/logo_widget.dart';
import 'package:bookmarked/widgets/onboarding_slide_widget.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingPage extends StatefulWidget {
  const new({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  List<OnboardingItem> items = [
    OnboardingItem(
      image: "assets/images/onboarding_1.png",
      title: "Every book you read, kept in one place.",
      description: "Track what you are reading, what you have finished, and what comes next. See what your friends are reading too.",
    ),
    OnboardingItem(
      image: "assets/images/onboarding_2.png",
      title: "Scan a book, add it in seconds.",
      description: "Point your camera at any cover to add it to your library, then share what you think with your friends.",
    ),
  ];

  List<String> genres = [
    "Literary fiction",
    "History",
    "Fantasy",
    "Science fiction",
    "Mystery",
    "Biography",
    "Nepali literature",
    "Poetry",
    "Philosophy",
    "Classics",
    "Romance",
    "Popular science",
    "Graphic novels",
    "Horror",
    "Travel",
    "Self-help",
    "Young adult",
    "Business",
  ];

  List<String> selectedGenres = [];

  void _toggleGenre(String genre) {
    setState(() {
      if (selectedGenres.contains(genre)) {
        selectedGenres.remove(genre);
      } else {
        selectedGenres.add(genre);
      }
    });
  }

  Widget _buildDots(int currentIndex) {
    List<Widget> dots = [];
    int pageCount = items.length + 1;

    for (int i = 0; i < pageCount; i++) {
      dots.add(
        Container(
          width: i == currentIndex ? 20 : 6,
          height: 6,
          decoration: BoxDecoration(
            color: i == currentIndex ? Color(0xFF2D4A3E) : Color(0xFFD6CFC2),
            borderRadius: BorderRadius.circular(3),
          ),
        ),
      );
      dots.add(SizedBox(width: 6));
    }

    return Row(children: dots);
  }

  Widget _buildGenreChip(String genre) {
    bool isSelected = selectedGenres.contains(genre);

    Text label = Text(
      genre,
      style: GoogleFonts.inter(
        color: isSelected ? Colors.white : Color(0xFF1F1D1A),
        fontSize: 15,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
      ),
    );

    return SizedBox(
      height: 40,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isSelected ? Color(0xFF2D4A3E) : Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
            side: BorderSide(
              color: isSelected ? Color(0xFF2D4A3E) : Color(0xFFD9D2C5),
            ),
          ),
        ),
        onPressed: () {
          _toggleGenre(genre);
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: isSelected
              ? [
                  Icon(Icons.check, color: Colors.white, size: 16),
                  SizedBox(width: 6),
                  label,
                ]
              : [label],
        ),
      ),
    );
  }

  Widget _buildGenresPage() {
    List<Widget> rows = [];

    for (int i = 0; i < genres.length; i += 2) {
      rows.add(
        Row(
          children: [
            Expanded(child: _buildGenreChip(genres[i])),
            SizedBox(width: 8),
            Expanded(child: _buildGenreChip(genres[i + 1])),
          ],
        ),
      );
      rows.add(SizedBox(height: 8));
    }

    return SingleChildScrollView(
      child: Padding(
        padding: .symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            SizedBox(height: 20),
            _buildDots(items.length),
            SizedBox(height: 20),
            Text(
              "STEP ${items.length + 1} OF ${items.length + 1}",
              style: GoogleFonts.inter(
                color: Color(0xFF6B655C),
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 8),
            Text(
              "What do you like to read?",
              style: GoogleFonts.inter(
                color: Color(0xFF1F1D1A),
                fontSize: 30,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 12),
            Text(
              "Pick at least three. We use these to shape your recommendations, and you can change them any time in Settings.",
              style: GoogleFonts.inter(
                color: Color(0xFF6B655C),
                fontSize: 16,
                fontWeight: FontWeight.normal,
              ),
            ),
            SizedBox(height: 28),
            Column(children: rows),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F4EE),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: .fromLTRB(24, 12, 12, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Logo(),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      elevation: 0,
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const RegistrationPage(),
                        ),
                      );
                    },
                    child: Text(
                      "Skip",
                      style: GoogleFonts.inter(
                        color: Color(0xFF6B655C),
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                itemCount: items.length + 1,
                itemBuilder: (context, index) {
                  if (index == items.length) {
                    return _buildGenresPage();
                  }
                  return OnboardingSlide(
                    item: items[index],
                    dots: _buildDots(index),
                  );
                },
              ),
            ),
            Padding(
              padding: .fromLTRB(24, 16, 24, 24),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF2D4A3E),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const RegistrationPage(),
                          ),
                        );
                      },
                      child: Text(
                        "Get started",
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        elevation: 0,
                      ),
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginPage(),
                          ),
                        );
                      },
                      child: Text(
                        "I already have an account",
                        style: GoogleFonts.inter(
                          color: Color(0xFF2D4A3E),
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
