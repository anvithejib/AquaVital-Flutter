import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme_colors.dart';
import '../providers/app_provider.dart';

/// Quick add buttons for common water amounts
class QuickAddButtons extends StatelessWidget {
  const QuickAddButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final quickAmounts = [
      {'amount': 150, 'label': 'Small Glass', 'icon': Icons.local_drink},
      {'amount': 250, 'label': 'Glass', 'icon': Icons.water_drop},
      {'amount': 350, 'label': 'Mug', 'icon': Icons.coffee},
      {'amount': 500, 'label': 'Bottle', 'icon': Icons.water},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        childAspectRatio: 0.85,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: quickAmounts.length,
      itemBuilder: (context, index) {
        final item = quickAmounts[index];
        return _QuickAddButton(
          amount: item['amount'] as int,
          label: item['label'] as String,
          icon: item['icon'] as IconData,
        );
      },
    );
  }
}

class _QuickAddButton extends StatelessWidget {
  final int amount;
  final String label;
  final IconData icon;

  const _QuickAddButton({
    required this.amount,
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          context.read<AppProvider>().addWaterLog(amount);
          
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Added $amount ml ($label)'),
              backgroundColor: AppColors.success,
              duration: const Duration(seconds: 1),
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.primaryAqua.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.primaryAqua.withOpacity(0.3),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: AppColors.primaryAqua,
                size: 28,
              ),
              const SizedBox(height: 8),
              Text(
                '${amount}ml',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
