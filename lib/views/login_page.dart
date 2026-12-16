import 'package:flutter/material.dart';

import 'second_login_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 40, right: 40),

          child: Column(
            spacing: 1,
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const Spacer(),

              //-----------------------------------
              // THE
              //-----------------------------------
              Padding(
                padding: const EdgeInsets.only(left: 5),
                child: Text(
                  "THE",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                ),
              ),

              //-----------------------------------
              // PINN
              //-----------------------------------
              const Text(
                "PINN",
                style: TextStyle(
                  fontSize: 80,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                  height: 0.9,
                ),
              ),

              const SizedBox(height: 8),

              //-----------------------------------
              // SUBTITLE
              //-----------------------------------
              Padding(
                padding: EdgeInsets.only(left: 5),
                child: SizedBox(
                  width: 220,
                  child: Text(
                    "Political Intelligence News Narrator",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
              const SizedBox(height: 50),

              //-----------------------------------
              // MOBILE BUTTON
              //-----------------------------------
              SizedBox(
                width: double.infinity,
                height: 50,

                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const SecondLoginPage(),
                      ),
                    );
                  },

                  icon: const Icon(Icons.phone_android, color: Colors.white),

                  label: const Text(
                    "Continue with Mobile",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,

                    foregroundColor: Colors.white,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
