import 'package:flutter/material.dart';
import '../domain/models/project_model.dart';
import 'package:go_router/go_router.dart';

class ProjectDetailScreen extends StatelessWidget {
  final String projectId;
  const ProjectDetailScreen({super.key, required this.projectId});

  @override
  Widget build(BuildContext context) {
    // For demo purposes, fetch from dummy data
    final project = dummyProjects.firstWhere(
      (p) => p.id == projectId,
      orElse: () => dummyProjects.first,
    );

    return Scaffold(
      backgroundColor: const Color(0xFF0B0C10),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF66FCF1)),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Hero Image
            Container(
              height: 300,
              color: Colors.white12,
              child: const Center(
                child: Icon(Icons.image, size: 80, color: Colors.white24),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 800),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        project.title,
                        style: const TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 12,
                        runSpacing: 8,
                        children: project.techStack.map((tech) => Chip(
                          label: Text(tech, style: const TextStyle(color: Colors.black)),
                          backgroundColor: const Color(0xFF66FCF1),
                        )).toList(),
                      ),
                      const SizedBox(height: 40),
                      _buildSection("Overview", project.description),
                      const SizedBox(height: 24),
                      _buildSection("Problem Statement", project.problemStatement),
                      const SizedBox(height: 24),
                      _buildSection("Role & Leadership Contribution", project.roleAndLeadership),
                      const SizedBox(height: 24),
                      if (project.keyFeatures.isNotEmpty) ...[
                        _buildBulletList("Key Features", project.keyFeatures),
                        const SizedBox(height: 24),
                      ],
                      _buildSection("Challenges & Solutions", project.challengesAndSolutions),
                      const SizedBox(height: 24),
                      _buildSection("Measurable Impact", project.measurableImpact),
                      const SizedBox(height: 24),
                      _buildSection("Key Learnings", project.keyLearnings),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    if (content.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF45A29E),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          content,
          style: const TextStyle(
            fontSize: 18,
            color: Colors.white70,
            height: 1.6,
          ),
        ),
      ],
    );
  }

  Widget _buildBulletList(String title, List<String> items) {
    if (items.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF45A29E),
          ),
        ),
        const SizedBox(height: 16),
        ...items.map((item) => Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("• ", style: TextStyle(fontSize: 18, color: Color(0xFF66FCF1))),
                  Expanded(
                    child: Text(
                      item,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.white70,
                        height: 1.6,
                      ),
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }
}
