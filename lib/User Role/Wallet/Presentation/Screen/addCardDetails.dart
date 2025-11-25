import 'package:flutter/material.dart';

class AddNewCardPage extends StatefulWidget {
  const AddNewCardPage({super.key});

  @override
  State<AddNewCardPage> createState() => _AddNewCardPageState();
}

class _AddNewCardPageState extends State<AddNewCardPage> {
  String selectedPayment = "Credit Card";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Add New Card",
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Select Payment method",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            /// Payment Method Dropdown
            DropdownButtonFormField<String>(
              value: selectedPayment,
              items: const [
                DropdownMenuItem(value: "Credit Card", child: Text("Credit Card")),
                DropdownMenuItem(value: "Debit Card", child: Text("Debit Card")),
                DropdownMenuItem(value: "Other", child: Text("Other")),
              ],
              onChanged: (value) {
                setState(() {
                  selectedPayment = value!;
                });
              },
              decoration: const InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)), // Add border radius here
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)), // Match radius for focused border
                  borderSide: BorderSide(color: Color(0xFFFF5A36)),
                ),
                labelText: "Card",
                floatingLabelBehavior: FloatingLabelBehavior.never,
              ),
            ),

            const SizedBox(height: 20),

            /// Card Number
            const Text(
              "Card Number",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            TextFormField(
              keyboardType: TextInputType.number,
              maxLength: 14,
              decoration: const InputDecoration(
                hintText: "Enter 14 digit Number",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)), // Add border radius here
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)), // Match radius for focused border
                  borderSide: BorderSide(color: Color(0xFFFF5A36)),
                ),
                floatingLabelBehavior: FloatingLabelBehavior.never,
              ),
            ),

            const SizedBox(height: 20),

            /// Card Holder Name
            const Text(
              "Card Holder Name",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            TextFormField(
              keyboardType: TextInputType.name,
              decoration: const InputDecoration(
                hintText: "Enter Name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)), // Add border radius here
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)), // Match radius for focused border
                  borderSide: BorderSide(color: Color(0xFFFF5A36)),
                ),
                floatingLabelBehavior: FloatingLabelBehavior.never,
              ),
            ),

            const SizedBox(height: 20),

            /// Expiry Date and CVV
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Card Expiry Date",
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      TextFormField(
                        keyboardType: TextInputType.datetime,
                        decoration: const InputDecoration(
                          hintText: "MM/YYYY",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(12)), // Add border radius here
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(12)), // Match radius for focused border
                            borderSide: BorderSide(color: Color(0xFFFF5A36)),
                          ),
                          floatingLabelBehavior: FloatingLabelBehavior.never,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      const Text(
                        "CVV",
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      TextFormField(
                        keyboardType: TextInputType.number,
                        // maxLength: 4,
                        decoration: const InputDecoration(
                          hintText: "0000",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(12)), // Add border radius here
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(12)), // Match radius for focused border
                            borderSide: BorderSide(color: Color(0xFFFF5A36)),
                          ),
                          floatingLabelBehavior: FloatingLabelBehavior.never,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            /// Submit Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF5A36),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  // Add your submit logic here
                  Navigator.pop(context);

                },
                child: const Text(
                  "Add Card",
                  style: TextStyle(fontSize: 16,color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
