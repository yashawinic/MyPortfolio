import 'package:flutter/material.dart';
import '../widgets/nav_bar.dart';
import '../widgets/gradient_text.dart';

class EducationPage extends StatelessWidget {
  const EducationPage({super.key});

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
              Color(0xFFF3E8FF), // light lavender
              Color.fromARGB(255, 240, 230, 255),
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 📘 Education Section
              Row(
                children: const [
                  Icon(Icons.school, color: Colors.purple, size: 28),
                  SizedBox(width: 8),
                  GradientText(
                    "Education",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                    gradient: LinearGradient(
                      colors: [Colors.blue, Colors.purple],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              _educationCard(
                title: "Bachelor of Engineering - Computer Science",
                institution: "St Joseph's College Of Engineering, Chennai",
                duration: "09/2023 - 04/2027",
                extra: "CGPA 9.3",
                isCurrent: true,
              ),
              _educationCard(
                title: "Higher Secondary Education - Computer Science, CBSE",
                institution: "Chettinad Vidyashram, Chennai",
                duration: "01/2021 - 12/2023",
                extra: "92.6%",
              ),
              _educationCard(
                title: "Secondary Education - CBSE",
                institution: "DAV Velachery, Chennai",
                duration: "2019 - 2020",
                extra: "94%",
              ),

              const SizedBox(height: 40),

              // 💻 Skills Section
              Row(
                children: const [
                  Icon(Icons.code, color: Colors.blue, size: 28),
                  SizedBox(width: 8),
                  GradientText(
                    "Skills",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                    gradient: LinearGradient(
                      colors: [Colors.blue, Colors.purple],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              Wrap(
                spacing: 20,
                runSpacing: 20,
                children: [
                  _skillsCard("Programming Languages", ["Python", "Java", "C"]),
                  _skillsCard("Databases", ["MySQL", "RDS", "MongoDB", "DynamoDB", "Aurora"]),
                  _skillsCard("Design Tools", ["Figma", "Canva"]),
                  _skillsCard("Technologies", [
                    "AWS Cloud Services",
                    "Machine Learning",
                    "Computer Vision",
                    "Google Colab"
                  ]),
                ],
              ),

              const SizedBox(height: 40),

              // 🔧 Projects Section
              Row(
                children: const [
                  Icon(Icons.build, color: Colors.pink, size: 28),
                  SizedBox(width: 8),
                  GradientText(
                    "Projects",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                    gradient: LinearGradient(
                      colors: [Colors.pink, Colors.purple],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              _projectCard(
                title: "AI-Driven Cauliflower Disease Detection & Solution Recommendation",
                location: "Mysore, India",
                year: "2024",
                role: "Software Development & Deployment",
                techStack: ["Google Colab", "Python", "Machine Learning", "Computer Vision"],
                details: [
                  "Developed a user-friendly solution assisting farmers with early detection of crop diseases.",
                  "Led end-to-end ML prototype development using Google Colab for model training, evaluation, and iteration."
                ],
              ),
              _projectCard(
                title: "Coal Transportation System",
                location: "Chennai, India",
                year: "2023",
                role: "Prototype Developer",
                techStack: ["Python", "AWS Cloud", "Logistics Optimization"],
                details: [
                  "Built a prototype for automating coal transportation routes and schedules.",
                  "Improved efficiency and reduced costs with optimized route planning."
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 📌 Education Card Widget
  static Widget _educationCard({
    required String title,
    required String institution,
    required String duration,
    required String extra,
    bool isCurrent = false,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.grey.shade300, blurRadius: 8, offset: const Offset(2, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
              if (isCurrent)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    "Current",
                    style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            institution,
            style: const TextStyle(color: Colors.purple, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.calendar_month, size: 18, color: Colors.grey),
              const SizedBox(width: 6),
              Text(duration),
              const SizedBox(width: 20),
              const Icon(Icons.school, size: 18, color: Colors.grey),
              const SizedBox(width: 6),
              Text(extra),
            ],
          ),
        ],
      ),
    );
  }

  // 📌 Skills Card Widget
  static Widget _skillsCard(String title, List<String> skills) {
    return Container(
      width: 350,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.grey.shade300, blurRadius: 8, offset: const Offset(2, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: skills.map((s) => _skillChip(s)).toList(),
          ),
        ],
      ),
    );
  }

  static Widget _skillChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: const LinearGradient(colors: [Colors.blueAccent, Colors.purpleAccent]),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
      ),
    );
  }

  // 📌 Project Card Widget
  static Widget _projectCard({
    required String title,
    required String location,
    required String year,
    required String role,
    required List<String> techStack,
    required List<String> details,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.grey.shade300, blurRadius: 8, offset: const Offset(2, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
              const SizedBox(width: 6),
              Text(year),
              const SizedBox(width: 16),
              const Icon(Icons.location_on, size: 16, color: Colors.grey),
              const SizedBox(width: 6),
              Text(location),
            ],
          ),
          const SizedBox(height: 6),
          RichText(
            text: TextSpan(
              text: "Role: ",
              style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.w500),
              children: [
                TextSpan(
                  text: role,
                  style: const TextStyle(color: Colors.purple, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: techStack.map((t) => _skillChip(t)).toList(),
          ),
          const SizedBox(height: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: details
                .map((d) => Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("• ", style: TextStyle(fontSize: 14)),
                        Expanded(child: Text(d)),
                      ],
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }
}
