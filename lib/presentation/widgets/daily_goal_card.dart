import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../core/constants/app_colors.dart';
import '../bloc/progress/progress_bloc.dart';

class DailyGoalCard extends StatelessWidget {
  const DailyGoalCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return BlocBuilder<ProgressBloc, ProgressState>(
      builder: (context, state) {
        if (state is ProgressLoaded) {
          final p = state.progress;
          return Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: theme.cardColor,
              borderRadius: BorderRadius.circular(25),
              boxShadow: theme.brightness == Brightness.light ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ] : null,
            ),
            child: Row(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      height: 80,
                      width: 80,
                      child: CircularProgressIndicator(
                        value: p.dailyGoalProgress,
                        strokeWidth: 8,
                        backgroundColor: theme.scaffoldBackgroundColor,
                        valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${(p.dailyGoalProgress * 100).toInt()}%',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontSize: 18,
                            color: theme.brightness == Brightness.light ? Colors.black : Colors.white
                          )
                        ),
                        Text('${(p.dailyGoalProgress * 30).toInt()} / 30',
                            style: theme.textTheme.bodyMedium?.copyWith(fontSize: 10)),
                        Text('minutes', style: theme.textTheme.bodyMedium?.copyWith(fontSize: 10)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: SizedBox(
                    height: 80,
                    child: BarChart(
                      BarChartData(
                        alignment: BarChartAlignment.spaceAround,
                        maxY: 60,
                        barTouchData: BarTouchData(enabled: false),
                        titlesData: FlTitlesData(
                          show: true,
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, meta) {
                                const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                                int index = value.toInt();
                                if (index < 0 || index >= days.length) return const SizedBox();
                                return SideTitleWidget(
                                  axisSide: meta.axisSide,
                                  child: Text(
                                    days[index], 
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      fontSize: 10,
                                      color: theme.brightness == Brightness.light ? Colors.black54 : Colors.white60
                                    )
                                  ),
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
                ),
              ],
            ),
          );
        }
        return const Center(child: CircularProgressIndicator());
      },
    );
  }

  BarChartGroupData _makeGroupData(int x, double y) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: x == 6 ? AppColors.primary : AppColors.primary.withValues(alpha: 0.3),
          width: 8,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    );
  }
}
