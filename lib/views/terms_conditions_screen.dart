import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import 'login_page.dart';

class TermsConditionsScreen extends StatefulWidget {
  const TermsConditionsScreen({super.key});

  @override
  State<TermsConditionsScreen> createState() => _TermsConditionsScreenState();
}

class _TermsConditionsScreenState extends State<TermsConditionsScreen> {
  bool isAgreed = false;

  final Uri termsUrl = Uri.parse('https://thepinn.in/dashboard/home');

  Future<void> openTerms() async {
    if (await canLaunchUrl(termsUrl)) {
      await launchUrl(termsUrl, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> continueClicked() async {
    if (!isAgreed) return;

    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('HasAcceptedTerms', true);

    if (!mounted) return;

    // Navigator.pushReplacementNamed(context, '/login');

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      body: SafeArea(
        child: Column(
          children: [
            //--------------------------------------------------
            // SCROLLABLE CONTENT
            //--------------------------------------------------
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const SizedBox(height: 40),

                    //--------------------------------------------------
                    // APP ICON
                    //--------------------------------------------------
                    CircleAvatar(
                      radius: 45,
                      backgroundColor: Colors.red.shade100,
                      child: const Icon(
                        Icons.verified_user,
                        size: 50,
                        color: Colors.red,
                      ),
                    ),

                    const SizedBox(height: 24),

                    const Text(
                      "Please read the following carefully before using the app",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 30),

                    //--------------------------------------------------
                    // PRIVACY POLICY
                    //--------------------------------------------------

                    // Card(
                    //   elevation: 3,
                    //   child: ListTile(
                    //     leading: const Icon(
                    //       Icons.privacy_tip,
                    //       color: Colors.red,
                    //     ),
                    //     title:
                    //     const Text("Privacy Policy"),
                    //     trailing: const Icon(
                    //       Icons.arrow_forward_ios,
                    //       size: 16,
                    //     ),
                    //     onTap: openTerms,
                    //   ),
                    // ),
                    Card(
                      color: Colors.red.shade50,
                      child: ListTile(
                        dense: true,
                        // reduces height
                        visualDensity: const VisualDensity(vertical: -3),
                        leading: const Icon(
                          Icons.privacy_tip,
                          color: Colors.red,
                          size: 22,
                        ),
                        title: const Text(
                          "Privacy Policy",
                          style: TextStyle(fontSize: 14),
                        ),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                        onTap: openTerms,
                      ),
                    ),

                    const SizedBox(height: 12),

                    //--------------------------------------------------
                    // TERMS
                    //--------------------------------------------------
                    Card(
                      color: Colors.red.shade50,
                      elevation: 3,
                      child: ListTile(
                        dense: true,
                        visualDensity: VisualDensity(vertical: -3),
                        leading: const Icon(
                          Icons.description,
                          color: Colors.red,
                          size: 22,
                        ),
                        title: const Text(
                          "Terms & Conditions",
                          style: TextStyle(fontSize: 14),
                        ),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                        onTap: openTerms,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            //--------------------------------------------------
            // BOTTOM SECTION
            //--------------------------------------------------
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(25),
                  topLeft: Radius.circular(25),
                ),
                boxShadow: [BoxShadow(blurRadius: 10, color: Colors.black12)],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // CheckboxListTile(
                  //   contentPadding: EdgeInsets.zero, dense: true, visualDensity: VisualDensity(vertical: -4),
                  //   activeColor: Colors.red,
                  //   value: isAgreed,
                  //   onChanged: (value) {
                  //     setState(() {
                  //       isAgreed = value ?? false;
                  //     });
                  //   },
                  //   title: const Text(
                  //     "I agree to the Terms & Conditions and Privacy Policy", style: TextStyle(fontSize: 14),
                  //   ),
                  // ),

                  // Row( spacing: 25,
                  //   crossAxisAlignment: CrossAxisAlignment.center,
                  //   children: [
                  //     Checkbox(
                  //       activeColor: Colors.red,
                  //       value: isAgreed,
                  //       onChanged: (value) {
                  //         setState(() {
                  //           isAgreed = value ?? false;
                  //         });
                  //       },
                  //     ),
                  //
                  //     const Expanded(
                  //       child: Text(
                  //         "I agree to the Terms & Conditions and Privacy Policy",
                  //         style: TextStyle(
                  //           fontSize: 13,
                  //         ),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  Row(
                    spacing: 15,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Checkbox(
                        activeColor: Colors.red,
                        value: isAgreed,
                        onChanged: (value) {
                          setState(() {
                            isAgreed = value ?? false;
                          });
                        },
                      ),

                      Expanded(
                        child: RichText(
                          text: const TextSpan(
                            style: TextStyle(fontSize: 13, color: Colors.black),
                            children: [
                              TextSpan(text: 'I agree to the '),

                              TextSpan(
                                text: 'Terms & Conditions',
                                style: TextStyle(
                                  color: Colors.red,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),

                              TextSpan(text: ' and '),

                              TextSpan(
                                text: 'Privacy Policy',
                                style: TextStyle(
                                  color: Colors.red,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: ElevatedButton(
                      onPressed: isAgreed ? continueClicked : null,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),

                      child: const Text(
                        "CONTINUE",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
