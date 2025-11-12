import 'package:flutter/material.dart';

import 'FaceAuthenticationPage.dart';
import 'Face_Varification_Done.dart';

class CreateAccountPage extends StatefulWidget {
  const CreateAccountPage({Key? key}) : super(key: key);

  @override
  State<CreateAccountPage> createState() => _CreateAccountPageState();
}

class _CreateAccountPageState extends State<CreateAccountPage> {
  final Color primaryColor = const Color(0xFFFF5A36);
  final Color greyText = Colors.grey;

  String? gender;
  String? country;
  String? maritalStatus;

  final List<String> genders = ['Male', 'Female', 'Other'];
  final List<String> countries = ['Bangladesh', 'India', 'USA', 'UK'];
  final List<String> maritalStatuses = ['Single', 'Married', 'Divorced'];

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
          "Create Account",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w400,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Profile Image Container
            Center(
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: primaryColor, width: 2),
                ),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: primaryColor, width: 1),
                  ),
                  child: Icon(Icons.camera_alt, color: primaryColor, size: 32),
                ),
              ),
            ),
            const SizedBox(height: 25),

            _buildLabel("Full Name*"),
            _buildTextField("Enter your full name"),

            _buildLabel("Date of Birth"),
            _buildTextField("Select your date of birth"),

            _buildLabel("Gender"),
            _buildDropdown(genders, gender, (value) {
              setState(() => gender = value);
            }),

            _buildLabel("Nationality"),
            _buildTextField("Enter your nationality"),

            _buildLabel("Country of Residence"),
            _buildDropdown(countries, country, (value) {
              setState(() => country = value);
            }),

            _buildLabel("Residential Address"),
            _buildTextField("Write your full address"),

            _buildLabel("Postal Address"),
            _buildTextField("Write your postal address"),

            _buildLabel("Select your ID"),
            _buildTextField("Passport"),

            _buildLabel("ID Number"),
            _buildTextField("Input your ID number"),

            _buildLabel("Marital Status"),
            _buildDropdown(maritalStatuses, maritalStatus, (value) {
              setState(() => maritalStatus = value);
            }),

            const SizedBox(height: 30),

            // Buttons Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: primaryColor, width: 2),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      backgroundColor: Colors.white,
                    ),
                    child: Text(
                      "Help",
                      style: TextStyle(
                          color: primaryColor, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const FaceAuthenticationPage(),
                        ),
                      );

                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Next",
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ---------- Widgets ----------
  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 6),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          text,
          style: TextStyle(color: greyText, fontSize: 14),
        ),
      ),
    );
  }

  Widget _buildTextField(String label) {
    return Focus(
      child: Builder(
        builder: (context) {
          final hasFocus = Focus.of(context).hasFocus;
          return TextField(
            decoration: InputDecoration(
              labelText: label,
              labelStyle: const TextStyle(fontSize: 14),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: primaryColor, width: 2),
                borderRadius: BorderRadius.circular(12),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey.shade400, width: 1),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDropdown(
      List<String> items, String? selectedValue, Function(String?) onChanged) {
    return DropdownButtonFormField<String>(
      value: selectedValue,
      decoration: InputDecoration(
        labelText: "Select",
        labelStyle: const TextStyle(fontSize: 14),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: primaryColor, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey.shade400, width: 1),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      items: items
          .map((item) =>
          DropdownMenuItem(value: item, child: Text(item)))
          .toList(),
      onChanged: onChanged,
    );
  }
}
