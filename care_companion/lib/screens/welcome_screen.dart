import 'package:flutter/material.dart';
import 'mental_health_screen.dart';
import 'breast_cancer_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFFFFF8F8),

      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF8F8),
        elevation: 0,

        title: Row(
          children: [

            Icon(
              Icons.favorite,
              color: Color(0xFF964261),
            ),

            SizedBox(width: 10),

            Text(
              "CareCompanion",
              style: TextStyle(
                color: Color(0xFF964261),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        actions: [

          IconButton(
            onPressed: () {},
            
            icon: Icon(
              Icons.menu,
              color: Color(0xFF964261),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(

        child: Padding(

          padding: const EdgeInsets.all(20),

          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              SizedBox(height: 20),

              Center(
                child: Column(

                  children: [

                    Text(
                      "Welcome to CareCompanion",
                      textAlign: TextAlign.center,

                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF21191C),
                      ),
                    ),

                    SizedBox(height: 10),

                    Text(
                      "Support for Breast Health & Mental Wellbeing",
                      textAlign: TextAlign.center,

                      style: TextStyle(
                        fontSize: 18,
                        color: Color(0xFF534247),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 40),

              // Breast Cancer Card

              Container(

                padding: EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),

                  boxShadow: [

                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),

                child: Column(

                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    ClipRRect(

                      borderRadius: BorderRadius.circular(20),

                      child: Image.network(
                        "https://images.unsplash.com/photo-1515377905703-c4788e51af15",
                        height: 220,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),

                    SizedBox(height: 20),

                    Row(

                      children: [

                        Icon(
                          Icons.favorite,
                          color: Color(0xFF964261),
                          size: 35,
                        ),

                        SizedBox(width: 10),

                        Text(
                          "Breast Cancer Support",

                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF964261),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 15),

                    Text(
                      "Access expert health information, screening trackers, and specialized care paths for your wellness.",

                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF534247),
                      ),
                    ),

                    SizedBox(height: 20),

                    ElevatedButton(

                      onPressed: () {

                        Navigator.push(

                          context,

                          MaterialPageRoute(
                            builder: (context) => const BreastCancerScreen(),
                          ),
                        );
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF964261),
                        minimumSize: Size(double.infinity, 60),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),

                      child: Text(
                        "Get Started",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 30),

              // Mental Health Card

              Container(

                padding: EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),

                  boxShadow: [

                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),

                child: Column(

                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    Row(

                      children: [

                        Icon(
                          Icons.psychology,
                          color: Color(0xFF006A63),
                          size: 35,
                        ),

                        SizedBox(width: 10),

                        Text(
                          "Mental Health Support",

                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF006A63),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 15),

                    Text(
                      "Find emotional guidance, stress management tools, and support resources for your journey.",

                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF534247),
                      ),
                    ),

                    SizedBox(height: 20),

                    ElevatedButton(

                      onPressed: () {

                        Navigator.push(

                          context,

                          MaterialPageRoute(
                            builder: (context) => const MentalHealthScreen(),
                          ),
                        );
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF006A63),
                        minimumSize: Size(double.infinity, 60),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),

                      child: Text(
                        "Explore Resources",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}