import 'package:flutter/material.dart';
import '../../../shared/widgets/glassmorphic_container.dart';
import 'package:responsive_builder/responsive_builder.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 60.0),
      constraints: const BoxConstraints(maxWidth: 1200),
      child: ScreenTypeLayout.builder(
        mobile: (BuildContext context) => _buildContent(context, true),
        desktop: (BuildContext context) => _buildContent(context, false),
        tablet: (BuildContext context) => _buildContent(context, false),
      ),
    );
  }

  Widget _buildContent(BuildContext context, bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "About Me",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Color(0xFF66FCF1),
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          "I am a Senior Flutter Developer and Mobile Team Lead with 3.5+ years of experience building production-ready applications across e-commerce, social networking, recruitment, and enterprise workflows. My focus is turning product requirements into reliable Android and iOS experiences using Flutter, Dart, Firebase, REST APIs, and maintainable app architecture.\n\nAlongside hands-on development, I lead teams of 3-5 developers, contribute to architecture and delivery planning, mentor junior engineers, and work directly with clients, designers, and QA to keep releases on track. I care deeply about performance, clean code, and building products that solve real business problems rather than just shipping features.",
          style: TextStyle(fontSize: 18, height: 1.6, color: Colors.white70),
        ),
        const SizedBox(height: 40),
        Wrap(
          spacing: 20,
          runSpacing: 20,
          children: [
            _buildFeatureCard("Scalable Architecture", Icons.architecture),
            _buildFeatureCard("Cross-Platform Expertise", Icons.devices),
            _buildFeatureCard("Performance Optimization", Icons.speed),
            _buildFeatureCard("Team Leadership", Icons.group),
          ],
        ),
      ],
    );
  }

  Widget _buildFeatureCard(String title, IconData icon) {
    return SizedBox(
      width: 280,
      child: GlassmorphicContainer(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: const Color(0xFF66FCF1), size: 32),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
