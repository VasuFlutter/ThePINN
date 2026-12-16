import 'package:flutter/material.dart';

import 'news_list_page.dart';

class SecondLoginPage extends StatefulWidget {
  const SecondLoginPage({super.key});

  @override
  State<SecondLoginPage> createState() =>
      _SecondLoginPageState();
}

class _SecondLoginPageState
    extends State<SecondLoginPage> {
  final TextEditingController phoneController =
  TextEditingController();

  bool isLoading = false;

  bool get isPhoneNumberValid {
    final phone = phoneController.text.trim();

    return phone.length == 10 &&
        RegExp(r'^[6-9]').hasMatch(phone);
  }

  Future<void> requestOtp() async {
    if (!isPhoneNumberValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Please enter a valid 10-digit phone number",
          ),
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      //----------------------------------------
      // API CALL HERE
      //----------------------------------------

      await Future.delayed(
        const Duration(seconds: 2),
      );

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const NewsListPage(),
        ),
      );

      //----------------------------------------
      // Navigate to News Page
      //----------------------------------------

      // Navigator.pushReplacement(
      //   context,
      //   MaterialPageRoute(
      //     builder: (_) => const NewsPage(),
      //   ),
      // );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString(),
          ),
        ),
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 30,
              ),

              child: Column(
                children: [
                  const SizedBox(height: 40),

                  //----------------------------------
                  // LOGO
                  //----------------------------------

                  CircleAvatar(
                    radius: 45,
                    backgroundColor:
                    Colors.red.shade100,
                    child: const Icon(
                      Icons.newspaper,
                      size: 50,
                      color: Colors.red,
                    ),
                  ),

                  const SizedBox(height: 40),

                  //----------------------------------
                  // TITLE
                  //----------------------------------

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: 5,
                      ),
                      child: Text(
                        "THE",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "PINN",
                      style: TextStyle(
                        fontSize: 80,
                        fontWeight:
                        FontWeight.bold,
                        color: Colors.red,
                        height: 0.9,
                      ),
                    ),
                  ),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: 5,
                      ),
                      child: SizedBox(
                        width: 220,
                        child: Text(
                          "POLITICAL INTELLIGENCE NEWS NARRATOR",
                          style: TextStyle(
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  //----------------------------------
                  // LOGIN TEXT
                  //----------------------------------

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Login",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  //----------------------------------
                  // PHONE FIELD
                  //----------------------------------

                  TextField(
                    controller: phoneController,
                    keyboardType:
                    TextInputType.phone,
                    maxLength: 10,

                    decoration: InputDecoration(
                      prefixText: "+91 ",
                      hintText:
                      "Enter mobile number",

                      border:
                      OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(
                          10,
                        ),
                      ),

                      counterText: "",
                    ),
                  ),

                  const SizedBox(height: 20),

                  //----------------------------------
                  // SUBMIT BUTTON
                  //----------------------------------

                  SizedBox(
                    width: double.infinity,
                    height: 50,

                    child: ElevatedButton(
                      onPressed: requestOtp,

                      style:
                      ElevatedButton.styleFrom(
                        foregroundColor:
                        Colors.white,

                        shape:
                        RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(
                            10,
                          ),
                        ),
                      ).copyWith(
                        backgroundColor:
                        WidgetStateProperty.resolveWith(
                              (states) {
                            return null;
                          },
                        ),
                      ),

                      child: Ink(
                        decoration:
                        BoxDecoration(
                          gradient:
                          const LinearGradient(
                            colors: [
                              Colors.black,
                              Colors.red,
                            ],
                          ),
                          borderRadius:
                          BorderRadius.circular(
                            10,
                          ),
                        ),
                        child: Container(
                          alignment:
                          Alignment.center,
                          child: const Text(
                            "SUBMIT",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight:
                              FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          //----------------------------------
          // LOADER
          //----------------------------------

          if (isLoading)
            Container(
              color: Colors.black45,

              child: const Center(
                child:
                CircularProgressIndicator(
                  color: Colors.white,
                ),
              ),
            ),
        ],
      ),
    );
  }
}