import 'package:flutter/material.dart';
import '../widgets/nav_bar.dart';
import '../widgets/gradient_text.dart';

class AwsPage extends StatelessWidget {
  const AwsPage({super.key});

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
              Color(0xFFF8F9FF), // light gradient background
              Color(0xFFF3E8FF),
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ✅ Title
              const GradientText(
                "AWS Certifications",
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                gradient: LinearGradient(colors: [Colors.orange, Colors.purple]),
              ),
              const SizedBox(height: 8),
              const Text(
                "Demonstrating expertise in cloud computing and machine learning",
                style: TextStyle(fontSize: 16, color: Colors.black87),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),

              // ✅ Stats Row
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 20,
                runSpacing: 20,
                children: [
                  _statCard("5", "Total AWS Certs", Colors.red),
                  _statCard("2", "Foundational", Colors.blue),
                  _statCard("2", "Associate", Colors.green),
                  _statCard("1", "Specialty", Colors.purple),
                ],
              ),
              const SizedBox(height: 40),

              // ✅ Professional Certifications
              Row(
                children: const [
                  Icon(Icons.verified, color: Colors.orange),
                  SizedBox(width: 8),
                  Text(
                    "AWS Professional Certifications",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // ✅ Certification Cards Grid (2 per row on wide screens)
              LayoutBuilder(
                builder: (context, constraints) {
                  bool isWide = constraints.maxWidth > 800;
                  double cardWidth = isWide
                      ? (constraints.maxWidth / 2) - 30
                      : constraints.maxWidth - 40;

                  return Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    alignment: WrapAlignment.center,
                    children: [
                      _certCard(
                        title: "AWS Certified Cloud Practitioner",
                        subtitle: "AWS CCP",
                        description:
                            "Validates overall understanding of the AWS Cloud and its services",
                        color: Colors.blue,
                        badge: "Foundational",
                        badgeColor: Colors.blue.shade100,
                        skills: [
                          "AWS Cloud Concepts",
                          "Security & Compliance",
                          "Technology",
                          "Billing & Pricing"
                        ],
                        width: cardWidth,
                      ),
                      _certCard(
                        title: "AWS Certified Solutions Architect - Associate",
                        subtitle: "AWS SAA",
                        description:
                            "Demonstrates knowledge of designing distributed systems on AWS",
                        color: Colors.orange,
                        badge: "Associate",
                        badgeColor: Colors.green.shade100,
                        skills: [
                          "Design Resilient Architectures",
                          "High-Performing Architectures",
                          "Secure Applications",
                          "Cost-Optimized Architectures"
                        ],
                        width: cardWidth,
                      ),
                      _certCard(
                        title: "AWS AI Practitioner",
                        subtitle: "AWS AIF-C01",
                        description:
                            "Validates understanding of AI/ML services and solutions on AWS",
                        color: Colors.purple,
                        badge: "Foundational",
                        badgeColor: Colors.blue.shade100,
                        skills: [
                          "AI/ML Fundamentals",
                          "AWS AI Services",
                          "Responsible AI",
                          "AI Use Cases"
                        ],
                        width: cardWidth,
                      ),
                      _certCard(
                        title: "AWS Machine Learning - Specialty",
                        subtitle: "AWS MLS",
                        description:
                            "Demonstrates expertise in building, training, and deploying ML models on AWS",
                        color: Colors.green,
                        badge: "Specialty",
                        badgeColor: Colors.purple.shade100,
                        skills: [
                          "Data Engineering",
                          "Exploratory Data Analysis",
                          "Modeling",
                          "ML Implementation"
                        ],
                        width: cardWidth,
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 40),

              // ✅ Additional Technical Certifications
              Row(
                children: const [
                  Icon(Icons.school, color: Colors.purple),
                  SizedBox(width: 8),
                  Text(
                    "Additional Technical Certifications",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              LayoutBuilder(
                builder: (context, constraints) {
                  bool isWide = constraints.maxWidth > 800;
                  double cardWidth = isWide
                      ? (constraints.maxWidth / 2) - 30
                      : constraints.maxWidth - 40;

                  return Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    alignment: WrapAlignment.center,
                    children: [
                      _simpleCertCard(
                        title: "Introduction to Machine Learning",
                        provider: "NPTEL",
                        date: "Jan–Sep 2024",
                        badge: "Elite Silver Certification",
                        width: cardWidth,
                      ),
                      _simpleCertCard(
                        title: "Python for Data Science",
                        provider: "NPTEL",
                        date: "Jan–Feb 2025",
                        badge: "Elite Silver Certification",
                        width: cardWidth,
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 40),

              // ✅ Certification Journey
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFFF7E8), Color(0xFFE8F0FF)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: const [
                    Text(
                      "Certification Journey",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 12),
                    Text(
                      "My AWS certification journey reflects a commitment to mastering cloud technologies and machine learning. Starting with foundational knowledge and progressing to specialty areas, these certifications demonstrate both breadth and depth in cloud architecture, AI/ML services, and best practices for scalable solutions.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 15, color: Colors.black87),
                    ),
                    SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.verified, color: Colors.green),
                        SizedBox(width: 6),
                        Text(
                          "Committed to continuous learning and staying current with AWS innovations",
                          style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.w500),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ✅ Stat card
  static Widget _statCard(String number, String label, Color color) {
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
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }

  // ✅ Certification card with skills
  static Widget _certCard({
    required String title,
    required String subtitle,
    required String description,
    required Color color,
    required String badge,
    required Color badgeColor,
    required List<String> skills,
    required double width,
  }) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 8,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon + Title Row
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: color.withOpacity(0.1),
                child: Icon(Icons.cloud, color: color),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: badgeColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  badge,
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(subtitle,
              style: const TextStyle(fontSize: 13, color: Colors.black54)),
          const SizedBox(height: 6),
          Text(description,
              style: const TextStyle(fontSize: 14, color: Colors.black87)),

          const SizedBox(height: 12),
          const Text(
            "Key Skills Covered:",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: skills
                .map((skill) => Chip(
                      label: Text(skill,
                          style: const TextStyle(
                              fontSize: 12, color: Colors.black)),
                      backgroundColor: Colors.orange.shade50,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ))
                .toList(),
          ),
          const SizedBox(height: 10),
          const Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 18),
              SizedBox(width: 6),
              Text("Verified AWS Certification",
                  style: TextStyle(color: Colors.green)),
            ],
          ),
        ],
      ),
    );
  }

  // ✅ Simple cert card for NPTEL
  static Widget _simpleCertCard({
    required String title,
    required String provider,
    required String date,
    required String badge,
    required double width,
  }) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 8,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 20,
                backgroundColor: Color(0xFFEDE7F6),
                child: Icon(Icons.workspace_premium, color: Colors.purple),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(provider,
              style: const TextStyle(fontSize: 13, color: Colors.purple)),
          Text(date,
              style: const TextStyle(fontSize: 13, color: Colors.black54)),
          const SizedBox(height: 8),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.purple.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              badge,
              style: const TextStyle(
                  fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}
