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
          "I am a Senior Flutter Developer and Mobile Team Lead with 4+ years of experience engineering scalable, high-performance applications for millions of users. Operating at an MNC scale, I have led technical squads of 5+ developers, taking full ownership of release cycles, CI/CD pipelines, and complex architectures (Riverpod, Bloc, Clean Architecture). My work consistently demonstrates tangible impact—from reducing crash rates to 99.9% to achieving 40%+ UI performance optimizations through meticulous widget rendering and native profiling.",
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
