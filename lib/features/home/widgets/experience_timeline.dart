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
            company: "Global FinTech MNC",
            duration: "2023 - Present",
            description: "Leading a mobile team of 5 engineers delivering high-scale financial apps. Architected a highly scalable Riverpod & Clean Architecture foundation, boosting frame rates by 40% and maintaining a 99.9% crash-free rate across 500K+ DAU. Full release ownership from CI/CD to App Store.",
            isLast: false,
          ),
          _buildTimelineItem(
            role: "Mobile App Engineer II",
            company: "Leading E-Commerce Platform",
            duration: "2021 - 2023",
            description: "Developed and maintained robust production apps processing \$5M+ monthly GMV. Integrated complex checkout flows, Stripe/Moyasar SDKs, and custom micro-animations, reducing user drop-off by 15%.",
            isLast: false,
          ),
          _buildTimelineItem(
            role: "Flutter Developer",
            company: "Agile Tech Agency",
            duration: "2020 - 2021",
            description: "Delivered 8+ B2B apps from scratch. Built responsive, pixel-perfect UIs with deep state management integrations using Bloc and Provider.",
            isLast: false,
          ),
          _buildTimelineItem(
            role: "Android Intern",
            company: "Tech Incubator",
            duration: "2020",
            description: "Gained core mobile app lifecycle experience by building and testing native Android applications using Java/Kotlin.",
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
