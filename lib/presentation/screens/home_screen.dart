import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../bloc/auth/auth_bloc.dart';
import '../bloc/auth/auth_state.dart';
import '../widgets/daily_goal_card.dart';
import '../widgets/continue_learning_card.dart';
import '../widgets/category_item.dart';
import 'vocabulary_screen.dart';
import 'grammar_screen.dart';
import 'phrases_screen.dart';
import 'listening_screen.dart';
import 'flashcard_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      body: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          final userName = (state is AuthAuthenticated) ? state.user.name : 'User';
          
          return CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 180.0,
                floating: false,
                pinned: true,
                backgroundColor: AppColors.primary,
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: const BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                    ),
                    child: SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Hello, $userName! 👋',
                                      style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 16),
                                    ),
                                    const Text(
                                      "Let's Learn\nSomething New\nToday!",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        height: 1.2,
                                      ),
                                    ),
                                  ],
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: Colors.white24,
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: const Row(
                                    children: [
                                      Icon(Icons.local_fire_department, color: Colors.orange, size: 20),
                                      SizedBox(width: 4),
                                      Text('7', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                      SizedBox(width: 2),
                                      Text('Day Streak', style: TextStyle(color: Colors.white70, fontSize: 10)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('My Languages', style: theme.textTheme.titleLarge),
                          TextButton(
                            onPressed: () => context.push('/language-selection'), 
                            child: const Text('See All'),
                          ),
                        ],
                      ),
                      const ContinueLearningCard(),
                      const SizedBox(height: 24),
                      Text('Categories', style: theme.textTheme.titleLarge),
                      const SizedBox(height: 16),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const VocabularyScreen())),
                              child: CategoryItem(icon: Icons.menu_book, label: 'Vocabulary', color: Colors.green.shade100, iconColor: Colors.green),
                            ),
                            const SizedBox(width: 16),
                            GestureDetector(
                              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const GrammarScreen())),
                              child: CategoryItem(icon: Icons.g_translate, label: 'Grammar', color: Colors.blue.shade100, iconColor: Colors.blue),
                            ),
                            const SizedBox(width: 16),
                            GestureDetector(
                              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const PhrasesScreen())),
                              child: CategoryItem(icon: Icons.chat_bubble, label: 'Phrases', color: Colors.orange.shade100, iconColor: Colors.orange),
                            ),
                            const SizedBox(width: 16),
                            GestureDetector(
                              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ListeningScreen())),
                              child: CategoryItem(icon: Icons.headset, label: 'Listening', color: Colors.purple.shade100, iconColor: Colors.purple),
                            ),
                            const SizedBox(width: 16),
                            GestureDetector(
                              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const FlashcardScreen())),
                              child: CategoryItem(icon: Icons.style, label: 'Flashcards', color: Colors.pink.shade100, iconColor: Colors.pink),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text('Daily Goal', style: theme.textTheme.titleLarge),
                      const SizedBox(height: 16),
                      const DailyGoalCard(),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
