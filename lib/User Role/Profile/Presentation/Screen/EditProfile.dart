import 'package:flutter/material.dart';

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Edit Profile",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _inputLabel("Name"),
            _inputField("Kathrine Jose"),

            const SizedBox(height: 15),
            _inputLabel("Email"),
            _inputField("kjose@gmail.com", keyboardType: TextInputType.emailAddress),

            const SizedBox(height: 15),
            _inputLabel("Country"),
            _countryDropdown(),

            const SizedBox(height: 15),
            _inputLabel("Phone number"),
            _phoneInput(),

            const SizedBox(height: 15),
            _inputLabel("Address"),
            _inputField("Keizersgracht 123, Amsterdam"),

            const SizedBox(height: 15),
            _inputLabel("Bio"),
            _bioInput(),

            const SizedBox(height: 25),
            _updateButton(),

            const SizedBox(height: 20),
            const Text(
              "We have sent a verification code to your email. Please check and enter the code here.",
              style: TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }

  // Label
  Widget _inputLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        label,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
      ),
    );
  }

  // Normal Input Field
  Widget _inputField(String hint, {TextInputType keyboardType = TextInputType.text}) {
    return TextField(
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.orange, width: 1.5),
        ),
      ),
    );
  }

  // Country Dropdown
  Widget _countryDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton(
          value: "Netherland",
          items: const [
            DropdownMenuItem(value: "Netherland", child: Text("Netherland")),
            DropdownMenuItem(value: "Germany", child: Text("Germany")),
            DropdownMenuItem(value: "Belgium", child: Text("Belgium")),
          ],
          onChanged: (value) {},
        ),
      ),
    );
  }

  // Phone Number Input
  Widget _phoneInput() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: Row(
        children: [
          const Text("🇳🇱"),
          const SizedBox(width: 10),
          const Text("+31"),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: "20 123 4567",
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Bio Input
  Widget _bioInput() {
    return TextField(
      maxLines: 4,
      decoration: InputDecoration(
        hintText: "Tell more about yourself",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  // Update Button
  Widget _updateButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFFFF5A36),
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          "Update",
          style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
