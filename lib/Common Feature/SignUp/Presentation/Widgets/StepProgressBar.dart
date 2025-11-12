import 'package:flutter/material.dart';

class StepProgressBar extends StatelessWidget {
  const StepProgressBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Color activeColor = const Color(0xFF2E8BFF); // blue

    return Column(
      children: [
        // // Top horizontal line
        // Container(
        //   height: 2,
        //   color: activeColor,
        //   width: double.infinity,
        // ),
        // const SizedBox(height: 10),

        // Step indicators
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildStep(activeColor, "1", "Registration", true),
            Container(width: 60, height: 2, color: activeColor),
            _buildStep(activeColor, "2", "FaceID", true),
          ],
        ),
      ],
    );
  }

  Widget _buildStep(Color color, String number, String label, bool isActive) {
    return Column(
      children: [
        CircleAvatar(
          radius: 16,
          backgroundColor: isActive ? color : Colors.grey.shade300,
          child: Text(
            number,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: isActive ? Colors.black87 : Colors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
