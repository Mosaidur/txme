import 'package:flutter/material.dart';

import '../../../../User Role/user_Homepage/Presentation/Screen/UserHomePage.dart';

class VerificationDonePage extends StatelessWidget {
  const VerificationDonePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // Success Icon
              const Icon(
                Icons.verified_sharp,
                color: Color(0xFFFF5A36),
                size: 120,
              ),

              const SizedBox(height: 30),

              // Success Message
              const Text(
                "Verification Successful!",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 40),

              // Continue Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // TODO: Navigate to next page or home screen

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const UserHomePage (),
                      ),
                    );


                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF5A36),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Continue",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}

