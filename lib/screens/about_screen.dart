// lib/screens/about_screen.dart
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  // --- App Information ---
  final String appVersion = '1.0.0';
  final String developerName = 'Abiy Setargew';

  // --- UPDATED CONTACT DETAILS ---
  final String contactEmail = 'abiysetargewkenaw@gmail.com'; // Your actual email
  final String telegramUrl = 'https://t.me/zearada10';        // Your Telegram link

  // Helper function to launch a URL
  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      // Could not launch the URL
      print('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Wudase Mariam'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // --- App Logo/Icon (Placeholder) ---
              Icon(
                Icons.book_online,
                size: 80,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 16),

              // --- App Name ---
              Text(
                'Wudase Mariam',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),

              // --- App Version ---
              Text(
                'Version $appVersion',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 24),

              // --- Teaching/Description Section ---
              const Card(
                elevation: 0,
                color: Color.fromARGB(255, 236, 233, 243),
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text(
                    'This application brings the sacred prayers of Wudase Mariam to your fingertips, allowing for daily spiritual reflection and devotion. May it be a source of peace and blessing in your life.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, height: 1.5),
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // --- Developer Credit ---
              Text(
                'Developed by',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 4),
              Text(
                developerName,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 32),
              const Divider(),

              // --- Action Buttons ---
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.email_outlined),
                title: const Text('Contact via Email'),
                onTap: () => _launchUrl('mailto:$contactEmail?subject=Feedback%20on%20Wudase%20Mariam%20App'),
              ),

              // --- NEW TELEGRAM TILE ---
              ListTile(
                leading: const Icon(Icons.telegram), // Telegram Icon
                title: const Text('Contact on Telegram'),
                onTap: () => _launchUrl(telegramUrl),
              ),

              ListTile(
                leading: const Icon(Icons.star_outline),
                title: const Text('Rate this App'),
                onTap: () {
                  // TODO: Replace with your app's actual store link when published
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
