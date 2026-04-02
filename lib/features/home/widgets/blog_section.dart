import 'package:flutter/material.dart';
import '../../../../shared/widgets/glassmorphic_container.dart';
import 'package:url_launcher/url_launcher.dart';

class BlogSection extends StatelessWidget {
  const BlogSection({super.key});

  final List<Map<String, String>> staticBlogs = const [
    {
      "title": "Flutter Clean Architecture in 2024",
      "preview": "A complete guide to organizing your Flutter projects with Riverpod and MVVM...",
      "link": "https://medium.com/"
    },
    {
      "title": "Optimizing Flutter Web Performance",
      "preview": "Learn how I achieved a 30% performance boost by tweaking the rendering engine...",
      "link": "https://medium.com/"
    },
    {
      "title": "My journey from Android to Flutter",
      "preview": "Reflecting on my career transition over the last 3.5 years as a mobile developer...",
      "link": "https://medium.com/"
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 60.0),
      constraints: const BoxConstraints(maxWidth: 1000),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Latest Articles",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF66FCF1),
            ),
          ),
          const SizedBox(height: 40),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: staticBlogs.length,
            separatorBuilder: (context, index) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              final blog = staticBlogs[index];
              return GlassmorphicContainer(
                padding: const EdgeInsets.all(24),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            blog["title"]!,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            blog["preview"]!,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    IconButton(
                      icon: const Icon(Icons.open_in_new, color: Color(0xFF66FCF1)),
                      onPressed: () => launchUrl(Uri.parse(blog["link"]!)),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
