import 'package:flutter/material.dart';

import '../Screen/ServiceProviderList.dart';

class ServiceFilterScreen extends StatefulWidget {
  @override
  _ServiceFilterScreenState createState() => _ServiceFilterScreenState();
}

class _ServiceFilterScreenState extends State<ServiceFilterScreen> {
  // Service Type
  String selectedServiceType = "All";
  List<String> serviceOptions = ["All", "Wiring", "Repairs", "Emergency", "Installations"];

  // Language
  String selectedLanguage = "English";
  List<String> languages = ["English", "Bangla", "Hindi"];

  // Service Timing
  TimeOfDay fromTime = TimeOfDay(hour: 9, minute: 0);
  TimeOfDay toTime = TimeOfDay(hour: 13, minute: 0);

  // Date
  DateTime selectedDate = DateTime.now();

  // Rating
  double rating = 0;

  // Pricing
  double price = 10;

  // Location Radius
  double radius = 5;

  // Postal Code
  TextEditingController postalCodeController = TextEditingController();

  void _clearAll() {
    setState(() {
      selectedServiceType = "All";
      selectedLanguage = "English";
      fromTime = TimeOfDay(hour: 9, minute: 0);
      toTime = TimeOfDay(hour: 13, minute: 0);
      selectedDate = DateTime.now();
      rating = 0;
      price = 10;
      radius = 5;
      postalCodeController.clear();
    });
  }

  Future<void> _pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2023),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: ThemeData(
            primaryColor: Color(0xFFFF5A36),
            colorScheme: ColorScheme.light(primary: Color(0xFFFF5A36)),
            buttonTheme: ButtonThemeData(textTheme: ButtonTextTheme.primary),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  Future<void> _pickTime({required bool isFrom}) async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: isFrom ? fromTime : toTime,
    );

    if (picked != null) {
      setState(() {
        if (isFrom) {
          fromTime = picked;
        } else {
          toTime = picked;
        }
      });
    }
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
          "Search Filter",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w400,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Service Type
            Text("Service Type", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            SizedBox(height: 8),
            TextField(
              decoration: InputDecoration(
                labelText: "Electrician",
                floatingLabelBehavior: FloatingLabelBehavior.never, // keeps label static
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.search, color: Colors.white),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFFFF5A36)),
                  borderRadius: BorderRadius.circular(12),
                ),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: serviceOptions.map((service) {
                bool isSelected = selectedServiceType == service;
                return ChoiceChip(
                  label: Text(service),
                  selected: isSelected,
                  selectedColor: Color(0xFFFF5A36),
                  backgroundColor: Colors.grey[200],
                  labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black),
                  onSelected: (selected) {
                    setState(() {
                      selectedServiceType = service;
                    });
                  },
                );
              }).toList(),
            ),

            SizedBox(height: 16),
            // Language
            Text("Choose Language", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: selectedLanguage,
              decoration: InputDecoration(
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFFFF5A36)),
                ),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              items: languages.map((lang) => DropdownMenuItem(value: lang, child: Text(lang))).toList(),
              onChanged: (val) {
                setState(() {
                  selectedLanguage = val!;
                });
              },
            ),

            SizedBox(height: 16),
            // Service Timing
            Text("Service Timing", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("From", style: TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(height: 4),
                      TextField(
                        readOnly: true,
                        onTap: () => _pickTime(isFrom: true),
                        decoration: InputDecoration(
                          hintText: fromTime.format(context),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFFFF5A36)),
                          ),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("To", style: TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(height: 4),
                      TextField(
                        readOnly: true,
                        onTap: () => _pickTime(isFrom: false),
                        decoration: InputDecoration(
                          hintText: toTime.format(context),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFFFF5A36)),
                          ),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 16),
            // Date Picker
            TextField(
              readOnly: true,
              onTap: _pickDate,
              decoration: InputDecoration(
                hintText: "${selectedDate.toLocal()}".split(' ')[0],
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFFFF5A36)),
                ),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),

            SizedBox(height: 16),
            // Rating
            Text("Rating", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Slider(
              value: rating,
              min: -5,
              max: 5,
              divisions: 10,
              label: rating.toStringAsFixed(1),
              activeColor: Color(0xFFFF5A36),
              onChanged: (val) {
                setState(() {
                  rating = val;
                });
              },
            ),
            Text("Selected Rating: ${rating.toStringAsFixed(1)}"),

            SizedBox(height: 16),
            // Pricing
            Text("Pricing (\$)", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Slider(
              value: price,
              min: 10,
              max: 500,
              divisions: 49,
              label: "\$${price.toStringAsFixed(0)}",
              activeColor: Color(0xFFFF5A36),
              onChanged: (val) {
                setState(() {
                  price = val;
                });
              },
            ),
            Text("Selected Price: \$${price.toStringAsFixed(0)}"),

            SizedBox(height: 16),
            // Location
            Text("Location Radius (KM)", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Slider(
              value: radius,
              min: 0,
              max: 60,
              divisions: 60,
              label: "${radius.toStringAsFixed(0)} KM",
              activeColor: Color(0xFFFF5A36),
              onChanged: (val) {
                setState(() {
                  radius = val;
                });
              },
            ),
            Text("Selected Radius: ${radius.toStringAsFixed(0)} KM"),

            SizedBox(height: 16),
            // Postal Code
            TextField(
              controller: postalCodeController,
              decoration: InputDecoration(
                labelText: "Input your postal code",
                floatingLabelBehavior: FloatingLabelBehavior.never, // keeps label static
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFFFF5A36)),
                ),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),

            SizedBox(height: 24),
            // Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _clearAll,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFFFEFEB),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text("Clear ALL",
                        style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // Navigate to Home Screen
                      // Navigator.pop(context);

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>  ServiceProviderListPage(),
                        ),
                      );



                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFFF5A36),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text("Apply Filters",
                    style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 30,)

          ],
        ),
      ),
    );
  }
}
