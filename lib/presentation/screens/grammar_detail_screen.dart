import 'package:flutter/material.dart';

class GrammarDetailScreen extends StatelessWidget {
  final String title;
  final String explanation;
  final List<String> examples;
  final List<String> exercises;

  const GrammarDetailScreen({
    super.key,
    required this.title,
    required this.explanation,
    required this.examples,
    required this.exercises,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Explanation', style: theme.textTheme.titleLarge),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(explanation, style: const TextStyle(fontSize: 16, height: 1.5)),
            ),
            const SizedBox(height: 32),
            Text('Examples', style: theme.textTheme.titleLarge),
            const SizedBox(height: 12),
            ...examples.map((e) => _buildItem(theme, e, Icons.lightbulb_outline, Colors.amber)),
            const SizedBox(height: 32),
            Text('Exercises', style: theme.textTheme.titleLarge),
            const SizedBox(height: 12),
            ...exercises.map((e) => _buildItem(theme, e, Icons.edit_note, Colors.blue)),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(ThemeData theme, String text, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 16),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 15))),
        ],
      ),
    );
  }
}
