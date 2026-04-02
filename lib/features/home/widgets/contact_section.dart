import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import '../../../../shared/widgets/glassmorphic_container.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  bool _isSubmitting = false;

  void _sendMessage() async {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final message = _messageController.text.trim();

    if (name.isEmpty || email.isEmpty || message.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields.", style: TextStyle(color: Colors.white))),
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    try {
      // Using String.fromEnvironment allows configuring the real Formspree/Firebase endpoint during CI/CD
      // e.g., --dart-define=CONTACT_API_URL=https://formspree.io/f/your_id
      const String apiUrl = String.fromEnvironment('CONTACT_API_URL', defaultValue: 'https://formspree.io/f/placeholder_form_id');
      
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'name': name, 'email': email, 'message': message}),
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Message sent! I'll get back to you soon.", style: TextStyle(color: Colors.white))),
          );
          _nameController.clear();
          _emailController.clear();
          _messageController.clear();
        }
      } else {
        throw Exception("Server returned ${response.statusCode}");
      }
    } catch (e) {
      if (mounted) {
        // Fallback or error message for missing endpoint
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to send: Ensure CONTACT_API_URL is set. ($e)", style: const TextStyle(color: Colors.white))),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 60.0),
      constraints: const BoxConstraints(maxWidth: 800),
      child: Column(
        children: [
          const Text(
            "Get In Touch",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF66FCF1),
            ),
          ),
          const SizedBox(height: 40),
          const Text(
            "Open to Senior Flutter roles, mobile leadership opportunities, and product-focused teams building meaningful user experiences. If you are hiring for cross-platform mobile development, team leadership, or Firebase-backed products, I would love to connect.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              height: 1.7,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 28),
          GlassmorphicContainer(
            padding: const EdgeInsets.all(32),
            child: Column(
              children: [
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: "Name",
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.black12,
                  ),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: _emailController,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.black12,
                  ),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: _messageController,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: "Message",
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.black12,
                  ),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _isSubmitting ? null : _sendMessage,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF66FCF1),
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: _isSubmitting 
                        ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.black))
                        : const Text("Send Message", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 60),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const FaIcon(FontAwesomeIcons.linkedin, size: 30, color: Colors.white70),
                onPressed: () => _launchURL("https://linkedin.com/in/preeti-vishwakarma-bb5173211"),
              ),
              const SizedBox(width: 20),
              IconButton(
                icon: const FaIcon(FontAwesomeIcons.github, size: 30, color: Colors.white70),
                onPressed: () => _launchURL("https://github.com/preetivishwakarma154"),
              ),
              const SizedBox(width: 20),
              IconButton(
                icon: const FaIcon(FontAwesomeIcons.penNib, size: 30, color: Colors.white70),
                onPressed: () => _launchURL("https://vishwakarmaji154.blogspot.com/"),
              ),
            ],
          ),
          const SizedBox(height: 40),
          const Text("Designed & Built by Preeti Vishwakarma", style: TextStyle(color: Colors.white38)),
        ],
      ),
    );
  }

  Future<void> _launchURL(String url) async {
    if (!await launchUrl(Uri.parse(url))) {
      debugPrint('Could not launch $url');
    }
  }
}
