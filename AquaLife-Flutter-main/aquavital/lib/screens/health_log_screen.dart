import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme_colors.dart';
import '../providers/app_provider.dart';

/// Health log screen for tracking sleep, exercise, mood, and weight
class HealthLogScreen extends StatefulWidget {
  const HealthLogScreen({super.key});

  @override
  State<HealthLogScreen> createState() => _HealthLogScreenState();
}

class _HealthLogScreenState extends State<HealthLogScreen> {
  final _sleepController = TextEditingController();
  final _stepsController = TextEditingController();
  final _exerciseController = TextEditingController();
  final _weightController = TextEditingController();
  final _notesController = TextEditingController();
  int _moodScore = 3;

  @override
  void dispose() {
    _sleepController.dispose();
    _stepsController.dispose();
    _exerciseController.dispose();
    _weightController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Log'),
      ),
      body: Consumer<AppProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          // Pre-fill if today's log exists
          if (provider.todayHealthLog != null) {
            final log = provider.todayHealthLog!;
            if (log.sleepHours != null) {
              _sleepController.text = log.sleepHours.toString();
            }
            if (log.steps != null) {
              _stepsController.text = log.steps.toString();
            }
            if (log.exerciseMinutes != null) {
              _exerciseController.text = log.exerciseMinutes.toString();
            }
            if (log.weight != null) {
              _weightController.text = log.weight.toString();
            }
            if (log.notes != null) {
              _notesController.text = log.notes!;
            }
            if (log.moodScore != null) {
              _moodScore = log.moodScore!;
            }
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Sleep
                _buildSection(
                  title: '😴 Sleep',
                  icon: Icons.bedtime,
                  child: TextField(
                    controller: _sleepController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Hours of sleep',
                      suffixText: 'hours',
                    ),
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // Steps
                _buildSection(
                  title: '🚶 Steps',
                  icon: Icons.directions_walk,
                  child: TextField(
                    controller: _stepsController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Step count',
                      suffixText: 'steps',
                    ),
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // Exercise
                _buildSection(
                  title: '🏃 Exercise',
                  icon: Icons.fitness_center,
                  child: TextField(
                    controller: _exerciseController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Exercise duration',
                      suffixText: 'minutes',
                    ),
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // Mood
                _buildSection(
                  title: '😊 Mood',
                  icon: Icons.mood,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: List.generate(5, (index) {
                          final mood = index + 1;
                          return GestureDetector(
                            onTap: () => setState(() => _moodScore = mood),
                            child: Icon(
                              _getMoodIcon(mood),
                              size: 40,
                              color: mood <= _moodScore
                                  ? AppColors.primaryAqua
                                  : AppColors.textLight,
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _getMoodLabel(_moodScore),
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // Weight (optional)
                _buildSection(
                  title: '⚖️ Weight',
                  icon: Icons.monitor_weight,
                  child: TextField(
                    controller: _weightController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Weight (optional)',
                      suffixText: 'kg',
                    ),
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // Notes
                _buildSection(
                  title: '📝 Notes',
                  icon: Icons.note,
                  child: TextField(
                    controller: _notesController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'How are you feeling today?',
                    ),
                  ),
                ),
                
                const SizedBox(height: 32),
                
                // Save button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => _saveHealthLog(context, provider),
                    icon: const Icon(Icons.save),
                    label: const Text('Save Health Log'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.primaryAqua, size: 24),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  IconData _getMoodIcon(int mood) {
    switch (mood) {
      case 1:
        return Icons.sentiment_very_dissatisfied;
      case 2:
        return Icons.sentiment_dissatisfied;
      case 3:
        return Icons.sentiment_neutral;
      case 4:
        return Icons.sentiment_satisfied;
      case 5:
        return Icons.sentiment_very_satisfied;
      default:
        return Icons.sentiment_neutral;
    }
  }

  String _getMoodLabel(int mood) {
    switch (mood) {
      case 1:
        return 'Very Bad';
      case 2:
        return 'Bad';
      case 3:
        return 'Neutral';
      case 4:
        return 'Good';
      case 5:
        return 'Excellent';
      default:
        return '';
    }
  }

  void _saveHealthLog(BuildContext context, AppProvider provider) async {
    final sleepHours = double.tryParse(_sleepController.text);
    final steps = int.tryParse(_stepsController.text);
    final exerciseMinutes = int.tryParse(_exerciseController.text);
    final weight = double.tryParse(_weightController.text);
    final notes = _notesController.text.isEmpty ? null : _notesController.text;

    await provider.saveHealthLog(
      sleepHours: sleepHours,
      steps: steps,
      exerciseMinutes: exerciseMinutes,
      moodScore: _moodScore,
      weight: weight,
      notes: notes,
    );

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Health log saved successfully!'),
          backgroundColor: AppColors.success,
        ),
      );
    }
  }
}
