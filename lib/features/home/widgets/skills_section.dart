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
                    Expanded(child: _buildSkillCategory("Mobile & Frontend", ["Flutter", "Dart", "Firebase", "State Management (Riverpod/Bloc)"], [95, 95, 85, 90])),
                    const SizedBox(width: 40),
                    Expanded(child: _buildSkillCategory("Tools & Architecture", ["Clean Architecture", "MVVM", "Git/GitHub", "App Publishing"], [90, 90, 85, 95])),
                  ],
                );
              } else {
                return Column(
                  children: [
                    _buildSkillCategory("Mobile & Frontend", ["Flutter", "Dart", "Firebase", "State Management (Riverpod/Bloc)"], [95, 95, 85, 90]),
                    const SizedBox(height: 40),
                    _buildSkillCategory("Tools & Architecture", ["Clean Architecture", "MVVM", "Git/GitHub", "App Publishing"], [90, 90, 85, 95]),
                  ],
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSkillCategory(String title, List<String> skills, List<int> percentages) {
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
            _AnimatedProgressBar(skill: skills[i], percentage: percentages[i]),
            if (i < skills.length - 1) const SizedBox(height: 16),
          ]
        ],
      ),
    );
  }
}

class _AnimatedProgressBar extends StatelessWidget {
  final String skill;
  final int percentage;

  const _AnimatedProgressBar({required this.skill, required this.percentage});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(skill, style: const TextStyle(color: Colors.white70)),
            Text("$percentage%", style: const TextStyle(color: Color(0xFF45A29E))),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          height: 8,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white10,
            borderRadius: BorderRadius.circular(4),
          ),
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: percentage / 100),
            duration: const Duration(seconds: 2),
            curve: Curves.easeOutCubic,
            builder: (context, value, child) {
              return FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: value,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF45A29E), Color(0xFF66FCF1)],
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
