import 'package:flutter/material.dart';

class BookingSchedulePage extends StatefulWidget {
  const BookingSchedulePage({super.key});

  @override
  State<BookingSchedulePage> createState() => _BookingSchedulePageState();
}

class _BookingSchedulePageState extends State<BookingSchedulePage> {
  int selectedIndex = 2; // today index

  /// --------- JSON DATA (Replace with API) ----------
  List<Map<String, dynamic>> dates = [
    {"day": 18, "week": "Mo"},
    {"day": 19, "week": "Tu"},
    {"day": 20, "week": "We"},
    {"day": 21, "week": "Th"},
    {"day": 22, "week": "Fr"},
    {"day": 23, "week": "Sa"},
    {"day": 24, "week": "Su"},
  ];

  /// SCHEDULE (All dynamically displayed based on selected date)
  Map<String, dynamic> scheduleJson = {
    "21": [
      {"time": 8, "status": "Booked"},
      {"time": 9, "status": "Booked"},
      {"time": 11, "status": "Not available"},
      {"time": 14, "status": "Not available"},
    ],
    "20": [
      {"time": 10, "status": "Booking request"},
    ],
    "18": [],
  };

  Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case "booked":
        return const Color(0xFFFF5A36);
      case "not available":
        return const Color(0xFF1A2434);
      case "booking request":
        return const Color(0xFFFFC107);
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    int selectedDay = dates[selectedIndex]["day"];
    List daySchedules = scheduleJson["$selectedDay"] ?? [];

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
          " ",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w400,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const SizedBox(height: 16),

            /// ------------------ DATE SCROLLER ------------------
            SizedBox(
              height: 80.0,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                itemCount: dates.length,
                itemBuilder: (context, index) {
                  bool isSelected = index == selectedIndex;

                  return GestureDetector(
                    onTap: () {
                      setState(() => selectedIndex = index);
                    },
                    child: Container(
                      width: 55.0,
                      margin: const EdgeInsets.symmetric(horizontal: 8.0),
                      padding: const EdgeInsets.all(10.0),
                      decoration: BoxDecoration(
                        color: isSelected ? const Color(0xFFFF5A36) : Colors.transparent,
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      child: Column(
                        children: [
                          Text(
                            dates[index]["day"].toString(),
                            style: TextStyle(
                              fontSize: 18.0,
                              fontWeight: FontWeight.bold,
                              color: isSelected ? Colors.white : Colors.black,
                            ),
                          ),
                          const SizedBox(height: 4.0),
                          Text(
                            dates[index]["week"],
                            style: TextStyle(
                              fontSize: 14.0,
                              color: isSelected ? Colors.white : Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 4.0),

                          /// DOT INDICATOR
                          if (isSelected)
                            Container(
                              width: 6.0,
                              height: 6.0,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16.0),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                "Schedule Today",
                style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 16.0),

            /// ------------------ SCHEDULE AREA ------------------
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding: const EdgeInsets.only(left: 10, right: 10),
                  child: Row(
                    children: [

                      /// Hours Column
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: List.generate(
                          9,
                              (i) {
                            int hour = 8 + i;
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 18.0),
                              child: Text(
                                "${hour.toString().padLeft(2, '0')}.00",
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 13.0,
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      const SizedBox(width: 20.0),

                      /// ---- Bookings Column (Auto stacked by overlap) ----
                      SizedBox(
                        width: 250.0, // scrollable width
                        child: Stack(
                          children: daySchedules.map((item) {
                            double top = (item["time"] - 8) * 55.0; // <-- FIX: int -> double

                            return Positioned(
                              top: top,
                              left: 0.0,
                              child: Container(
                                width: 160.0,
                                padding: const EdgeInsets.all(12.0),
                                margin: const EdgeInsets.only(bottom: 12.0),
                                decoration: BoxDecoration(
                                  color: getStatusColor(item["status"]),
                                  borderRadius: BorderRadius.circular(14.0),
                                ),
                                child: Text(
                                  item["status"],
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16.0),

            /// ------------------ CONFIRM BUTTON ------------------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF5A36),
                    padding: const EdgeInsets.symmetric(vertical: 14.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text(
                    "Confirm Booking",
                    style: TextStyle(fontSize: 16.0, color: Colors.white),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20.0),
          ],
        ),
      ),
    );
  }
}
