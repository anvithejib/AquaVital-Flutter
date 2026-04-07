import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme_colors.dart';
import '../providers/app_provider.dart';

/// Settings and profile screen
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: Consumer<AppProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Profile card
              _ProfileCard(provider: provider),
              
              const SizedBox(height: 24),
              
              // Water goal
              const Text(
                'Water Goal',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              _WaterGoalSetting(provider: provider),
              
              const SizedBox(height: 24),
              
              // Appearance
              const Text(
                'Appearance',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              _DarkModeToggle(provider: provider),
              
              const SizedBox(height: 24),
              
              // Reminders
              const Text(
                'Reminders',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              _ReminderSettings(provider: provider),
              
              const SizedBox(height: 24),
              
              // Data management
              const Text(
                'Data Management',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              _DataManagementCard(),
              
              const SizedBox(height: 24),
              
              // About
              const Text(
                'About',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              _AboutCard(),
            ],
          );
        },
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  final AppProvider provider;

  const _ProfileCard({required this.provider});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.white.withOpacity(0.2),
            child: const Icon(
              Icons.person,
              size: 36,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  provider.currentUser?.name ?? 'User',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  provider.currentUser?.isGuest == true ? 'Guest User' : 'Registered User',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit, color: Colors.white),
            onPressed: () => _showEditProfileDialog(context, provider),
          ),
        ],
      ),
    );
  }

  void _showEditProfileDialog(BuildContext context, AppProvider provider) {
    final controller = TextEditingController(text: provider.currentUser?.name);
    final goalController = TextEditingController(text: provider.currentUser?.dailyWaterGoal.toString());

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: goalController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Daily Water Goal (ml)'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              final name = controller.text.trim();
              final goal = int.tryParse(goalController.text);
              
              if (name.isNotEmpty) {
                await provider.createUser(
                  name: name,
                  dailyWaterGoal: goal ?? 2000,
                  isGuest: provider.currentUser?.isGuest ?? false,
                );
              }
              
              if (context.mounted) {
                Navigator.pop(context);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}

class _WaterGoalSetting extends StatefulWidget {
  final AppProvider provider;

  const _WaterGoalSetting({required this.provider});

  @override
  State<_WaterGoalSetting> createState() => _WaterGoalSettingState();
}

class _WaterGoalSettingState extends State<_WaterGoalSetting> {
  late int _currentGoal;

  @override
  void initState() {
    super.initState();
    _currentGoal = widget.provider.todayWaterGoal;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Daily Water Goal'),
              Text(
                '$_currentGoal ml',
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryAqua,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Slider(
            value: _currentGoal.toDouble(),
            min: 1000,
            max: 4000,
            divisions: 12,
            label: '$_currentGoal ml',
            activeColor: AppColors.primaryAqua,
            onChanged: (value) {
              setState(() {
                _currentGoal = value.round();
              });
            },
            onChangeEnd: (value) {
              widget.provider.updateUserGoal(value.round());
            },
          ),
          const SizedBox(height: 8),
          const Text(
            'Recommended: 2000-2500 ml per day',
            style: TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _DarkModeToggle extends StatelessWidget {
  final AppProvider provider;

  const _DarkModeToggle({required this.provider});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Row(
            children: [
              Icon(Icons.dark_mode, color: AppColors.textSecondary),
              SizedBox(width: 12),
              Text('Dark Mode'),
            ],
          ),
          Switch(
            value: provider.isDarkMode,
            onChanged: (value) => provider.toggleDarkMode(),
            activeThumbColor: AppColors.primaryAqua,
          ),
        ],
      ),
    );
  }
}

class _ReminderSettings extends StatelessWidget {
  final AppProvider provider;

  const _ReminderSettings({required this.provider});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.notifications, color: AppColors.primaryAqua),
            title: const Text('Manage Reminders'),
            subtitle: Text('${provider.reminders.length} active reminders'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // Navigate to reminder management
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Reminder management coming soon'),
                  duration: Duration(seconds: 1),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _DataManagementCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.download, color: AppColors.primaryAqua),
            title: const Text('Export Data'),
            subtitle: const Text('Download your health data'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Export feature coming soon'),
                  duration: Duration(seconds: 1),
                ),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.delete_forever, color: AppColors.error),
            title: const Text('Clear All Data'),
            subtitle: const Text('Remove all logs and settings'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _showClearDataDialog(context),
          ),
        ],
      ),
    );
  }

  void _showClearDataDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All Data?'),
        content: const Text(
          'This will delete all your water logs, health logs, insights, and settings. This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // Clear data
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('All data cleared'),
                  backgroundColor: AppColors.error,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('Clear'),
          ),
        ],
      ),
    );
  }
}

class _AboutCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.info, color: AppColors.primaryAqua),
            title: const Text('About AquaVital'),
            subtitle: const Text('Version 1.0.0'),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: 'AquaVital',
                applicationVersion: '1.0.0',
                applicationIcon: const Icon(Icons.water_drop, size: 48, color: AppColors.primaryAqua),
                children: [
                  const Text(
                    'AquaVital is a water and health tracker app that helps you build healthy hydration habits while monitoring your overall wellness.',
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
