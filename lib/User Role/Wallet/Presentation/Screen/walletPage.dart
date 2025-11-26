import 'package:flutter/material.dart';

import 'OtherTransaction.dart';
import 'TopUp.dart';

class WalletPage extends StatefulWidget {
  const WalletPage({super.key});

  @override
  State<WalletPage> createState() => _WalletPageState();
}

class _WalletPageState extends State<WalletPage> {
  int selectedIndex = 0; // 0 = Top-up, 1 = Withdraw, 2 = Request

  // ======== DYNAMIC RECENT TRANSACTIONS ========
  final List<Map<String, dynamic>> transactions = [
    {
      "title": "Received €155.00",
      "subtitle": "Payment from Client",
      "time": "2 days ago",
      "isReceived": true,
    },
    {
      "title": "Sent €80.00",
      "subtitle": "Transfer to Bank",
      "time": "5 days ago",
      "isReceived": false,
    },
    {
      "title": "Received €60.00",
      "subtitle": "Refund from Vendor",
      "time": "1 week ago",
      "isReceived": true,
    },
  ];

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
          "Wallet",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// BALANCE CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Available Balance",
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "€1,250.00",
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                walletTab(
                  title: "Top Up",
                  index: 0,
                  selectedIndex: selectedIndex,
                  onTap: () {
                    setState(() => selectedIndex = 0);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const TopUpScreen()),
                    );
                  },
                ),

                const SizedBox(width: 10),

                walletTab(
                  title: "Withdraw",
                  index: 1,
                  selectedIndex: selectedIndex,
                  onTap: () {
                    setState(() => selectedIndex = 1);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const OtherTransactionsPage(transactionType: 'Withdraw',)),
                    );
                  },
                ),
              ],
            ),

            /// TOP-UP / WITHDRAW / REQUEST BUTTONS
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                walletTab(
                  title: "Send",
                  index: 2,
                  selectedIndex: selectedIndex,
                  onTap: () {
                    setState(() => selectedIndex = 0);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const OtherTransactionsPage(transactionType: 'Send',)),
                    );
                  },
                ),

                const SizedBox(width: 10),

                walletTab(
                  title: "Request",
                  index: 3,
                  selectedIndex: selectedIndex,
                  onTap: () {
                    setState(() => selectedIndex = 1);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const OtherTransactionsPage(transactionType: 'Request',)),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 30),

            /// RECENT TRANSACTIONS TITLE
            const Text(
              "Recent Transactions",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 15),

            /// TRANSACTION LIST
            Column(
              children: List.generate(
                transactions.length,
                    (index) => _transactionItem(transactions[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ======== TOP-UP / WITHDRAW / REQUEST TAB WIDGET ========
  Widget walletTab({
    required String title,
    required int index,
    required int selectedIndex,
    required VoidCallback onTap,
  }) {
    bool isSelected = selectedIndex == index;

    return InkWell(
      borderRadius: BorderRadius.circular(15),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFF5A36) : const Color(0xFFF9F9F9),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: const Color(0xFFFF5A36),
            width: 1,
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.white : const Color(0xFFFF5A36),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }


  // ======== TRANSACTION ITEM ========
  Widget _transactionItem(Map<String, dynamic> data) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              // CIRCLE ICON
              Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Icon(
                  data["isReceived"] ? Icons.arrow_downward : Icons.arrow_upward,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(width: 12),

              // TEXTS
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data["title"],
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    data["subtitle"],
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ],
          ),

          // TIME
          Text(
            data["time"],
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}
