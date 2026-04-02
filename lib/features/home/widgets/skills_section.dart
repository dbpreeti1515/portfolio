import 'package:flutter/material.dart';
import '../../../shared/widgets/glassmorphic_container.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 60.0),
      constraints: const BoxConstraints(maxWidth: 1200),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Skills & Expertise",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF66FCF1),
            ),
          ),
          const SizedBox(height: 40),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 800) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _buildSkillCategory(
                        "Mobile Development",
                        const [
                          "Flutter, Dart, Android, iOS",
                          "Cross-platform app development and production delivery",
                          "Responsive UI implementation and reusable component design",
                        ],
                      ),
                    ),
                    const SizedBox(width: 40),
                    Expanded(
                      child: _buildSkillCategory(
                        "Architecture & State Management",
                        const [
                          "GetX, Provider, Bloc, Riverpod",
                          "MVC, MVVM, modular navigation with Go Router",
                          "Scalable feature design, code review, and maintainability",
                        ],
                      ),
                    ),
                  ],
                );
              } else {
                return Column(
                  children: [
                    _buildSkillCategory(
                      "Mobile Development",
                      const [
                        "Flutter, Dart, Android, iOS",
                        "Cross-platform app development and production delivery",
                        "Responsive UI implementation and reusable component design",
                      ],
                    ),
                    const SizedBox(height: 40),
                    _buildSkillCategory(
                      "Architecture & State Management",
                      const [
                        "GetX, Provider, Bloc, Riverpod",
                        "MVC, MVVM, modular navigation with Go Router",
                        "Scalable feature design, code review, and maintainability",
                      ],
                    ),
                    const SizedBox(height: 40),
                    _buildSkillCategory(
                      "Backend, Integrations & Delivery",
                      const [
                        "Firebase Auth, Firestore, Storage, Analytics, FCM",
                        "REST APIs, SQLite, Hive, SQFlite, MySQL",
                        "Aeropay, Stripe, Razorpay, In-App Purchases, AdMob",
                        "Play Store and App Store release management",
                      ],
                    ),
                  ],
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSkillCategory(String title, List<String> skills) {
    return GlassmorphicContainer(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 24),
          for (int i = 0; i < skills.length; i++) ...[
            _SkillBullet(text: skills[i]),
            if (i < skills.length - 1) const SizedBox(height: 14),
          ]
        ],
      ),
    );
  }
}

class _SkillBullet extends StatelessWidget {
  final String text;

  const _SkillBullet({required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 4),
          child: Icon(Icons.circle, size: 8, color: Color(0xFF66FCF1)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 15,
              height: 1.6,
            ),
          ),
        ),
      ],
    );
  }
}
