import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../core/theme_colors.dart';
import '../providers/app_provider.dart';
import '../services/database_helper.dart';

/// Analytics dashboard with charts
class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Analytics'),
      ),
      body: Consumer<AppProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Weekly water intake chart
                const Text(
                  'Weekly Water Intake',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                _WeeklyWaterChart(),
                
                const SizedBox(height: 32),
                
                // Sleep trend chart
                const Text(
                  'Sleep Trend (7 Days)',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                _SleepTrendChart(),
                
                const SizedBox(height: 32),
                
                // Mood & Exercise chart
                const Text(
                  'Mood & Exercise (7 Days)',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                _MoodExerciseChart(),
                
                const SizedBox(height: 32),
                
                // Streaks summary
                const Text(
                  'Current Streaks',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                _StreaksSummary(),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _WeeklyWaterChart extends StatefulWidget {
  @override
  State<_WeeklyWaterChart> createState() => _WeeklyWaterChartState();
}

class _WeeklyWaterChartState extends State<_WeeklyWaterChart> {
  List<FlSpot> _spots = [];
  double _maxY = 2500;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final provider = context.read<AppProvider>();
    if (provider.currentUser == null) {
      setState(() => _loading = false);
      return;
    }

    final now = DateTime.now();
    final db = DatabaseHelper.instance;
    final spots = <FlSpot>[];
    double maxY = 2500;

    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final dateString = '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
      final total = await db.getTotalWaterForDay(provider.currentUser!.id!, dateString);
      
      if (total > maxY) maxY = total.toDouble();
      spots.add(FlSpot((6 - i).toDouble(), total.toDouble()));
    }

    setState(() {
      _spots = spots;
      _maxY = maxY;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading || _spots.isEmpty) {
      return Container(
        height: 200,
        decoration: BoxDecoration(
          color: AppColors.primaryAqua.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Center(
          child: Text(
            'No data yet. Start logging water intake!',
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ),
      );
    }

    return Container(
      height: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: LineChart(
        LineChartData(
          gridData: const FlGridData(show: true, drawVerticalLine: false),
          titlesData: FlTitlesData(
            leftTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: true, reservedSize: 50),
            ),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                  final index = value.toInt();
                  if (index >= 0 && index < 7) {
                    return Text(
                      days[index],
                      style: const TextStyle(fontSize: 10),
                    );
                  }
                  return const Text('');
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: _spots,
              isCurved: true,
              color: AppColors.primaryAqua,
              barWidth: 3,
              dotData: const FlDotData(show: true),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [
                    AppColors.primaryAqua.withOpacity(0.3),
                    AppColors.primaryAqua.withOpacity(0.05),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ],
          minY: 0,
          maxY: _maxY,
        ),
      ),
    );
  }
}

class _SleepTrendChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Placeholder - would load sleep data similar to water chart
    return Container(
      height: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: const Center(
        child: Text(
          'Sleep trend chart will display here',
          style: TextStyle(color: AppColors.textSecondary),
        ),
      ),
    );
  }
}

class _MoodExerciseChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Placeholder
    return Container(
      height: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: const Center(
        child: Text(
          'Mood & exercise chart will display here',
          style: TextStyle(color: AppColors.textSecondary),
        ),
      ),
    );
  }
}

class _StreaksSummary extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        if (provider.streaks.isEmpty) {
          return const _EmptyStreaks();
        }

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 2.5,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: provider.streaks.length,
          itemBuilder: (context, index) {
            final streak = provider.streaks[index];
            return _StreakCard(
              type: streak.streakType,
              count: streak.currentStreak,
              longest: streak.longestStreak,
            );
          },
        );
      },
    );
  }
}

class _StreakCard extends StatelessWidget {
  final String type;
  final int count;
  final int longest;

  const _StreakCard({
    required this.type,
    required this.count,
    required this.longest,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                _getStreakIcon(type),
                color: AppColors.primaryAqua,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                type.capitalize(),
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '$count days',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryAqua,
            ),
          ),
          Text(
            'Best: $longest days',
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getStreakIcon(String type) {
    switch (type) {
      case 'water':
        return Icons.water_drop;
      case 'sleep':
        return Icons.bedtime;
      case 'exercise':
        return Icons.fitness_center;
      case 'mood':
        return Icons.mood;
      default:
        return Icons.star;
    }
  }
}

class _EmptyStreaks extends StatelessWidget {
  const _EmptyStreaks();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.primaryAqua.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Text(
          'Start logging to build streaks!',
          style: TextStyle(color: AppColors.textSecondary),
        ),
      ),
    );
  }
}

extension StringCapExtension on String {
  String capitalize() {
    return isEmpty ? this : "${this[0].toUpperCase()}${substring(1)}";
  }
}
