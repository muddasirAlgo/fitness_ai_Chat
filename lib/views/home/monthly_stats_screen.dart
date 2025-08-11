import 'package:flutter/material.dart';
import '../../components/app_text.dart';
import '../../theme/app_colors.dart';

class MonthlyStatsScreen extends StatefulWidget {
  const MonthlyStatsScreen({super.key});

  @override
  State<MonthlyStatsScreen> createState() => _MonthlyStatsScreenState();
}

class _MonthlyStatsScreenState extends State<MonthlyStatsScreen> {
  String selectedPeriod = 'This Month';
  String selectedMetric = 'All Metrics';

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
          text: 'Monthly Statistics',
          color: AppColors.white,
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Filters
            _buildFilters(),
            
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
                      // Monthly Overview
                      _buildMonthlyOverview(),
                      
                      const SizedBox(height: 24),
                      
                      // Performance Charts
                      _buildPerformanceCharts(),
                      
                      const SizedBox(height: 24),
                      
                      // Detailed Metrics
                      _buildDetailedMetrics(),
                      
                      const SizedBox(height: 24),
                      
                      // Achievements
                      _buildAchievements(),
                      
                      const SizedBox(height: 24),
                      
                      // Trends Analysis
                      _buildTrendsAnalysis(),
                      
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

  Widget _buildFilters() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Time Period Filter
          Row(
            children: [
              AppText.bodyMedium(
                text: 'Period:',
                color: AppColors.white,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: selectedPeriod,
                      icon: const Icon(Icons.arrow_drop_down, color: AppColors.white),
                      dropdownColor: AppColors.cardBackground,
                      style: const TextStyle(color: AppColors.white),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setState(() {
                            selectedPeriod = newValue;
                          });
                        }
                      },
                      items: ['This Month', 'Last Month', 'Last 3 Months', 'All Time']
                          .map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: AppText.bodySmall(text: value),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 12),
          
          // Metric Filter
          Row(
            children: [
              AppText.bodyMedium(
                text: 'Metric:',
                color: AppColors.white,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: selectedMetric,
                      icon: const Icon(Icons.arrow_drop_down, color: AppColors.white),
                      dropdownColor: AppColors.cardBackground,
                      style: const TextStyle(color: AppColors.white),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setState(() {
                            selectedMetric = newValue;
                          });
                        }
                      },
                      items: ['All Metrics', 'Steps', 'Calories', 'Distance', 'Workouts']
                          .map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: AppText.bodySmall(text: value),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMonthlyOverview() {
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
            text: 'Monthly Overview',
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildOverviewItem('Total Steps', '245,680', '+12%'),
              _buildOverviewItem('Calories Burned', '45,230', '+8%'),
              _buildOverviewItem('Active Days', '28', '+15%'),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildOverviewItem('Distance', '156.7 km', '+18%'),
              _buildOverviewItem('Workouts', '24', '+20%'),
              _buildOverviewItem('Avg. Sleep', '7.8 hrs', '+5%'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewItem(String label, String value, String change) {
    final isPositive = change.startsWith('+');
    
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
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 2),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: isPositive ? Colors.green.withOpacity(0.2) : Colors.red.withOpacity(0.2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: AppText.bodySmall(
            text: change,
            color: isPositive ? Colors.green : Colors.red,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildPerformanceCharts() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Performance Charts',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        // Weekly Progress Chart
        Container(
          height: 200,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.primary.withOpacity(0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText.titleMedium(
                text: 'Weekly Steps Progress',
                fontWeight: FontWeight.w600,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(7, (index) {
                    final steps = [8500, 9200, 7800, 10500, 8800, 9500, 10200][index];
                    final maxSteps = 12000;
                    final height = (steps / maxSteps) * 120;
                    
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          width: 25,
                          height: height,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        const SizedBox(height: 8),
                        AppText.bodySmall(
                          text: _getDayName(index + 1),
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
        
        const SizedBox(height: 16),
        
        // Calories vs Distance Chart
        Container(
          height: 200,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.primary.withOpacity(0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText.titleMedium(
                text: 'Calories vs Distance',
                fontWeight: FontWeight.w600,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(7, (index) {
                    final calories = [1800, 2100, 1600, 2400, 1900, 2200, 2300][index];
                    final distance = [5.2, 6.8, 4.5, 8.1, 5.9, 7.2, 7.8][index];
                    
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 12,
                              height: (calories / 3000) * 80,
                              decoration: BoxDecoration(
                                color: Colors.orange,
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                            const SizedBox(width: 2),
                            Container(
                              width: 12,
                              height: (distance / 10) * 80,
                              decoration: BoxDecoration(
                                color: Colors.blue,
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        AppText.bodySmall(
                          text: _getDayName(index + 1),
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

  String _getDayName(int day) {
    switch (day) {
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

  Widget _buildDetailedMetrics() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Detailed Metrics',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        _buildMetricCard(
          title: 'Steps',
          value: '245,680',
          target: '300,000',
          progress: 0.82,
          icon: Icons.directions_walk,
          color: Colors.blue,
          trend: '+12% from last month',
        ),
        
        const SizedBox(height: 12),
        
        _buildMetricCard(
          title: 'Calories Burned',
          value: '45,230',
          target: '50,000',
          progress: 0.90,
          icon: Icons.local_fire_department,
          color: Colors.orange,
          trend: '+8% from last month',
        ),
        
        const SizedBox(height: 12),
        
        _buildMetricCard(
          title: 'Distance',
          value: '156.7 km',
          target: '200 km',
          progress: 0.78,
          icon: Icons.straighten,
          color: Colors.green,
          trend: '+18% from last month',
        ),
        
        const SizedBox(height: 12),
        
        _buildMetricCard(
          title: 'Workouts',
          value: '24',
          target: '30',
          progress: 0.80,
          icon: Icons.fitness_center,
          color: Colors.purple,
          trend: '+20% from last month',
        ),
      ],
    );
  }

  Widget _buildMetricCard({
    required String title,
    required String value,
    required String target,
    required double progress,
    required IconData icon,
    required Color color,
    required String trend,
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
                      text: trend,
                      color: Colors.green,
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  AppText.titleLarge(
                    text: value,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                  AppText.bodySmall(
                    text: 'Target: $target',
                    color: AppColors.textSecondary,
                  ),
                ],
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
          const SizedBox(height: 8),
          AppText.bodySmall(
            text: '${(progress * 100).toInt()}% of monthly goal',
            color: AppColors.textSecondary,
          ),
        ],
      ),
    );
  }

  Widget _buildAchievements() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Achievements & Badges',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        Row(
          children: [
            Expanded(
              child: _buildAchievementCard(
                title: 'Step Master',
                description: 'Complete 10,000 steps for 7 consecutive days',
                icon: '🏃‍♂️',
                isUnlocked: true,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildAchievementCard(
                title: 'Fitness Warrior',
                description: 'Complete 20 workouts this month',
                icon: '💪',
                isUnlocked: true,
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 12),
        
        Row(
          children: [
            Expanded(
              child: _buildAchievementCard(
                title: 'Consistency King',
                description: 'Maintain 80% daily goal completion',
                icon: '👑',
                isUnlocked: false,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildAchievementCard(
                title: 'Distance Champion',
                description: 'Cover 200km in a month',
                icon: '🏆',
                isUnlocked: false,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAchievementCard({
    required String title,
    required String description,
    required String icon,
    required bool isUnlocked,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isUnlocked ? AppColors.primary.withOpacity(0.3) : AppColors.textSecondary.withOpacity(0.3),
        ),
      ),
      child: Column(
        children: [
          Text(
            icon,
            style: const TextStyle(fontSize: 32),
          ),
          const SizedBox(height: 8),
          AppText.titleMedium(
            text: title,
            fontWeight: FontWeight.w600,
            color: isUnlocked ? AppColors.white : AppColors.textSecondary,
          ),
          const SizedBox(height: 4),
          AppText.bodySmall(
            text: description,
            color: AppColors.textSecondary,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: isUnlocked ? Colors.green.withOpacity(0.2) : AppColors.textSecondary.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: AppText.bodySmall(
              text: isUnlocked ? 'Unlocked' : 'Locked',
              color: isUnlocked ? Colors.green : AppColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendsAnalysis() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Trends & Insights',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        _buildTrendCard(
          title: 'Best Performance Day',
          value: 'Wednesday',
          description: 'Average 9,850 steps on Wednesdays',
          icon: Icons.trending_up,
          color: Colors.green,
        ),
        
        const SizedBox(height: 12),
        
        _buildTrendCard(
          title: 'Peak Activity Time',
          value: '6:00 PM - 8:00 PM',
          description: 'Most active during evening hours',
          icon: Icons.access_time,
          color: Colors.blue,
        ),
        
        const SizedBox(height: 12),
        
        _buildTrendCard(
          title: 'Improvement Rate',
          value: '+15%',
          description: 'Consistent improvement over last 3 months',
          icon: Icons.analytics,
          color: Colors.orange,
        ),
      ],
    );
  }

  Widget _buildTrendCard({
    required String title,
    required String value,
    required String description,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: color,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.titleMedium(
                  text: title,
                  fontWeight: FontWeight.w600,
                ),
                const SizedBox(height: 4),
                AppText.titleLarge(
                  text: value,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
                const SizedBox(height: 4),
                AppText.bodySmall(
                  text: description,
                  color: AppColors.textSecondary,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
} 