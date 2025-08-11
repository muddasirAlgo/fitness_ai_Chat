import 'package:flutter/material.dart';
import '../../components/app_text.dart';
import '../../theme/app_colors.dart';

class ProgressDetailScreen extends StatefulWidget {
  const ProgressDetailScreen({super.key});

  @override
  State<ProgressDetailScreen> createState() => _ProgressDetailScreenState();
}

class _ProgressDetailScreenState extends State<ProgressDetailScreen> {
  int selectedDay = DateTime.now().day;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: AppText.titleLarge(
          text: 'Progress Details',
          color: AppColors.white,
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Date Selector
            _buildDateSelector(),
            
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Daily Overview
                      _buildDailyOverview(),
                      
                      const SizedBox(height: 24),
                      
                      // Detailed Progress Cards
                      _buildDetailedProgressCards(),
                      
                      const SizedBox(height: 24),
                      
                      // Weekly Progress Chart
                      _buildWeeklyProgressChart(),
                      
                      const SizedBox(height: 24),
                      
                      // Goals Section
                      _buildGoalsSection(),
                      
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateSelector() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: List.generate(7, (index) {
          final day = DateTime.now().subtract(Duration(days: 6 - index));
          final isSelected = day.day == selectedDay;
          
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => selectedDay = day.day),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 2),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    AppText.bodySmall(
                      text: _getDayName(day.weekday),
                      color: isSelected ? AppColors.white : AppColors.textSecondary,
                    ),
                    const SizedBox(height: 4),
                    AppText.titleMedium(
                      text: day.day.toString(),
                      color: isSelected ? AppColors.white : AppColors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  String _getDayName(int weekday) {
    switch (weekday) {
      case 1: return 'Mon';
      case 2: return 'Tue';
      case 3: return 'Wed';
      case 4: return 'Thu';
      case 5: return 'Fri';
      case 6: return 'Sat';
      case 7: return 'Sun';
      default: return '';
    }
  }

  Widget _buildDailyOverview() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          AppText.titleLarge(
            text: 'Daily Overview',
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildOverviewItem('Steps', '8,432', '85%'),
              _buildOverviewItem('Calories', '2,156', '72%'),
              _buildOverviewItem('Active Time', '45m', '90%'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewItem(String label, String value, String percentage) {
    return Column(
      children: [
        AppText.titleLarge(
          text: value,
          fontWeight: FontWeight.w700,
          color: AppColors.primary,
        ),
        const SizedBox(height: 4),
        AppText.bodySmall(
          text: label,
          color: AppColors.textSecondary,
        ),
        const SizedBox(height: 2),
        AppText.bodySmall(
          text: percentage,
          color: AppColors.primary,
          fontWeight: FontWeight.w600,
        ),
      ],
    );
  }

  Widget _buildDetailedProgressCards() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Detailed Progress',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        _buildDetailedProgressCard(
          title: 'Steps',
          current: '8,432',
          target: '10,000',
          progress: 0.84,
          icon: Icons.directions_walk,
          color: Colors.blue,
        ),
        
        const SizedBox(height: 12),
        
        _buildDetailedProgressCard(
          title: 'Water Intake',
          current: '2.5',
          target: '3.0',
          progress: 0.83,
          icon: Icons.water_drop,
          color: Colors.cyan,
          unit: 'L',
        ),
        
        const SizedBox(height: 12),
        
        _buildDetailedProgressCard(
          title: 'Sleep',
          current: '7.5',
          target: '8.0',
          progress: 0.94,
          icon: Icons.bedtime,
          color: Colors.indigo,
          unit: 'hrs',
        ),
        
        const SizedBox(height: 12),
        
        _buildDetailedProgressCard(
          title: 'Calories Burned',
          current: '2,156',
          target: '3,000',
          progress: 0.72,
          icon: Icons.local_fire_department,
          color: Colors.orange,
        ),
      ],
    );
  }

  Widget _buildDetailedProgressCard({
    required String title,
    required String current,
    required String target,
    required double progress,
    required IconData icon,
    required Color color,
    String unit = '',
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText.titleMedium(
                      text: title,
                      fontWeight: FontWeight.w600,
                    ),
                    AppText.bodySmall(
                      text: '$current$unit / $target$unit',
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ),
              AppText.titleMedium(
                text: '${(progress * 100).toInt()}%',
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: AppColors.background,
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 8,
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyProgressChart() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Weekly Progress',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        Container(
          height: 200,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.primary.withOpacity(0.3)),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText.bodyMedium(text: 'Steps'),
                  AppText.bodyMedium(text: 'Calories'),
                  AppText.bodyMedium(text: 'Sleep'),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(7, (index) {
                    final day = DateTime.now().subtract(Duration(days: 6 - index));
                    final steps = [8000, 9200, 7500, 10500, 8800, 9500, 8432][index];
                    final maxSteps = 12000;
                    final height = (steps / maxSteps) * 120;
                    
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          width: 30,
                          height: height,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        const SizedBox(height: 8),
                        AppText.bodySmall(
                          text: _getDayName(day.weekday),
                          color: AppColors.textSecondary,
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGoalsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Goals & Achievements',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        _buildGoalCard(
          title: 'Daily Steps Goal',
          description: 'Complete 10,000 steps',
          progress: 0.84,
          reward: '🏃‍♂️ Step Master Badge',
        ),
        
        const SizedBox(height: 12),
        
        _buildGoalCard(
          title: 'Weekly Workout Goal',
          description: 'Complete 5 workouts this week',
          progress: 0.6,
          reward: '💪 Fitness Warrior Badge',
        ),
        
        const SizedBox(height: 12),
        
        _buildGoalCard(
          title: 'Monthly Consistency',
          description: 'Maintain 80% daily goal completion',
          progress: 0.92,
          reward: '🎯 Consistency Champion',
        ),
      ],
    );
  }

  Widget _buildGoalCard({
    required String title,
    required String description,
    required double progress,
    required String reward,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText.titleMedium(
                      text: title,
                      fontWeight: FontWeight.w600,
                    ),
                    const SizedBox(height: 4),
                    AppText.bodySmall(
                      text: description,
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ),
              if (progress >= 1.0)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: AppText.bodySmall(
                    text: 'Completed',
                    color: Colors.green,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: AppColors.background,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
            minHeight: 6,
          ),
          const SizedBox(height: 8),
          AppText.bodySmall(
            text: reward,
            color: AppColors.primary,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }
} 