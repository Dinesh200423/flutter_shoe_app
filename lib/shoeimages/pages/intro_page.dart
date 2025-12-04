import 'package:flutter/material.dart';
import 'package:new_ecommerce_app/shoeimages/pages/homepage.dart';
class Intropage extends  StatelessWidget {
  const Intropage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
  child: SingleChildScrollView(
    child: Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // --- YOUR LOGO, TITLE, SUBTITLE ---
            Image.asset(
              'lib/shoeimages/pumalogo.png',
              height: 250,
            ),

            const SizedBox(height: 30),

            const Text(
              'lets get it',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),
            const Text(
              'brand new sneakers and custom kicks created with premium quality',
              style: TextStyle(fontSize: 16, color: Colors.grey),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 45),

            // =============== FIXED BUTTON ===============
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Homepage()),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[800],
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(25),
                child: const Center(
                  child: Text(
                    'Shop Now',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            // ============================================

            const SizedBox(height: 30),
          ],
        ),
      ),
    ),
  ),
),
    );
  }
}
