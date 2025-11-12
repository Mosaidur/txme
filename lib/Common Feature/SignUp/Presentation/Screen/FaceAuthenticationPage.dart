import 'package:flutter/material.dart';

import '../../../Sing_in_Screen/Presentation/Screen/VerificationDonePage.dart';
import '../Widgets/StepProgressBar.dart';
import 'Face_Varification_Done.dart';
import 'Verify_your_idenity.dart';

class FaceAuthenticationPage extends StatefulWidget {
  const FaceAuthenticationPage({Key? key}) : super(key: key);

  @override
  State<FaceAuthenticationPage> createState() => _FaceAuthenticationPageState();
}

class _FaceAuthenticationPageState extends State<FaceAuthenticationPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  final Color primaryColor = const Color(0xFF2E8BFF); // blue
  final Color cancelColor = const Color(0xFFFF5A36); // orange-red

  @override
  void initState() {
    super.initState();
    _controller =
    AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..repeat(reverse: true);
    _animation = Tween<double>(begin: 0.85, end: 1.1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "Set Your Face ID",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w400,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // const SizedBox(height: 20),

              Image.asset(
                'assets/images/Progressive_bar.png',
                width: double.infinity,
                // height: 120,
                // color: primaryColor,
              ),

              const SizedBox(height: 20),

              const Text(
                "Face Authentication",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "Please align your face within the frame\nfor secure authentication.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey.shade600,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 60),

              // Animated face icon
              Center(
                child: ScaleTransition(
                  scale: _animation,
                  child: Container(
                    width: 220,
                    height: 220,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: primaryColor, width: 3),
                    ),
                    child: Center(
                      child: Image.asset(
                        'assets/images/face_id.png',
                        width: 120,
                        height: 120,
                        color: primaryColor,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 60),

              // Scanning indicator
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.center,
              //   children: [
              //     const CircularProgressIndicator(),
              //     const SizedBox(width: 12),
              //     Text(
              //       "Scanning...",
              //       style: TextStyle(
              //         fontSize: 16,
              //         color: Colors.grey.shade700,
              //         fontWeight: FontWeight.w500,
              //       ),
              //     ),
              //   ],
              // ),

              const SizedBox(height: 80),

              // Cancel button
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: cancelColor, width: 2),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    "Cancel",
                    style: TextStyle(
                      color: cancelColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {

                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(
                    //     builder: (context) => const FaceVerificationDonePage(),
                    //   ),
                    // );

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const VerifyYourIdentity(),
                      ),
                    );

                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: cancelColor,
                    side: BorderSide(color: cancelColor, width: 2),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    "Skip",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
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
