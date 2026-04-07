import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme_colors.dart';
import '../providers/app_provider.dart';
import '../widgets/water_progress_card.dart';
import '../widgets/water_log_entry.dart';
import '../widgets/quick_add_buttons.dart';

/// Water tracking screen - main hydration logger
class WaterTrackerScreen extends StatelessWidget {
  const WaterTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Water Tracker'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => _showHistoryDialog(context),
          ),
        ],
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
                // Progress card
                WaterProgressCard(
                  currentIntake: provider.todayWaterIntake,
                  dailyGoal: provider.todayWaterGoal,
                  progress: provider.waterProgress,
                ),
                
                const SizedBox(height: 24),
                
                // Quick add buttons
                const Text(
                  'Quick Add',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                const QuickAddButtons(),
                
                const SizedBox(height: 24),
                
                // Custom amount
                const Text(
                  'Custom Amount',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                _CustomAmountInput(),
                
                const SizedBox(height: 24),
                
                // Today's logs
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Today\'s Logs',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    if (provider.todayWaterLogs.isNotEmpty)
                      Text(
                        '${provider.todayWaterLogs.length} entries',
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                
                if (provider.todayWaterLogs.isEmpty)
                  _EmptyState()
                else
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: provider.todayWaterLogs.length,
                    itemBuilder: (context, index) {
                      final log = provider.todayWaterLogs[index];
                      return WaterLogEntry(
                        log: log,
                        onDelete: () => provider.deleteWaterLog(log.id!),
                      );
                    },
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showHistoryDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => const _HistorySheet(),
    );
  }
}

class _CustomAmountInput extends StatefulWidget {
  @override
  State<_CustomAmountInput> createState() => _CustomAmountInputState();
}

class _CustomAmountInputState extends State<_CustomAmountInput> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _controller,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              hintText: 'Enter amount (ml)',
              prefixIcon: Icon(Icons.local_drink),
            ),
          ),
        ),
        const SizedBox(width: 12),
        ElevatedButton(
          onPressed: () {
            final amount = int.tryParse(_controller.text);
            if (amount != null && amount > 0) {
              context.read<AppProvider>().addWaterLog(amount);
              _controller.clear();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Added $amount ml of water'),
                  backgroundColor: AppColors.success,
                  duration: const Duration(seconds: 2),
                ),
              );
            }
          },
          child: const Text('Add'),
        ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.primaryAqua.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(
            Icons.water_drop_outlined,
            size: 64,
            color: AppColors.primaryAqua.withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          const Text(
            'No water logged yet today',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Start tracking your hydration by adding your first glass!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _HistorySheet extends StatelessWidget {
  const _HistorySheet();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Weekly History',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          // Placeholder - would show weekly chart
          Container(
            height: 200,
            decoration: BoxDecoration(
              color: AppColors.primaryAqua.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Text(
                'Weekly chart would display here',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
