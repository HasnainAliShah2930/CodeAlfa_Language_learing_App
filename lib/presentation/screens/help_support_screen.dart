import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(title: const Text('Help & Support')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(
            'How can we help you?',
            style: theme.textTheme.displayLarge?.copyWith(fontSize: 24),
          ),
          const SizedBox(height: 24),
          _buildFAQItem(
            theme,
            'How do I change my language?',
            'You can change your learning language from the profile screen by clicking on "My Languages" or from settings.',
          ),
          _buildFAQItem(
            theme,
            'How do I earn achievements?',
            'Achievements are earned by completing lessons, finishing quizzes with high scores, and maintaining a learning streak.',
          ),
          _buildFAQItem(
            theme,
            'Can I learn offline?',
            'Yes! The app is designed to work offline. Your progress will sync once you are back online.',
          ),
          const SizedBox(height: 32),
          Text(
            'Contact Us',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          _buildContactTile(theme, Icons.email_outlined, 'Email Support', 'support@languageapp.com'),
          _buildContactTile(theme, Icons.language_outlined, 'Visit Website', 'www.languageapp.com'),
          _buildContactTile(theme, Icons.chat_bubble_outline, 'Live Chat', 'Available 24/7'),
        ],
      ),
    );
  }

  Widget _buildFAQItem(ThemeData theme, String question, String answer) {
    return Theme(
      data: theme.copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        title: Text(question, style: const TextStyle(fontWeight: FontWeight.w500)),
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(answer, style: theme.textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }

  Widget _buildContactTile(ThemeData theme, IconData icon, String title, String subtitle) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title),
      subtitle: Text(subtitle, style: theme.textTheme.bodyMedium),
      onTap: () {},
    );
  }
}
