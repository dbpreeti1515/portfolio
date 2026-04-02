import 'package:flutter/material.dart';
import '../widgets/top_navigation_bar.dart';
import '../widgets/hero_section.dart';
import '../widgets/about_section.dart';
import '../widgets/skills_section.dart';
import '../widgets/projects_section.dart';
import '../widgets/experience_timeline.dart';
import '../widgets/blog_section.dart';
import '../widgets/contact_section.dart';
import '../../../../shared/widgets/animated_background.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _experienceKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  void _scrollToSection(int index) {
    final Map<int, GlobalKey> sectionKeys = {
      0: _aboutKey,
      1: _skillsKey,
      2: _experienceKey,
      3: _projectsKey,
      4: _contactKey,
    };
    final key = sectionKeys[index];
    if (key != null && key.currentContext != null) {
      Scrollable.ensureVisible(
        key.currentContext!,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF1F2833)),
              child: Text('<Preeti />', style: TextStyle(color: Color(0xFF66FCF1), fontSize: 24)),
            ),
            ListTile(title: const Text('About'), onTap: () { Navigator.pop(context); _scrollToSection(0); }),
            ListTile(title: const Text('Skills'), onTap: () { Navigator.pop(context); _scrollToSection(1); }),
            ListTile(title: const Text('Experience'), onTap: () { Navigator.pop(context); _scrollToSection(2); }),
            ListTile(title: const Text('Projects'), onTap: () { Navigator.pop(context); _scrollToSection(3); }),
            ListTile(title: const Text('Contact'), onTap: () { Navigator.pop(context); _scrollToSection(4); }),
          ],
        ),
      ),
      body: AnimatedBackground(
        child: Stack(
          children: [
            // Main Scrollable Content
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 80), // Space for nav bar
                  HeroSection(onViewProjectsTap: () => _scrollToSection(3)),
                  AboutSection(key: _aboutKey),
                  SkillsSection(key: _skillsKey),
                  ExperienceTimeline(key: _experienceKey),
                  ProjectsSection(key: _projectsKey),
                  const BlogSection(),
                  ContactSection(key: _contactKey),
                ],
              ),
            ),
            
            // Fixed Top Navigation
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: TopNavigationBar(onNavTap: _scrollToSection),
            ),
          ],
        ),
      ),
    );
  }
}
