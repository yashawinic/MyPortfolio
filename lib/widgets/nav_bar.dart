import 'package:flutter/material.dart';
import 'gradient_text.dart';

class NavBar extends StatelessWidget implements PreferredSizeWidget {
  const NavBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 2,
      title: const GradientText(
        "Yashawini Chandrasekar",
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        gradient: LinearGradient(colors: [Colors.blue, Colors.purple]),
      ),
      centerTitle: false,
      actions: [
        _navButton(context, "Home", "/"),
        _navButton(context, "Education & Skills", "/education"),
        _navButton(context, "Experience", "/experience"),
        _navButton(context, "Awards & Volunteering", "/awards"),
        _navButton(context, "AWS Certificates", "/aws"),
      ],
    );
  }

  Widget _navButton(BuildContext context, String text, String route) {
    return TextButton(
      onPressed: () => Navigator.pushNamed(context, route),
      child: Text(
        text,
        style: const TextStyle(color: Colors.black87, fontSize: 16),
      ),
    );
  }
}
