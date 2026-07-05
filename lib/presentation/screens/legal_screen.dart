import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Privacy Policy')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Text(
          "Privacy Policy\n\nLast updated: July 2026\n\n1. Information Collection: We collect information you provide directly to us when you create an account, such as your name and email address.\n\n2. Usage: We use this information to personalize your learning experience and track your progress.\n\n3. Data Security: We implement appropriate security measures to protect your personal data from unauthorized access or disclosure.\n\n4. Contact: If you have any questions about this Privacy Policy, please contact us at support@languageapp.com.",
          style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
        ),
      ),
    );
  }
}

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Terms & Conditions')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Text(
          "Terms and Conditions\n\n1. Acceptance of Terms: By accessing this app, you agree to be bound by these terms of use.\n\n2. License: We grant you a personal, non-transferable license to use the app for your own learning purposes.\n\n3. User Conduct: You agree not to use the app for any illegal purposes or to interfere with its operation.\n\n4. Termination: We reserve the right to terminate your access to the app for any violation of these terms.",
          style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
        ),
      ),
    );
  }
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.translate_rounded, size: 80, color: Colors.blue),
              const SizedBox(height: 24),
              Text(
                'Learn Languages',
                style: theme.textTheme.displayLarge?.copyWith(fontSize: 32),
              ),
              const SizedBox(height: 8),
              Text(
                'Version 1.0.0',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),
              Text(
                'Our mission is to make language learning accessible, fun, and effective for everyone, anywhere in the world.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge,
              ),
              const Spacer(),
              const Text(
                '© 2026 Language Learning App Inc.',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
