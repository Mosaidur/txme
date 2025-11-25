import 'package:flutter/material.dart';

import 'ScheduleBookingPage.dart';

class AppointmentsPage extends StatelessWidget {
  AppointmentsPage({super.key});

  /// ------- SAMPLE JSON DATA (Replace with API) -------
  final List<Map<String, dynamic>> appointments = [
    {
      "name": "John Doe",
      "image": "https://i.pravatar.cc/150?img=1",
      "date": "8 Feb 2025",
      "description": "Consultation appointment.",
      "status": "pending",
    },
    {
      "name": "Sarah Parker",
      "image": "https://i.pravatar.cc/150?img=3",
      "date": "12 Feb 2025",
      "description": "Follow-up discussion.",
      "status": "confirmed",
    },
    {
      "name": "Michael Smith",
      "image": "https://i.pravatar.cc/150?img=4",
      "date": "5 Feb 2025",
      "description": "User cancelled the appointment.",
      "status": "cancelled",
    }
  ];

  /// STATUS COLOR LOGIC
  Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case "pending":
        return Colors.purple;
      case "confirmed":
        return Colors.green;
      case "cancelled":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  /// ------ Appointment Card Widget ------
  Widget buildAppointmentCard(Map<String, dynamic> item, BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BookingSchedulePage(),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Profile Image
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: NetworkImage(item["image"]),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(width: 12),

            /// Name + Date + Description
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item["name"],
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    "Booking Date: ${item["date"]}",
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    item["description"],
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),

            /// Status Badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: getStatusColor(item["status"]),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                item["status"].toString().toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  /// ------ Category Section ------
  Widget buildSection(String title, List<Map<String, dynamic>> items, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Title
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        /// If no bookings
        if (items.isEmpty)
          const Padding(
            padding: EdgeInsets.only(bottom: 20),
            child: Text(
              "No bookings",
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
          ),

        /// Appointment Cards
        ...items.map((e) => buildAppointmentCard(e, context)).toList(),

        const SizedBox(height: 20),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    /// Filtering JSON Data
    final pending = appointments.where((e) => e["status"] == "pending").toList();
    final confirmed = appointments.where((e) => e["status"] == "confirmed").toList();
    final cancelled = appointments.where((e) => e["status"] == "cancelled").toList();

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Appointments",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w400,
          ),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildSection("Pending", pending, context),
            buildSection("Confirmed", confirmed, context),
            buildSection("Cancelled", cancelled, context),
          ],
        ),
      ),
    );
  }
}
