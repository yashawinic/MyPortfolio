import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // ✅ Import url_launcher
import '../widgets/nav_bar.dart';
import '../widgets/gradient_text.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // ✅ Function to launch URL
  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const NavBar(),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF3E8FF), // light lavender top
              Color.fromARGB(255, 227, 217, 247), // very soft lavender bottom
            ],
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // ✅ Profile Image
                CircleAvatar(
                  radius: 70,
                  backgroundImage: const AssetImage("assets/profile.png"),
                  backgroundColor: Colors.transparent,
                ),
                const SizedBox(height: 20),

                // ✅ Name with gradient
                GradientText(
                  "Yashawini Chandrasekar",
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                  gradient: const LinearGradient(
                    colors: [Colors.blue, Colors.purple],
                  ),
                ),
                const SizedBox(height: 10),

                const Text(
                  "Aspiring AI Techie & AWS Cloud Specialist",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),

                const Text(
                  "Academic Topper | Machine Learning Enthusiast",
                  style: TextStyle(fontSize: 16, color: Colors.purple),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),

                // ✅ Contact Info
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 15,
                  runSpacing: 10,
                  children: [
                    _infoCard(Icons.email, "yashawini.chandrasekar@gmail.com"),
                    _infoCard(Icons.phone, "+91 8925267600"),
                    _infoCard(Icons.location_on, "Chennai, India"),
                  ],
                ),
                const SizedBox(height: 20),

                // ✅ Social Buttons
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 15,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        _launchURL(
                            "https://www.linkedin.com/in/yashawini-chandrasekar-abb847218/");
                      },
                      icon: const Icon(Icons.link),
                      label: const Text("LinkedIn"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        _launchURL("https://github.com/yashawinic");
                      },
                      icon: const Icon(Icons.code),
                      label: const Text("GitHub"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),

                // ✅ Stats Section
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 30,
                  runSpacing: 20,
                  children: [
                    _statCard("9.3", "Current CGPA"),
                    _statCard("5+", "AWS Certificates"),
                    _statCard("1000+", "Problems Solved"),
                  ],
                ),
                const SizedBox(height: 60),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Contact info widget
  static Widget _infoCard(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey[200],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20, color: Colors.deepPurple),
          const SizedBox(width: 8),
          Text(text),
        ],
      ),
    );
  }

  // Stats widget
  static Widget _statCard(String number, String label) {
    return Container(
      padding: const EdgeInsets.all(16),
      width: 140,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 8,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            number,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.deepPurple,
            ),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}
