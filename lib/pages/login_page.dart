import 'package:bookmarked/pages/dashboard_page.dart';
import 'package:bookmarked/pages/registration_page.dart';
import 'package:bookmarked/widgets/logo_widget.dart';
import 'package:bookmarked/widgets/text_form_field_widget.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class LoginPage extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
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
                SizedBox(height: 48, child: Logo()),
                SizedBox(height: 48),
                Text(
                  "Welcome back",
                  style: GoogleFonts.inter(
                    color: Color(0xFF1F1D1A),
                    fontSize: 32,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "Sign in to pick up where you left off.",
                  style: GoogleFonts.inter(
                    color: Color(0xFF6B655C),
                    fontSize: 16,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                SizedBox(height: 36),
                Form(
                  key: _globalKey,
                  child: Column(
                    children: [
                      CustomTextFormField(
                        labelText: "Email",
                        hintText: "Enter your email",
                        errorMessage: "Please enter your email",
                        prefixIcon: Icon(
                          Icons.mail_outline,
                          color: Color(0xFF6B655C),
                          size: 20,
                        ),
                      ),
                      SizedBox(height: 20),
                      CustomTextFormField(
                        labelText: "Password",
                        hintText: "Enter your password",
                        errorMessage: "Please enter your password",
                        prefixIcon: Icon(
                          Icons.lock_outline,
                          color: Color(0xFF6B655C),
                          size: 20,
                        ),
                        obscureText: true,
                      ),
                      SizedBox(height: 28),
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
                            "Sign in",
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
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
                        builder: (context) => const RegistrationPage(),
                      ),
                    );
                  },
                  child: RichText(
                    text: TextSpan(
                      text: "New here? ",
                      style: GoogleFonts.inter(
                        color: Color(0xFF6B655C),
                        fontSize: 15,
                        fontWeight: FontWeight.normal,
                      ),
                      children: <TextSpan>[
                        TextSpan(
                          text: "Create an account",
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
