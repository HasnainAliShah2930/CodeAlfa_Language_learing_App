import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';

import '../../data/repositories/settings_repository_impl.dart';
import '../../core/di/injection_container.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  void _completeOnboarding() async {
    await sl<SettingsRepository>().setOnboardingCompleted(true);
    if (mounted) {
      context.go('/login');
    }
  }

  final List<OnboardingData> _data = [
    OnboardingData(
      title: 'Learn Languages\nThe Smart Way',
      description: 'Learn new words, phrases and grammar with interactive lessons and fun quizzes.',
      image: Icons.menu_book_rounded,
    ),
    OnboardingData(
      title: 'Track Your\nDaily Progress',
      description: 'Set daily goals and track your improvements with detailed charts.',
      image: Icons.analytics_rounded,
    ),
    OnboardingData(
      title: 'Practice with\nFlashcards',
      description: 'Memorize words faster with our interactive spaced repetition system.',
      image: Icons.style_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemCount: _data.length,
                itemBuilder: (context, index) {
                  return OnboardingPage(data: _data[index]);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _data.length,
                      (index) => AnimatedContainer(
                        duration: 300.ms,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 8,
                        width: _currentPage == index ? 24 : 8,
                        decoration: BoxDecoration(
                          color: _currentPage == index ? AppColors.primary : Colors.grey.shade400,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: () {
                      if (_currentPage == _data.length - 1) {
                        _completeOnboarding();
                      } else {
                        _pageController.nextPage(
                          duration: 300.ms,
                          curve: Curves.easeInOut,
                        );
                      }
                    },
                    child: Text(_currentPage == _data.length - 1 ? 'Get Started' : 'Next'),
                  ),
                  TextButton(
                    onPressed: _completeOnboarding,
                    child: Text('Skip', style: TextStyle(color: theme.textTheme.bodyMedium?.color)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OnboardingData {
  final String title;
  final String description;
  final IconData image;

  OnboardingData({required this.title, required this.description, required this.image});
}

class OnboardingPage extends StatelessWidget {
  final OnboardingData data;

  const OnboardingPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(data.image, size: 200, color: AppColors.primary)
              .animate()
              .scale(duration: 600.ms),
          const SizedBox(height: 40),
          Text(
            data.title,
            textAlign: TextAlign.center,
            style: theme.textTheme.displayLarge?.copyWith(fontSize: 28),
          ),
          const SizedBox(height: 16),
          Text(
            data.description,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }
}
