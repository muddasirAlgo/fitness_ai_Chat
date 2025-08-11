import 'package:flutter/material.dart';
import '../../components/app_text.dart';
import '../../theme/app_colors.dart';

class ActivitiesHistoryScreen extends StatefulWidget {
  const ActivitiesHistoryScreen({super.key});

  @override
  State<ActivitiesHistoryScreen> createState() => _ActivitiesHistoryScreenState();
}

class _ActivitiesHistoryScreenState extends State<ActivitiesHistoryScreen> {
  String selectedFilter = 'All Activities';
  String selectedTimeRange = 'This Week';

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
          text: 'Activities History',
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
                      // Summary Stats
                      _buildSummaryStats(),
                      
                      const SizedBox(height: 24),
                      
                      // Activity Timeline
                      _buildActivityTimeline(),
                      
                      const SizedBox(height: 24),
                      
                      // Activity Categories
                      _buildActivityCategories(),
                      
                      const SizedBox(height: 24),
                      
                      // Performance Insights
                      _buildPerformanceInsights(),
                      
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
          // Activity Type Filter
          Row(
            children: [
              AppText.bodyMedium(
                text: 'Activity:',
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
                      value: selectedFilter,
                      icon: const Icon(Icons.arrow_drop_down, color: AppColors.white),
                      dropdownColor: AppColors.cardBackground,
                      style: const TextStyle(color: AppColors.white),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setState(() {
                            selectedFilter = newValue;
                          });
                        }
                      },
                      items: ['All Activities', 'Walking', 'Running', 'Cycling', 'Gym Workouts', 'Yoga', 'Swimming']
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
          
          // Time Range Filter
          Row(
            children: [
              AppText.bodyMedium(
                text: 'Time:',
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
                      value: selectedTimeRange,
                      icon: const Icon(Icons.arrow_drop_down, color: AppColors.white),
                      dropdownColor: AppColors.cardBackground,
                      style: const TextStyle(color: AppColors.white),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setState(() {
                            selectedTimeRange = newValue;
                          });
                        }
                      },
                      items: ['This Week', 'This Month', 'Last Month', 'Last 3 Months', 'All Time']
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

  Widget _buildSummaryStats() {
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
            text: 'Activity Summary',
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildSummaryItem('Total Activities', '156', 'sessions'),
              _buildSummaryItem('Total Time', '89.5', 'hours'),
              _buildSummaryItem('Total Distance', '342.8', 'km'),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildSummaryItem('Calories Burned', '18,450', 'kcal'),
              _buildSummaryItem('Avg. Duration', '34.5', 'min'),
              _buildSummaryItem('Consistency', '85%', 'rate'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String label, String value, String unit) {
    return Column(
      children: [
        AppText.titleLarge(
          text: value,
          fontWeight: FontWeight.w700,
          color: AppColors.primary,
        ),
        const SizedBox(height: 4),
        AppText.bodySmall(
          text: unit,
          color: AppColors.textSecondary,
        ),
        const SizedBox(height: 2),
        AppText.bodySmall(
          text: label,
          color: AppColors.textSecondary,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildActivityTimeline() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Recent Activities',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        _buildTimelineItem(
          date: 'Today',
          time: '2:30 PM',
          activity: 'Evening Walk',
          duration: '45 minutes',
          distance: '3.2 km',
          calories: '180 kcal',
          icon: Icons.directions_walk,
          color: Colors.blue,
        ),
        
        const SizedBox(height: 12),
        
        _buildTimelineItem(
          date: 'Today',
          time: '8:00 AM',
          activity: 'Morning Run',
          duration: '30 minutes',
          distance: '5.1 km',
          calories: '320 kcal',
          icon: Icons.directions_run,
          color: Colors.green,
        ),
        
        const SizedBox(height: 12),
        
        _buildTimelineItem(
          date: 'Yesterday',
          time: '6:15 PM',
          activity: 'Gym Workout',
          duration: '1 hour',
          distance: 'N/A',
          calories: '450 kcal',
          icon: Icons.fitness_center,
          color: Colors.orange,
        ),
        
        const SizedBox(height: 12),
        
        _buildTimelineItem(
          date: 'Yesterday',
          time: '7:00 AM',
          activity: 'Yoga Session',
          duration: '45 minutes',
          distance: 'N/A',
          calories: '120 kcal',
          icon: Icons.self_improvement,
          color: Colors.purple,
        ),
        
        const SizedBox(height: 12),
        
        _buildTimelineItem(
          date: '2 days ago',
          time: '5:30 PM',
          activity: 'Cycling',
          duration: '1.5 hours',
          distance: '25.3 km',
          calories: '680 kcal',
          icon: Icons.directions_bike,
          color: Colors.teal,
        ),
      ],
    );
  }

  Widget _buildTimelineItem({
    required String date,
    required String time,
    required String activity,
    required String duration,
    required String distance,
    required String calories,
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText.titleMedium(
                      text: activity,
                      fontWeight: FontWeight.w600,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        AppText.bodySmall(
                          text: date,
                          color: AppColors.textSecondary,
                        ),
                        AppText.bodySmall(
                          text: time,
                          color: AppColors.textSecondary,
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _buildActivityStat(duration, Icons.access_time),
                    const SizedBox(width: 16),
                    if (distance != 'N/A') ...[
                      _buildActivityStat(distance, Icons.straighten),
                      const SizedBox(width: 16),
                    ],
                    _buildActivityStat(calories, Icons.local_fire_department),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityStat(String value, IconData icon) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 16,
          color: AppColors.textSecondary,
        ),
        const SizedBox(width: 4),
        AppText.bodySmall(
          text: value,
          color: AppColors.textSecondary,
        ),
      ],
    );
  }

  Widget _buildActivityCategories() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Activity Categories',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        Row(
          children: [
            Expanded(
              child: _buildCategoryCard(
                title: 'Cardio',
                count: '45',
                totalTime: '22.5 hours',
                icon: Icons.favorite,
                color: Colors.red,
                progress: 0.75,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildCategoryCard(
                title: 'Strength',
                count: '32',
                totalTime: '18.2 hours',
                icon: Icons.fitness_center,
                color: Colors.orange,
                progress: 0.60,
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 12),
        
        Row(
          children: [
            Expanded(
              child: _buildCategoryCard(
                title: 'Flexibility',
                count: '28',
                totalTime: '14.8 hours',
                icon: Icons.self_improvement,
                color: Colors.purple,
                progress: 0.45,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildCategoryCard(
                title: 'Outdoor',
                count: '51',
                totalTime: '33.8 hours',
                icon: Icons.park,
                color: Colors.green,
                progress: 0.90,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCategoryCard({
    required String title,
    required String count,
    required String totalTime,
    required IconData icon,
    required Color color,
    required double progress,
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
                      text: '$count activities',
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          AppText.bodyMedium(
            text: totalTime,
            fontWeight: FontWeight.w600,
            color: color,
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: AppColors.background,
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 6,
          ),
        ],
      ),
    );
  }

  Widget _buildPerformanceInsights() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Performance Insights',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        _buildInsightCard(
          title: 'Most Productive Time',
          value: '6:00 PM - 8:00 PM',
          description: 'You complete 40% of your activities during this time',
          icon: Icons.access_time,
          color: Colors.blue,
        ),
        
        const SizedBox(height: 12),
        
        _buildInsightCard(
          title: 'Favorite Activity',
          value: 'Walking',
          description: 'You\'ve completed 45 walking sessions this month',
          icon: Icons.directions_walk,
          color: Colors.green,
        ),
        
        const SizedBox(height: 12),
        
        _buildInsightCard(
          title: 'Best Performance',
          value: 'Wednesday',
          description: 'Average 9,850 steps and 45 minutes of activity',
          icon: Icons.trending_up,
          color: Colors.orange,
        ),
        
        const SizedBox(height: 12),
        
        _buildInsightCard(
          title: 'Consistency Streak',
          value: '12 days',
          description: 'You\'ve maintained daily activity for 12 consecutive days',
          icon: Icons.local_fire_department,
          color: Colors.red,
        ),
      ],
    );
  }

  Widget _buildInsightCard({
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