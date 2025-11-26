import 'package:flutter/material.dart';

class InvoiceListPage extends StatelessWidget {
  InvoiceListPage({super.key});

  // ======== DYNAMIC DATA (Replace with API data) ========
  final List<Map<String, String>> invoices = [
    {
      "invoiceNumber": "#12345",
      "date": "12 Jan 2025",
      "dueDate": "20 Jan 2025",
    },
    {
      "invoiceNumber": "#12346",
      "date": "15 Jan 2025",
      "dueDate": "23 Jan 2025",
    },
    {
      "invoiceNumber": "#12347",
      "date": "18 Jan 2025",
      "dueDate": "25 Jan 2025",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Past Invoices",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: List.generate(
            invoices.length,
                (index) {
              final invoice = invoices[index];

              return Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 5,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // ------- LEFT SIDE: TEXTS -------
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Invoice Number: ${invoice['invoiceNumber']}",
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Date: ${invoice['date']}",
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Due Date: ${invoice['dueDate']}",
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),

                        // ------- RIGHT SIDE: DOWNLOAD BUTTON -------
                        Row(
                          children: const [
                            Icon(Icons.download, color: Color(0xFFFF5A36)),
                            SizedBox(width: 6),
                            Text(
                              "Download PDF",
                              style: TextStyle(
                                fontSize: 13,
                                color: Color(0xFFFF5A36),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
