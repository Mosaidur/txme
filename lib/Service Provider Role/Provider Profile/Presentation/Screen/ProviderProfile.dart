import 'package:flutter/material.dart';
import 'package:txme/User%20Role/Profile/Presentation/Screen/pastInvoice.dart';
import 'package:txme/User%20Role/Wallet/Presentation/Screen/walletPage.dart';

import '../../../../Service Provider Role/provider_homepage/Presentation/Screen/ServiceProviderHomePage.dart';
import '../../../../User Role/Profile/Presentation/Screen/EditProfile.dart';
import '../../../../User Role/Profile/Presentation/Screen/NotificationPage.dart';
import '../../../../User Role/Profile/Presentation/Screen/VerificationPage.dart';
import '../../../../User Role/Profile/Presentation/Widgets/CustomLogoutPopup.dart';
import '../../../../User Role/user_Homepage/Presentation/Screen/UserHomePage.dart';


class ProviderProfilePage extends StatelessWidget {
  const ProviderProfilePage ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false, // Hides back button
        title: const Text(
          "My Profile",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),


      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// PROFILE HEADER
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 45,
                  backgroundImage: NetworkImage(
                    "https://i.pravatar.cc/300",
                  ),
                ),

                const SizedBox(width: 20,),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    const Text(
                      "Mahram",
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      softWrap: true,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "Electrician",
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      softWrap: true,
                      style: TextStyle(
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.star, size: 18, color: Colors.orange),
                        SizedBox(width: 5),
                        Text(
                          "4.5",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 22),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFFF5A36), width: 1), // Border color
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _statItem(
                    image: "assets/images/rating_image.png",
                    value: "€355",
                    label: "Rating",
                  ),
                  _statItem(
                    image: "assets/images/Order_image.png",
                    value: "2 Orders",
                    label: "Completed",
                  ),
                  _statItem(
                    image: "assets/images/Experience_Image.png",
                    value: "4 Years",
                    label: "Experience",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            /// SECTION TITLE
            const Text(
              "Profile information",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),

            GestureDetector(
              onTap: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const EditProfilePage(),
                  ),
                );

              },
              child: menuItem(
                icon: Icons.person_outline,
                title: "Edit Profile",
              ),
            ),

            GestureDetector(
              onTap: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const VerificationPage (),
                  ),
                );

              },
              child: menuItem(
                icon: Icons.work,
                title: "Profession",
              ),
            ),

            GestureDetector(
              onTap: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const VerificationPage (),
                  ),
                );

              },
              child: menuItem(
                icon: Icons.verified_user_outlined,
                title: "Verification",
              ),
            ),
            menuItem(
              icon: Icons.fingerprint,
              title: "Setup FaceID",
            ),
            GestureDetector(
              onTap: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const WalletPage (),
                  ),
                );

              },
              child: menuItem(
                icon: Icons.wallet,
                title: "Wallet",
              ),
            ),

            const SizedBox(height: 20),

            /// GENERAL PREFERENCES
            const Text(
              "General Preferences",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),

            GestureDetector(
              onTap: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const NotificationSettings (),
                  ),
                );

              },
              child: menuItem(
                icon: Icons.notifications_none,
                title: "Notification",
              ),
            ),
            GestureDetector(
              onTap: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>  InvoiceListPage (),
                  ),
                );
              },
              child: menuItem(
                icon: Icons.history,
                title: "Past Invoices",
              ),
            ),

            faqItem(),
            logoutItem(context),

            const SizedBox(height: 20),

            /// SWITCH MODE
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.sync_alt, color: Colors.blue),
                SizedBox(width: 6),
                Text(
                  "Change to Service Provider Mode",
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// SWITCH BUTTON
            GestureDetector(
              onTap: (){
                Navigator.pushReplacement(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) => const UserHomePage(),
                    transitionsBuilder: (context, animation, secondaryAnimation, child) {
                      const begin = Offset(1.0, 0.0); // start from right
                      const end = Offset.zero;        // end at current position
                      const curve = Curves.ease;

                      var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

                      return SlideTransition(
                        position: animation.drive(tween),
                        child: child,
                      );
                    },
                  ),
                );
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.redAccent),
                ),
                child: const Center(
                  child: Text(
                    "Switch",
                    style: TextStyle(
                      color: Colors.redAccent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  /// MENU ITEM WIDGET
  Widget menuItem({required IconData icon, required String title}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, size: 26, color: Colors.blue),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Color(0xFFFF5A36),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.arrow_forward_ios,
                size: 16, color: Colors.white),
          ),
        ],
      ),
    );
  }

  /// FAQ Item (Special Style)
  Widget faqItem() {
    return Container(
      margin: const EdgeInsets.only(top: 12, bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xffF5F9FB),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        children: [
          Icon(Icons.help_outline, color: Colors.blue, size: 26),
          SizedBox(width: 14),
          Expanded(
            child: Text(
              "FAQ (THIS IS LINKED WITH TXME FAQ)",
              style: TextStyle(
                color: Color(0xFFFF5A36),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// LOGOUT ITEM
  Widget logoutItem(BuildContext context) {
    return GestureDetector(
      onTap: (){

        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => const CustomLogoutPopup(),
        );

      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xffF5F9FB),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Row(
          children: [
            Icon(Icons.logout, color: Color(0xFFFF5A36), size: 26),
            SizedBox(width: 14),
            Text(
              "Logout",
              style: TextStyle(
                color: Color(0xFFFF5A36),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// -------------------- _statItem Widget --------------------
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
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
          ),
        ),
      ],
    );
  }

}
