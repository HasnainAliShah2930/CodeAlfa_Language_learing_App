import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/constants/app_colors.dart';
import '../../core/di/injection_container.dart';
import '../bloc/auth/auth_bloc.dart';
import '../bloc/auth/auth_state.dart';
import '../bloc/achievement/achievement_bloc.dart';

class AchievementScreen extends StatelessWidget {
  const AchievementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authState = context.read<AuthBloc>().state;
    int userId = 0;
    if (authState is AuthAuthenticated) {
      userId = authState.user.id;
    }

    return BlocProvider(
      create: (context) => sl<AchievementBloc>()..add(LoadAchievements(userId)),
      child: Scaffold(
        appBar: AppBar(title: const Text('Achievements')),
        body: BlocBuilder<AchievementBloc, AchievementState>(
          builder: (context, state) {
            if (state is AchievementLoading) return const Center(child: CircularProgressIndicator());
            if (state is AchievementsLoaded) {
              final all = state.allAchievements;
              final userIds = state.userAchievements.map((e) => e.id).toSet();

              return GridView.builder(
                padding: const EdgeInsets.all(24),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.8,
                ),
                itemCount: all.length,
                itemBuilder: (context, index) {
                  final a = all[index];
                  final isUnlocked = userIds.contains(a.id);
                  return Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: theme.cardColor,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: theme.brightness == Brightness.light ? [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 10,
                        ),
                      ] : null,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: isUnlocked ? AppColors.primary.withValues(alpha: 0.1) : Colors.grey.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.emoji_events,
                            color: isUnlocked ? AppColors.primary : Colors.grey,
                            size: 40,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          a.title,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: isUnlocked 
                              ? (theme.brightness == Brightness.light ? Colors.black : Colors.white) 
                              : Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          a.description,
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 10, color: theme.textTheme.bodyMedium?.color),
                        ),
                      ],
                    ),
                  );
                },
              );
            }
            if (state is AchievementError) return Center(child: Text(state.message));
            return const Center(child: Text("No achievements found"));
          },
        ),
      ),
    );
  }
}
