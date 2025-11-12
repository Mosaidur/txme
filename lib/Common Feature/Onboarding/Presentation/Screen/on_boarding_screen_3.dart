import 'package:flutter/material.dart';

import '../../../../Service Provider Role/provider_homepage/Presentation/Screen/ServiceProviderHomePage.dart';
import '../../../../User Role/user_Homepage/Presentation/Screen/UserHomePage.dart';
import '../../../Sing_in_Screen/Presentation/Screen/SignInBiometrics.dart';

class OnboardingScreen3 extends StatefulWidget {
  const OnboardingScreen3({super.key});

  @override
  State<OnboardingScreen3> createState() => _OnboardingScreen3State();
}

class _OnboardingScreen3State extends State<OnboardingScreen3> {
  String selectedRole = "User";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            const SizedBox(height: 20),

            // Full Width Image
            SizedBox(
              width: double.infinity,
              child: Image.asset(
                "assets/images/On_boarding_Screen_Image.jpg",
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            // Logo Image 150
            SizedBox(
              height: 150,
              child: Image.asset(
                "assets/images/Txme_logo.png",
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 20),

            // Texts
            const Text(
              "Txme, Reclaim Yours",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 10),

            const Text(
              "Join as a",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            // Role Selection Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // USER BUTTON
                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedRole = "User";
                    });

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const UserHomePage (),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 40),
                    decoration: BoxDecoration(
                      color: selectedRole == "User"
                          ? const Color(0xFFFF5A36)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: selectedRole == "User"
                            ? Colors.transparent
                            : const Color(0xFF3A7DFF),
                        width: 1.5,
                      ),
                    ),
                    child: Text(
                      "User",
                      style: TextStyle(
                        color:
                        selectedRole == "User" ? Colors.white : Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 20),

                // PROVIDER BUTTON
                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedRole = "Provider";
                    });

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ServiceProviderHomePage(),
                      ),
                    );
                  },

                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 30),
                    decoration: BoxDecoration(
                      color: selectedRole == "Provider"
                          ? const Color(0xFFFF5A36)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: selectedRole == "Provider"
                            ? Colors.transparent
                            : const Color(0xFF3A7DFF),
                        width: 1.5,
                      ),
                    ),
                    child: Text(
                      "Provider",
                      style: TextStyle(
                        color: selectedRole == "Provider"
                            ? Colors.white
                            : Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // const Spacer(),
            const SizedBox(
              height: 20,
            ),

            // NEXT BUTTON
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20,top: 10, bottom: 10),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF5A36),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {


                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SignInBiometricsPage(),
                      ),
                    );


                  },
                  child: const Text(
                    "Next",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(
              height: 30,
            )

          ],
        ),
      ),
    );
  }
}

