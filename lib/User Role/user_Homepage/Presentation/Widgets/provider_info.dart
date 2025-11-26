import 'package:flutter/material.dart';

class ProviderDetailsPage extends StatelessWidget {
  final Map<String, dynamic> provider;

  const ProviderDetailsPage({required this.provider});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          // padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              //===================== IMAGE + BACK BUTTON =====================
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(25),
                      bottomRight: Radius.circular(25),
                    ),
                    child: Image.network(
                      provider["image"],
                      height: 220,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 16,
                    left: 16,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        height: 38,
                        width: 38,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(child: Icon(Icons.arrow_back_ios, color: Colors.white)),
                      ),
                    ),
                  ),
                ],
              ),
        
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
        
                    SizedBox(height: 16),
        
                    //===================== NAME & SERVICE =====================
                    Text(provider["name"],
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    SizedBox(height: 4),
                    Text(provider["service"],
                        style: TextStyle(fontSize: 14, color: Colors.black87)),
        
                    SizedBox(height: 16),
        
                    //===================== STATS CARD (RATING, ORDERS, EXPERIENCE) =====================
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.20),
                            blurRadius: 6,
                            offset: Offset(0, 3),
                          )
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _statItem(
                            image: "assets/images/rating_image.png",
                            value: provider["rating"].toString(),
                            label: "Rating",
                          ),
                          _statItem(
                            image: "assets/images/Order_image.png",
                            value: "${provider["orders"]} Orders",
                            label: "Completed",
                          ),
                          _statItem(
                            image: "assets/images/Experience_Image.png",
                            value: "${provider["experience"]} Years",
                            label: "Experience",
                          ),
                        ],
                      ),
                    ),
        
                    SizedBox(height: 20),
        
                    //===================== SKILLS =====================
                    Text("Skills",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 10),
        
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: List.generate(provider["skills"].length, (i) {
                        return Container(
                          padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.grey.shade200,
                          ),
                          child: Text(provider["skills"][i], style: TextStyle(fontSize: 12)),
                        );
                      }),
                    ),
        
                    SizedBox(height: 20),
        
                    //===================== AVAILABLE & RATE =====================
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // LEFT COLUMN
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Available",
                                style: TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold)),
                            SizedBox(height: 8),
                            Row(
                              children: [
                                _timeBox(provider["available_from"]),
                                SizedBox(width: 6),
                                Text("To", style: TextStyle(fontSize: 12)),
                                SizedBox(width: 6),
                                _timeBox(provider["available_to"]),
                              ],
                            )
                          ],
                        ),
        
                        // RIGHT COLUMN
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Rate",
                                style: TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold)),
                            SizedBox(height: 8),
                            Container(
                              padding:
                              EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.grey.shade200,
                              ),
                              child: Text(
                                "€ ${provider["rate"]}/hour",
                                style: TextStyle(fontSize: 14),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
        
                    SizedBox(height: 20),
        
                    //===================== BIO =====================
                    Text("Bio",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 6),
                    Text(provider["bio"], style: TextStyle(fontSize: 13)),
        
                    SizedBox(height: 20),
        
                    //===================== REVIEWS HEADER =====================
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Reviews",
                            style:
                            TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        GestureDetector(
                          onTap: () {},
                          child: Text("Show all",
                              style: TextStyle(
                                  fontSize: 16,
                                  color: Color(0xFFFF5A36),
                                  fontWeight: FontWeight.bold)),
                        )
                      ],
                    ),
        
                    SizedBox(height: 14),
        
                    //===================== REVIEW LIST =====================
                    Column(
                      children: List.generate(provider["reviews"].length, (i) {
                        final review = provider["reviews"][i];
                        return _reviewCard(review);
                      }),
                    ),
        
                    SizedBox(height: 24),
        
                    //===================== BUTTONS =====================
                    _fullButton("Request Booking", filled: true, onTap: () {}),
                    SizedBox(height: 10),
                    _fullButton("Message", filled: false, onTap: () {}),
        
                    SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  //===================== WIDGET HELPERS =====================

  Widget _statItem({
    required String image,
    required String value,
    required String label,
  }) {
    return Column(
      children: [
        Container(
          width: 30,
          height: 30,
          child: Image.asset(
            image,
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }


  Widget _timeBox(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.grey.shade200,
      ),
      child: Text(text, style: TextStyle(fontSize: 12)),
    );
  }

  Widget _reviewCard(Map<String, dynamic> review) {
    double rating = review["rating"];
    int fullStars = rating.floor();

    return Container(
      margin: EdgeInsets.only(bottom: 14),
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // profile + name + date
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 14,
                    backgroundImage: NetworkImage(review["profile"]),
                  ),
                  SizedBox(width: 8),
                  Text(review["name"],
                      style:
                      TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                ],
              ),
              Text(review["date"], style: TextStyle(fontSize: 12)),
            ],
          ),

          SizedBox(height: 6),

          // stars
          Row(
            children: [
              Row(
                children: List.generate(
                  fullStars,
                      (i) => Icon(Icons.star, size: 18, color: Color(0xFFFF5A36)),
                ),
              ),
              SizedBox(width: 6),
              Text(rating.toString(), style: TextStyle(fontSize: 12)),
            ],
          ),

          SizedBox(height: 8),

          Text(
            review["comment"],
            style: TextStyle(fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _fullButton(String label,
      {required bool filled, required Function() onTap}) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: filled ? Color(0xFFFF5A36) : Colors.white,
          foregroundColor: filled ? Colors.white : Color(0xFFFF5A36),
          side: BorderSide(width: 2, color: Color(0xFFFF5A36)),
          padding: EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(label, style: TextStyle(fontSize: 16)),
      ),
    );
  }
}
