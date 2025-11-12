import 'package:flutter/material.dart';

import '../../../SignUp/Presentation/Screen/SignUpWithEmail.dart';
import 'Signin_Email.dart';

class SignInBiometricsPage extends StatefulWidget {
  const SignInBiometricsPage({super.key});

  @override
  State<SignInBiometricsPage> createState() => _SignInBiometricsPageState();
}

class _SignInBiometricsPageState extends State<SignInBiometricsPage> {
  String selectedOption = "Biometrics";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            const SizedBox(height: 20),

            // Text: Sign In
            const Text(
              "Sign in",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 150),

            // Logo image 150
            SizedBox(
              height: 150,
              child: Image.asset(
                "assets/images/Txme_logo.png",
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 20),

            // Description text
            Padding(
              padding: const EdgeInsets.only(left: 50, right: 50),
              child: const Text(
                "Ready to sign in? Authenticate with your biometrics or use email",
                style: TextStyle(
                  fontSize: 12,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 30),

            // Biometrics Button (Selected by default)
            GestureDetector(
              onTap: () {
                setState(() {
                  selectedOption = "Biometrics";
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: selectedOption == "Biometrics"
                      ? const Color(0xFFFF5A36)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: const Color(0xFFFF5A36),
                    width: 1.5,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.fingerprint,
                      size: 24,
                      color: Colors.black,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      "Sign in with Biometrics",
                      style: TextStyle(
                        color: selectedOption == "Biometrics"
                            ? Colors.white
                            : Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Email Button
            GestureDetector(
              onTap: () {
                setState(() {
                  selectedOption = "Email";
                });


                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SignInWithEmailPage(),
                  ),
                );


              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: selectedOption == "Email"
                      ? const Color(0xFFFF5A36)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: const Color(0xFFFF5A36),
                    width: 1.5,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.lock,
                      size: 24,
                      color: Colors.black,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      "Get Sign-in code via Email",
                      style: TextStyle(
                        color: selectedOption == "Email"
                            ? Colors.white
                            : Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Security text
            const Text(
              "No password required. Your account is protected by two-factor authentication",
              style: TextStyle(
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 60),

            GestureDetector(
              onTap: (){


                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SignUpWithEmailPage(),
                  ),
                );

              },
              child: RichText(
                text: TextSpan(
                  children: [
                    const TextSpan(
                      text: "Don’t have an account? ",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                      ),
                    ),
                    TextSpan(
                      text: "Sign Up",
                      style: const TextStyle(
                        color: Colors.blue,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            )



          ],
        ),
      ),
    );
  }
}
