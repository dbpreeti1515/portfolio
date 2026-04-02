import 'package:flutter/material.dart';
import '../../../../shared/widgets/glassmorphic_container.dart';

class ExperienceTimeline extends StatelessWidget {
  const ExperienceTimeline({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 60.0),
      constraints: const BoxConstraints(maxWidth: 800),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Experience",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF66FCF1),
            ),
          ),
          const SizedBox(height: 40),
          _buildTimelineItem(
            role: "Senior Flutter Developer | Team Lead",
            company: "Developer Bazaar Technologies",
            duration: "Oct 2023 - Present",
            description: "Lead and mentor a team of 3-5 Flutter developers delivering 8+ Android and iOS applications across commerce, social, and service domains. Own architecture decisions, client communication, code review, feature planning, and end-to-end release delivery while improving application performance by up to 30% through optimization and refactoring.",
            isLast: false,
          ),
          _buildTimelineItem(
            role: "Flutter Developer",
            company: "Engineering Innovations Research Lab Pvt. Ltd.",
            duration: "Jan 2023 - Sep 2023",
            description: "Built production Flutter apps with REST API integration, robust error handling, and state management using Provider and Bloc. Delivered features such as Google Maps, geofencing, real-time location workflows, PDF generation, file printing, and Firebase Cloud Messaging.",
            isLast: false,
          ),
          _buildTimelineItem(
            role: "Junior Flutter Developer",
            company: "LOGIMONK Technologies Pvt Ltd",
            duration: "Oct 2022 - Dec 2022",
            description: "Developed Flutter applications using MVC architecture, custom animations, and Material Design components. Implemented offline-first persistence using SQLite and Hive to improve reliability across data-driven user flows.",
            isLast: false,
          ),
          _buildTimelineItem(
            role: "Jr. Android Developer Intern",
            company: "GOUniCrew Pvt. Ltd.",
            duration: "Feb 2022 - May 2022",
            description: "Built Android screens in Java with XML layouts and gained hands-on experience in user authentication, SQLite storage, UI fundamentals, and mobile development best practices under senior guidance.",
            isLast: true,
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineItem({
    required String role,
    required String company,
    required String duration,
    required String description,
    required bool isLast,
  }) {
    return Stack(
      children: [
        // The vertical line
        if (!isLast)
          Positioned(
            left: 7,
            top: 24,
            bottom: 0,
            child: Container(
              width: 2,
              color: const Color(0xFF66FCF1).withValues(alpha: 0.3),
            ),
          ),
        
        // The row content
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // The bullet point
            Container(
              margin: const EdgeInsets.only(top: 28),
              width: 16,
              height: 16,
              decoration: const BoxDecoration(
                color: Color(0xFF66FCF1),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 24),
            // The card
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 40.0),
                child: GlassmorphicContainer(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        role,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "$company • $duration",
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF45A29E),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        description,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
