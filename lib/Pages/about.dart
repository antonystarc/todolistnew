import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  // Replace these with your actual URLs
  final String instagramUrl = 'https://www.instagram.com/sanjaygkrish';
  final String youtubeUrl = 'https://www.youtube.com/@sanjaygstark';
  final String appVersion = 'Version 1.0.0';

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);

    if (!await launchUrl(
      uri,
      mode: LaunchMode.platformDefault, // safer for Android
    )) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                const Text(
                  'This application is a simple Todo List and utility app.\n\n'
                  'Follow us on social media for updates!',
                  style: TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const FaIcon(
                        FontAwesomeIcons.instagram,
                        color: Colors.purple,
                        size: 40,
                      ),
                      onPressed: () => _launchUrl(instagramUrl),
                    ),
                    const SizedBox(width: 32),
                    IconButton(
                      icon: const FaIcon(
                        FontAwesomeIcons.youtube,
                        color: Colors.red,
                        size: 40,
                      ),
                      onPressed: () => _launchUrl(youtubeUrl),
                    ),
                  ],
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Text(
                appVersion,
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
