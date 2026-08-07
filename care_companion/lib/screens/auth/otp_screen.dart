import 'package:flutter/material.dart';
import 'profile_setup_screen.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.white,

      body: SafeArea(

        child: Padding(

          padding: const EdgeInsets.all(24),

          child: Column(

            crossAxisAlignment: CrossAxisAlignment.center,

            children: [

              const SizedBox(height: 40),

              /// ICON

              Container(

                width: 100,
                height: 100,

                decoration: BoxDecoration(

                  color: const Color(0xFFFDF1F4),

                  borderRadius: BorderRadius.circular(28),

                  boxShadow: [

                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 12,
                    ),
                  ],
                ),

                child: const Icon(
                  Icons.lock,
                  color: Color(0xFF964261),
                  size: 50,
                ),
              ),

              const SizedBox(height: 30),

              /// TITLE

              const Text(

                "OTP Verification",

                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF964261),
                ),
              ),

              const SizedBox(height: 10),

              const Text(

                "Enter the verification code sent to your mobile number.",

                textAlign: TextAlign.center,

                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 60),

              /// OTP BOXES

              Row(

                mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                children: List.generate(

                  4,

                  (index) => Container(

                    width: 65,
                    height: 70,

                    decoration: BoxDecoration(

                      color: const Color(0xFFFFF6F8),

                      borderRadius: BorderRadius.circular(20),

                      border: Border.all(
                        color: const Color(0xFFEADADF),
                      ),
                    ),

                    child: const Center(

                      child: TextField(

                        textAlign: TextAlign.center,

                        keyboardType: TextInputType.number,

                        maxLength: 1,

                        decoration: InputDecoration(

                          counterText: "",

                          border: InputBorder.none,
                        ),

                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 50),

              /// VERIFY BUTTON

              SizedBox(

                width: double.infinity,

                child: ElevatedButton(

                  onPressed: () {

                    Navigator.push(

                      context,

                      MaterialPageRoute(
                        builder: (context) =>
                            const ProfileSetupScreen(),
                      ),
                    );
                  },

                  style: ElevatedButton.styleFrom(

                    backgroundColor: const Color(0xFF964261),

                    padding: const EdgeInsets.symmetric(
                      vertical: 18,
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),

                  child: const Text(

                    "Verify Code",

                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              /// RESEND

              TextButton(

                onPressed: () {},

                child: const Text(

                  "Resend Code",

                  style: TextStyle(
                    color: Color(0xFF006A63),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const Spacer(),

              const Text(

                "Secure verification helps keep your account protected.",

                textAlign: TextAlign.center,

                style: TextStyle(
                  fontSize: 13,
                  color: Colors.black45,
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}