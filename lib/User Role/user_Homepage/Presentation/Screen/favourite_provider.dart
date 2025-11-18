import 'package:flutter/material.dart';

import '../Widgets/provider_info.dart';

class FavouriteProviderListPage extends StatelessWidget {
  final List<Map<String, dynamic>> providers = [
    {
      "name": "John Electric",
      "service": "Electrician",
      "rating": 4.8,
      "reviews": 120,
      "image":
      "https://images.pexels.com/photos/462234/pexels-photo-462234.jpeg",
    },
    {
      "name": "FixMaster BD",
      "service": "Repairing",
      "rating": 4.5,
      "reviews": 89,
      "image":
      "https://images.pexels.com/photos/3184301/pexels-photo-3184301.jpeg",
    },
    // Add more items here
  ];

  @override
  Widget build(BuildContext context) {
    final double itemWidth =
        (MediaQuery.of(context).size.width / 2) - 24; // spacing fix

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
          "Favourite Providers",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w400,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: Wrap(
          spacing: 12,
          runSpacing: 12,
          children: providers.map((p) {
            return Container(
              width: itemWidth,
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.15),
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// IMAGE
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      p["image"],
                      height: 120,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                  SizedBox(height: 8),

                  /// NAME
                  Text(
                    p["name"],
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  SizedBox(height: 4),

                  /// SERVICE TYPE
                  Text(
                    p["service"],
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),

                  SizedBox(height: 8),

                  /// RATING & DETAILS BUTTON
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      /// ⭐ RATING
                      Row(
                        children: [
                          Icon(
                            Icons.star,
                            size: 18,
                            color: Color(0xFFFF5A36),
                          ),
                          SizedBox(width: 4),
                          Text(
                            "${p["rating"]} (${p["reviews"]})",
                            style: TextStyle(
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),

                      /// DETAILS BUTTON
                      ElevatedButton(
                        onPressed: () {

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ProviderDetailsPage(
                                provider: {
                                  "name": "John Electric",
                                  "service": "Electrician",
                                  "image": "https://images.pexels.com/photos/462234/pexels-photo-462234.jpeg",
                                  "rating": 4.8,
                                  "orders": 150,
                                  "experience": 5,
                                  "skills": ["Sink", "Shower", "Boiler", "Toilet"],
                                  "available_from": "9:00 AM",
                                  "available_to": "5:00 PM",
                                  "rate": 35,
                                  "bio":
                                  "Experienced electrician specializing in home repairs, wiring, and installations.",
                                  "reviews": [
                                    {
                                      "name": "David",
                                      "profile":
                                      "https://randomuser.me/api/portraits/men/32.jpg",
                                      "date": "12 Jan 2025",
                                      "rating": 4.5,
                                      "comment": "Great service, very professional!"
                                    },
                                    {
                                      "name": "Ella",
                                      "profile":
                                      "https://randomuser.me/api/portraits/women/45.jpg",
                                      "date": "8 Jan 2025",
                                      "rating": 5.0,
                                      "comment": "Perfect work! Highly recommended."
                                    }
                                  ],
                                },
                              ),
                            ),
                          );

                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFFF5A36),
                          padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          "Details",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
