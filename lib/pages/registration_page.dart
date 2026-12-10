import 'package:bookmarked/pages/dashboard_page.dart';
import 'package:bookmarked/pages/login_page.dart';
import 'package:bookmarked/widgets/text_form_field_widget.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class RegistrationPage extends StatefulWidget {
  const new({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final _globalKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F4EE),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: .fromLTRB(24, 12, 24, 32),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                SizedBox(height: 28),
                Text(
                  "Create your account",
                  style: GoogleFonts.inter(
                    color: Color(0xFF1F1D1A),
                    fontSize: 32,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "It takes a minute. Your shelves sync across devices.",
                  style: GoogleFonts.inter(
                    color: Color(0xFF6B655C),
                    fontSize: 16,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                SizedBox(height: 24),
                Form(
                  key: _globalKey,
                  child: Column(
                    children: [
                      CustomTextFormField(
                        labelText: "Full name",
                        hintText: "Enter your full name",
                        errorMessage: "Please enter your full name",
                      ),
                      SizedBox(height: 14),
                      CustomTextFormField(
                        labelText: "Username",
                        hintText: "username",
                        errorMessage: "Please choose a username",
                        prefixText: "@",
                      ),
                      SizedBox(height: 14),
                      CustomTextFormField(
                        labelText: "Email",
                        hintText: "Enter your email",
                        errorMessage: "Please enter your email",
                      ),
                      SizedBox(height: 14),
                      CustomTextFormField(
                        labelText: "Password",
                        hintText: "Create a password",
                        errorMessage: "Please create a password",
                        obscureText: true,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 34),
                RichText(
                  text: TextSpan(
                    text: "By creating an account you agree to the ",
                    style: GoogleFonts.inter(
                      color: Color(0xFF6B655C),
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                    ),
                    children: <TextSpan>[
                      TextSpan(
                        text: "Terms of Service",
                        style: GoogleFonts.inter(
                          color: Color(0xFF2D4A3E),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      TextSpan(text: " and "),
                      TextSpan(
                        text: "Privacy Policy",
                        style: GoogleFonts.inter(
                          color: Color(0xFF2D4A3E),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      TextSpan(text: "."),
                    ],
                  ),
                ),
                SizedBox(height: 20),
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
                      if (_globalKey.currentState!.validate()) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const DashboardPage(),
                          ),
                        );
                      }
                    },
                    child: Text(
                      "Create account",
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 24),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    padding: EdgeInsets.zero,
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginPage(),
                      ),
                    );
                  },
                  child: RichText(
                    text: TextSpan(
                      text: "Already have an account? ",
                      style: GoogleFonts.inter(
                        color: Color(0xFF6B655C),
                        fontSize: 15,
                        fontWeight: FontWeight.normal,
                      ),
                      children: <TextSpan>[
                        TextSpan(
                          text: "Sign in",
                          style: GoogleFonts.inter(
                            color: Color(0xFF2D4A3E),
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
