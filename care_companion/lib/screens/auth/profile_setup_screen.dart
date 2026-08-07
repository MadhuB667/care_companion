import 'package:flutter/material.dart';

import '../home/main_navigation_screen.dart';

class ProfileSetupScreen extends StatelessWidget {
  const ProfileSetupScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFFFFF8F8),

      body: SafeArea(

        child: Stack(

          children: [

            /// MAIN CONTENT

            SingleChildScrollView(

              padding: const EdgeInsets.fromLTRB(
                24,
                20,
                24,
                140,
              ),

              child: Column(

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  /// TOP BAR

                  Row(

                    children: [

                      IconButton(

                        onPressed: () {
                          Navigator.pop(context);
                        },

                        icon: const Icon(
                          Icons.arrow_back,
                          color: Color(0xFF964261),
                        ),
                      ),

                      const Text(

                        "CareCompanion",

                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF964261),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  /// TITLE

                  const Text(

                    "Profile Setup",

                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(

                    "Let's personalize your care journey.",

                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 40),

                  /// PROFILE IMAGE

                  Center(

                    child: Stack(

                      children: [

                        Container(

                          width: 130,
                          height: 130,

                          decoration: BoxDecoration(

                            color: Colors.white,

                            borderRadius: BorderRadius.circular(65),

                            boxShadow: [

                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.05),
                                blurRadius: 12,
                              ),
                            ],
                          ),

                          child: const Icon(
                            Icons.person,
                            size: 70,
                            color: Color(0xFF964261),
                          ),
                        ),

                        Positioned(

                          bottom: 0,
                          right: 0,

                          child: Container(

                            width: 42,
                            height: 42,

                            decoration: BoxDecoration(

                              color: const Color(0xFF964261),

                              borderRadius: BorderRadius.circular(21),
                            ),

                            child: const Icon(
                              Icons.camera_alt,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  const Center(

                    child: Text(

                      "UPLOAD PROFILE PICTURE (OPTIONAL)",

                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                        color: Colors.black54,
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  /// FULL NAME

                  buildLabel("FULL NAME *"),

                  const SizedBox(height: 10),

                  buildTextField(
                    hint: "Enter your full name",
                  ),

                  const SizedBox(height: 24),

                  /// AGE + BLOOD GROUP

                  Row(

                    children: [

                      Expanded(

                        child: Column(

                          crossAxisAlignment:
                              CrossAxisAlignment.start,

                          children: [

                            buildLabel("AGE *"),

                            const SizedBox(height: 10),

                            buildTextField(
                              hint: "Years",
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 16),

                      Expanded(

                        child: Column(

                          crossAxisAlignment:
                              CrossAxisAlignment.start,

                          children: [

                            buildLabel("BLOOD GROUP *"),

                            const SizedBox(height: 10),

                            buildDropdown(),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  /// EMAIL

                  buildLabel("EMAIL ADDRESS (OPTIONAL)"),

                  const SizedBox(height: 10),

                  buildTextField(
                    hint: "example@email.com",
                  ),

                  const SizedBox(height: 40),

                  /// LOCATION CARD

                  Container(

                    padding: const EdgeInsets.all(24),

                    decoration: BoxDecoration(

                      color: Colors.white,

                      borderRadius: BorderRadius.circular(28),

                      boxShadow: [

                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 12,
                        ),
                      ],
                    ),

                    child: Column(

                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        Row(

                          children: [

                            Container(

                              width: 50,
                              height: 50,

                              decoration: BoxDecoration(

                                color: const Color(0xFFFDF1F4),

                                borderRadius:
                                    BorderRadius.circular(14),
                              ),

                              child: const Icon(
                                Icons.location_on,
                                color: Color(0xFF006A63),
                              ),
                            ),

                            const SizedBox(width: 16),

                            const Expanded(

                              child: Column(

                                crossAxisAlignment:
                                    CrossAxisAlignment.start,

                                children: [

                                  Text(

                                    "Location Permissions",

                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),

                                  Text(

                                    "(OPTIONAL)",

                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.black54,
                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        const Text(

                          "Enable location helps us instantly find nearby clinics, emergency centers, and wellness specialists tailored to your area.",

                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.black54,
                            height: 1.5,
                          ),
                        ),

                        const SizedBox(height: 24),

                        SizedBox(

                          width: double.infinity,

                          child: ElevatedButton(

                            onPressed: () {},

                            style: ElevatedButton.styleFrom(

                              backgroundColor:
                                  const Color(0xFF006A63),

                              padding:
                                  const EdgeInsets.symmetric(
                                vertical: 18,
                              ),

                              shape:
                                  RoundedRectangleBorder(

                                borderRadius:
                                    BorderRadius.circular(18),
                              ),
                            ),

                            child: const Text(

                              "Enable Location",

                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  /// SECURITY INFO

                  Container(

                    padding: const EdgeInsets.all(20),

                    decoration: BoxDecoration(

                      color: const Color(0xFFFFF0F2),

                      borderRadius: BorderRadius.circular(24),

                      border: Border.all(
                        color: const Color(0xFFF4B6C2),
                      ),
                    ),

                    child: Row(

                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        const Icon(
                          Icons.verified_user,
                          color: Color(0xFF964261),
                        ),

                        const SizedBox(width: 16),

                        const Expanded(

                          child: Column(

                            crossAxisAlignment:
                                CrossAxisAlignment.start,

                            children: [

                              Text(

                                "Your data is secure",

                                style: TextStyle(
                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),

                              SizedBox(height: 6),

                              Text(

                                "We use industry-standard encryption to ensure your personal health data stays private and accessible only to you.",

                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black54,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            /// FIXED BOTTOM BUTTON

            Positioned(

              left: 24,
              right: 24,
              bottom: 24,

              child: SizedBox(

                width: double.infinity,

                child: ElevatedButton(

                  onPressed: () {

                    Navigator.pushReplacement(

                      context,

                      MaterialPageRoute(
                        builder: (context) =>
                            const MainNavigationScreen(),
                      ),
                    );
                  },

                  style: ElevatedButton.styleFrom(

                    backgroundColor:
                        const Color(0xFF964261),

                    padding: const EdgeInsets.symmetric(
                      vertical: 20,
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(22),
                    ),
                  ),

                  child: const Text(

                    "Complete Setup",

                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildLabel(String text) {

    return Text(

      text,

      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        letterSpacing: 1,
        color: Colors.black54,
      ),
    );
  }

  Widget buildTextField({
    required String hint,
  }) {

    return TextField(

      decoration: InputDecoration(

        hintText: hint,

        filled: true,

        fillColor: Colors.white,

        border: OutlineInputBorder(

          borderRadius: BorderRadius.circular(20),

          borderSide: BorderSide.none,
        ),

        contentPadding:
            const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),
      ),
    );
  }

  Widget buildDropdown() {

    return DropdownButtonFormField<String>(

      decoration: InputDecoration(

        filled: true,

        fillColor: Colors.white,

        border: OutlineInputBorder(

          borderRadius: BorderRadius.circular(20),

          borderSide: BorderSide.none,
        ),

        contentPadding:
            const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 4,
        ),
      ),

      hint: const Text("Select"),

      items: const [

        DropdownMenuItem(
          value: "A+",
          child: Text("A+"),
        ),

        DropdownMenuItem(
          value: "B+",
          child: Text("B+"),
        ),

        DropdownMenuItem(
          value: "O+",
          child: Text("O+"),
        ),

        DropdownMenuItem(
          value: "AB+",
          child: Text("AB+"),
        ),
      ],

      onChanged: (value) {},
    );
  }
}