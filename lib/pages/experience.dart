import 'package:flutter/material.dart';
import '../widgets/nav_bar.dart';
import '../widgets/gradient_text.dart';

class ExperiencePage extends StatelessWidget {
  const ExperiencePage({super.key});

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
              Color(0xFFF3E8FF),
              Color(0xFFF9F6FF),
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  Icon(Icons.work, color: Colors.deepPurple, size: 28),
                  SizedBox(width: 8),
                  GradientText(
                    "Professional Experience",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    gradient: LinearGradient(colors: [Colors.blue, Colors.purple]),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                "Building expertise in AI and machine learning through hands-on experience",
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 30),

              // ✅ AWS Architect Intern
              _experienceCard(
                title: "AWS Architect Intern",
                company: "Mphasis",
                duration: "Current - Ongoing",
                location: "Chennai, India",
                linkText: "AWS Cloud Architecture Internship",
                isCurrent: true,
                highlights: [
                  "Designing and developing a document processing POC system",
                  "Implementing AWS services for cloud-native solutions",
                  "Working with serverless architectures and microservices",
                  "Optimizing document processing workflows for performance",
                  "Collaborating with cross-functional teams on enterprise solutions",
                ],
                skills: [
                  "AWS Architecture",
                  "Document Processing",
                  "Cloud-Native Development",
                  "Serverless Computing",
                  "System Design",
                ],
              ),

              const SizedBox(height: 30),

              // ✅ AI Intern
              _experienceCard(
                title: "AI Intern",
                company: "RETECH Solutions Pvt Ltd",
                duration: "07/2024 - 07/2024",
                location: "Chennai, India",
                linkText: "15-day AI Architect Internship",
                isCurrent: false,
                highlights: [
                  "Gained hands-on experience in AI model development",
                  "Worked with machine learning algorithms and optimization techniques",
                  "Explored latest advancements in AI for scalable architecture design",
                  "Applied knowledge to real-world AI challenges",
                ],
                skills: [
                  "AI Model Development",
                  "Machine Learning Algorithms",
                  "Architecture Optimization",
                  "Scalable AI Solutions",
                  "Problem Solving",
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _experienceCard({
    required String title,
    required String company,
    required String duration,
    required String location,
    required String linkText,
    required bool isCurrent,
    required List<String> highlights,
    required List<String> skills,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(20),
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
          // Title + current badge
          Row(
            children: [
              Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(width: 10),
              if (isCurrent)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text("Current", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(Icons.apartment, color: Colors.purple, size: 18),
              const SizedBox(width: 6),
              Text(company, style: const TextStyle(color: Colors.purple, fontWeight: FontWeight.w500)),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            linkText,
            style: const TextStyle(color: Colors.blue, decoration: TextDecoration.underline),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.calendar_month, color: Colors.grey, size: 16),
              const SizedBox(width: 6),
              Text(duration),
              const SizedBox(width: 16),
              const Icon(Icons.location_on, color: Colors.grey, size: 16),
              const SizedBox(width: 6),
              Text(location),
            ],
          ),
          const SizedBox(height: 16),
          const Text("About the Role", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Divider(),
          const SizedBox(height: 6),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: highlights
                .map((h) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("• ", style: TextStyle(fontSize: 14)),
                          Expanded(child: Text(h)),
                        ],
                      ),
                    ))
                .toList(),
          ),
          const SizedBox(height: 20),
          const Text("Skills Developed", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: skills.map((skill) => _skillChip(skill)).toList(),
          ),
        ],
      ),
    );
  }

  static Widget _skillChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color(0xFFE3F2FD), Color(0xFFEDE7F6)], // soft blue + lavender
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 4,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFF5E35B1), // soft purple text
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
