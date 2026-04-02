import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../shared/widgets/gradient_text.dart';
import '../../../core/utils/responsive_layout.dart';
import '../../../shared/widgets/animated_wrappers.dart';
import '../../../shared/widgets/custom_button.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onViewProjectsTap;
  const HeroSection({super.key, required this.onViewProjectsTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        minHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: ResponsiveLayout.horizontalPadding(context),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SlideUpWrapper(
            delay: const Duration(milliseconds: 100),
            child: Text(
              'Hi, my name is',
              style: GoogleFonts.inter(
                fontSize: 18,
                color: Theme.of(context).primaryColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(height: 16),
          SlideUpWrapper(
            delay: const Duration(milliseconds: 200),
            child: GradientText(
              'Preeti Vishwakarma.',
              gradient: const LinearGradient(
                colors: [Color(0xFF66FCF1), Color(0xFFC7F3ED), Color(0xFF66FCF1)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              style: GoogleFonts.inter(
                fontSize: ResponsiveLayout.heroFontSize(context),
                fontWeight: FontWeight.bold,
                height: 1.1,
              ),
            ),
          ),
          const SizedBox(height: 16),
          SlideUpWrapper(
            delay: const Duration(milliseconds: 300),
            child: Text(
              'I build scalable Flutter apps that ship and perform.',
              style: GoogleFonts.inter(
                fontSize: ResponsiveLayout.heroFontSize(context) * 0.7,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).textTheme.bodyLarge!.color,
                height: 1.1,
              ),
            ),
          ),
          const SizedBox(height: 24),
          SlideUpWrapper(
            delay: const Duration(milliseconds: 400),
            child: SizedBox(
              width: 600,
              child: Text(
                'Senior Flutter Developer and Mobile Team Lead with 3.5+ years of experience delivering 8+ production apps across e-commerce, social, recruitment, and service platforms. I specialize in Flutter, Dart, Firebase, REST APIs, payment integrations, and performance optimization for Android and iOS.\n\nI lead delivery from requirements to release, mentor developers through code reviews and pairing, and build maintainable mobile products that balance user experience, business goals, and engineering quality.',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  height: 1.6,
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
          SlideUpWrapper(
            delay: const Duration(milliseconds: 500),
            child: Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                CustomButton(
                  text: 'View Projects',
                  onPressed: onViewProjectsTap,
                  icon: Icons.work_outline,
                ),
                CustomButton(
                  text: 'Download Resume',
                  onPressed: () async {
                    try {
                      if (kIsWeb) {
                        // In Flutter Web, assets are served from the assets directory
                        final url = Uri.parse('assets/Preeti_Vishwakarma_Resume.pdf');
                        await launchUrl(url);
                      } else {
                        // Provide a hosted fallback for mobile
                        final url = Uri.parse('assets/Preeti_Vishwakarma_Resume.pdf');
                        await launchUrl(url, mode: LaunchMode.externalApplication);
                      }
                    } catch (e) {
                      debugPrint('Error launching resume: $e');
                    }
                  },
                  isPrimary: false,
                  icon: Icons.download,
                ),
                IconButton(
                  onPressed: () => launchUrl(Uri.parse('https://github.com/preetivishwakarma154')),
                  icon: const FaIcon(FontAwesomeIcons.github, size: 28),
                  color: Colors.white,
                ),
                IconButton(
                  onPressed: () => launchUrl(Uri.parse('https://linkedin.com/in/preeti-vishwakarma-bb5173211')),
                  icon: const FaIcon(FontAwesomeIcons.linkedin, size: 28),
                  color: Colors.white,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
