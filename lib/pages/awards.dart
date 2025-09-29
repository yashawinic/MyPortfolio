import 'package:flutter/material.dart';
import '../widgets/nav_bar.dart';
import '../widgets/gradient_text.dart';

class AwardsPage extends StatelessWidget {
  const AwardsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double boxWidth = (screenWidth - 60) / 2; // 20 padding on each side + 20 spacing between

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
              // Heading
              Row(
                children: const [
                  Icon(Icons.emoji_events, color: Colors.deepPurple, size: 28),
                  SizedBox(width: 8),
                  GradientText(
                    "Awards & Volunteering",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    gradient: LinearGradient(colors: [Colors.blue, Colors.purple]),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                "Recognition for excellence and community contributions",
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 30),

              // Achievements & Competitions section with side-by-side boxes
              _sectionTitle("Achievements & Competitions"),

              // Wrap in Column with rows of 2 cards each
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _achievementBox(
                        width: boxWidth,
                        icon: Icons.emoji_events,
                        iconColor: Colors.orange,
                        title: "Food Hackathon (CFTRI) - Top 10",
                        description:
                            "Ranked in the Top 10 for a food-tech innovation focused on sustainability and nutrition",
                      ),
                      _achievementBox(
                        width: boxWidth,
                        icon: Icons.lightbulb,
                        iconColor: Colors.pink,
                        title: "INNOVATION 25 – Ideathon (4th Place)",
                        description:
                            "Secured 4th place with an AI-powered solution addressing real-world challenges",
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _achievementBox(
                        width: boxWidth,
                        icon: Icons.sports_esports,
                        iconColor: Colors.cyan,
                        title: "Crescent – Arcane 24 – Board Bully (1st Place)",
                        description:
                            "Achieved 1st place in a technical quiz, showcasing subject expertise and rapid decision-making",
                      ),
                      _achievementBox(
                        width: boxWidth,
                        icon: Icons.code,
                        iconColor: Colors.purple,
                        title: "LeetCode – 100 Days Streak Solver",
                        description:
                            "Maintained a consistent 100-day streak solving coding problems on LeetCode",
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      _achievementBox(
                        width: boxWidth,
                        icon: Icons.done_all,
                        iconColor: Colors.red,
                        title: "Skill Rack – Solved 1000 Problems",
                        description:
                            "Successfully solved over 1000 programming problems demonstrating consistent practice",
                      ),
                      SizedBox(width: boxWidth), // empty space to keep alignment
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Academic Excellence
              _sectionTitle("Academic Excellence (NPTEL)"),
              _nptelCard("Elite Silver – Top 5%", "Python for Data Science", "NPTEL IIT MADRAS", "Achieved Elite Silver certification ranking in the top 5% of participants"),
              _nptelCard("Elite Silver", "Introduction to Machine Learning", "IIT MADRAS", "Earned Elite Silver certification in Machine Learning fundamentals"),

              const SizedBox(height: 30),

              // Volunteering
              _sectionTitle("Volunteering Experience"),
              _volunteerCard(),

              const SizedBox(height: 30),

              // Impact and Skills
              _sectionTitle("Impact & Learning"),
              const Text(
                "Contributed to the success of a major IEEE conference at our college, enhancing the technical community and fostering knowledge sharing among students and professionals.",
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),
              _sectionTitle("Skills Developed Through Volunteering"),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: const [
                  _SkillChip("Event Management"),
                  _SkillChip("Technical Coordination"),
                  _SkillChip("Communication"),
                  _SkillChip("Leadership"),
                  _SkillChip("Problem Solving"),
                ],
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }

  static Widget _achievementBox({
    required double width,
    required IconData icon,
    required Color iconColor,
    required String title,
    required String description,
  }) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 6)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 32),
          const SizedBox(height: 12),
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(description),
        ],
      ),
    );
  }

  static Widget _nptelCard(String badge, String course, String institute, String desc) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 6)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(badge, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(course, style: const TextStyle(color: Colors.purple, fontWeight: FontWeight.w500)),
          Text(institute, style: const TextStyle(color: Colors.indigo)),
          const SizedBox(height: 6),
          Text(desc),
        ],
      ),
    );
  }

  static Widget _volunteerCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 6)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("IEEE Conference", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 6),
          Row(
            children: const [
              Icon(Icons.location_on, size: 18, color: Colors.green),
              SizedBox(width: 6),
              Text("St Joseph's College of Engineering", style: TextStyle(color: Colors.green)),
            ],
          ),
          const Text("Conference Volunteer & Organizer", style: TextStyle(color: Colors.purple)),
          const SizedBox(height: 12),
          const Text("Key Contributions", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          _bullet("Assisted in organizing technical sessions and workshops"),
          _bullet("Coordinated with speakers and managed event logistics"),
          _bullet("Facilitated networking sessions for attendees"),
          _bullet("Supported registration and welcome desk operations"),
          _bullet("Helped with technical demonstrations and poster sessions"),
        ],
      ),
    );
  }

  static Widget _bullet(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("• ", style: TextStyle(fontSize: 16)),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

class _SkillChip extends StatelessWidget {
  final String label;
  const _SkillChip(this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color(0xFFE3F2FD), Color(0xFFEDE7F6)],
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
        label,
        style: const TextStyle(
          color: Color(0xFF5E35B1),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
