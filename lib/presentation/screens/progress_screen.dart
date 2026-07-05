import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../core/constants/app_colors.dart';
import '../bloc/progress/progress_bloc.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(title: const Text('Progress')),
      body: BlocBuilder<ProgressBloc, ProgressState>(
        builder: (context, state) {
          if (state is ProgressLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is ProgressLoaded) {
            final p = state.progress;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Overall Progress', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: theme.cardColor,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: theme.brightness == Brightness.light ? [
                        BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)
                      ] : null,
                    ),
                    child: Row(
                      children: [
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              height: 100,
                              width: 100,
                              child: CircularProgressIndicator(
                                value: p.dailyGoalProgress,
                                strokeWidth: 10,
                                backgroundColor: theme.scaffoldBackgroundColor,
                                valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                              ),
                            ),
                            Text(
                              '${(p.dailyGoalProgress * 100).toInt()}%',
                              style: theme.textTheme.displayLarge?.copyWith(fontSize: 24)
                            ),
                          ],
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Well done! Keep going.', style: theme.textTheme.bodyMedium),
                              const SizedBox(height: 8),
                              _ProgressStat(theme: theme, label: 'Lessons Completed', value: '${p.completedLessons}', color: Colors.blue),
                              _ProgressStat(theme: theme, label: 'Words Learned', value: '${p.wordsLearned}', color: Colors.green),
                              _ProgressStat(theme: theme, label: 'Quizzes Taken', value: '${p.completedQuizzes}', color: Colors.orange),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Weekly Activity', style: theme.textTheme.titleLarge),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('${p.weeklyActivity.reduce((a, b) => a + b)}',
                              style: theme.textTheme.displayLarge?.copyWith(fontSize: 20)),
                          const Text('minutes', style: TextStyle(color: Colors.grey, fontSize: 10)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 200,
                    child: BarChart(
                      BarChartData(
                        alignment: BarChartAlignment.spaceAround,
                        maxY: 60,
                        barTouchData: BarTouchData(enabled: true),
                        titlesData: FlTitlesData(
                          show: true,
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, meta) {
                                const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                                int index = value.toInt();
                                if (index < 0 || index >= days.length) return const SizedBox();
                                return SideTitleWidget(
                                  axisSide: meta.axisSide,
                                  child: Text(days[index], style: const TextStyle(fontSize: 10, color: Colors.grey)),
                                );
                              },
                              reservedSize: 22,
                            ),
                          ),
                          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        ),
                        gridData: const FlGridData(show: false),
                        borderData: FlBorderData(show: false),
                        barGroups: List.generate(p.weeklyActivity.length, (i) {
                          return _makeGroupData(i, p.weeklyActivity[i].toDouble());
                        }),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Achievements', style: theme.textTheme.titleLarge),
                      TextButton(onPressed: () {}, child: const Text('See All')),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 120,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        AchievementCard(theme: theme, icon: Icons.local_fire_department, label: '7 Day Streak', color: Colors.orange),
                        AchievementCard(theme: theme, icon: Icons.star, label: 'First Quiz', color: Colors.blue),
                        AchievementCard(theme: theme, icon: Icons.emoji_events, label: '10 Lessons', color: Colors.amber),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }
          return const SizedBox();
        },
      ),
    );
  }

  BarChartGroupData _makeGroupData(int x, double y) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: AppColors.primary,
          width: 12,
          borderRadius: BorderRadius.circular(6),
        ),
      ],
    );
  }
}

class _ProgressStat extends StatelessWidget {
  final ThemeData theme;
  final String label;
  final String value;
  final Color color;

  const _ProgressStat({required this.theme, required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 11)),
          Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: color)),
        ],
      ),
    );
  }
}

class AchievementCard extends StatelessWidget {
  final ThemeData theme;
  final IconData icon;
  final String label;
  final Color color;

  const AchievementCard({super.key, required this.theme, required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: theme.brightness == Brightness.light ? [
          BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)
        ] : null,
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: color.withValues(alpha: 0.1), shape: BoxShape.circle),
            child: Icon(icon, color: color),
          ),
          const SizedBox(height: 8),
          Text(
            label, 
            textAlign: TextAlign.center, 
            style: theme.textTheme.bodyMedium?.copyWith(fontSize: 10, fontWeight: FontWeight.bold)
          ),
        ],
      ),
    );
  }
}
