import 'package:flutter/material.dart';

class TransactionDetailsDialog extends StatelessWidget {
  final String transactionType;

  const TransactionDetailsDialog({super.key, required this.transactionType});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.zero,
      backgroundColor: Colors.white,
      child: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                /// Top Row - Cross button and title
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(width: 40), // keeps title centered
                    const Text(
                      "Transaction Details",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                /// Transaction Type
                Text(
                  transactionType,
                  style: const TextStyle(fontSize: 14),
                ),
                const SizedBox(height: 6),

                /// Amount
                const Text(
                  "€1,250.00",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 20),

                /// Success Container
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFDCFCE7),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.check_circle, color: Colors.green),
                      SizedBox(width: 8),
                      Text(
                        "Successful",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                /// Transaction Info Container
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Color(0xFFFF5A36)),
                  ),
                  child: Column(
                    children: const [
                      TransactionRow(label: "Transaction Type", value: "Send"),
                      SizedBox(height: 8),
                      TransactionRow(label: "DateTime", value: "21 Nov 2025, 14:35"),
                      SizedBox(height: 8),
                      TransactionRow(label: "Payment Method", value: "Credit Card"),
                      SizedBox(height: 8),
                      TransactionRow(label: "Transaction ID", value: "#1234567890"),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                /// Amount / Fee / Total Container
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Color(0xFFFF5A36)),
                  ),
                  child: Column(
                    children: const [
                      TransactionRow(label: "Amount", value: "€1,250.00"),
                      SizedBox(height: 8),
                      TransactionRow(label: "Fee", value: "€10.00"),
                      SizedBox(height: 8),
                      TransactionRow(label: "Total", value: "€1,260.00"),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                /// Download PDF Container
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Color(0xFFFF5A36)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.download),
                      SizedBox(width: 8),
                      Text(
                        "Download PDF",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Helper widget for rows
class TransactionRow extends StatelessWidget {
  final String label;
  final String value;

  const TransactionRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
