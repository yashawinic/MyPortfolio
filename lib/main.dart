import 'package:flutter/material.dart';
import 'pages/home.dart';
import 'pages/education.dart';
import 'pages/experience.dart';
import 'pages/awards.dart';
import 'pages/aws.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portfolio',
      theme: ThemeData(
        fontFamily: 'Arial',
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: Colors.white,
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/education': (context) => const EducationPage(),
        '/experience': (context) => const ExperiencePage(),
        '/awards': (context) => const AwardsPage(),
        '/aws': (context) => const AwsPage(),
      },
    );
  }
}
