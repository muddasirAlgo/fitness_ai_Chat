import 'package:fitness_chat_application/components/app_nav_bar.dart';
import 'package:flutter/material.dart';
import '../../components/app_text.dart';
import '../../theme/app_colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header with profile picture and notifications
            Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  // Profile Picture
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.person,
                      color: AppColors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Dashboard Title
                  Expanded(
                    child: AppText.headlineMedium(
                      text: 'Dashboard',
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Add Data Button
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, '/daily-input'),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.add,
                        color: AppColors.white,
                        size: 24,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Dashboard Content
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
                      // Today's Progress Section
                      _buildTodayProgressSection(),
                      
                      const SizedBox(height: 24),
                      
                      // Activity Heatmap Section
                      _buildActivityHeatmapSection(),
                      
                      const SizedBox(height: 24),
                      
                      // Monthly Stats Section
                      _buildMonthlyStatsSection(),
                      
                      const SizedBox(height: 24),
                      
                      // Recent Activities Section
                      _buildRecentActivitiesSection(),
                      
                      const SizedBox(height: 24),
                      
                      // Learning Sessions Section
                      _buildLearningSessionsSection(),
                      
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),

            // Bottom Navigation Bar
            const AppNavBar(currentIndex: 0),
          ],
        ),
      ),
    );
  }

  Widget _buildTodayProgressSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText.titleLarge(
              text: "Today's Progress",
              fontWeight: FontWeight.w600,
            ),
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/progress-detail'),
              child: AppText.bodyMedium(
                text: 'View Details',
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        
        // Daily Activity
        _buildProgressCard(
          title: 'Daily Activity',
          progress: 0.6,
          current: '600',
          total: '1000',
          unit: 'steps',
        ),
        
        const SizedBox(height: 12),
        
        // Water Intake
        _buildProgressCard(
          title: 'Water Intake',
          progress: 0.4,
          current: '2',
          total: '5',
          unit: 'liters',
        ),
        
        const SizedBox(height: 12),
        
        // Sleep
        _buildProgressCard(
          title: 'Sleep',
          progress: 0.8,
          current: '8',
          total: '10',
          unit: 'hours',
        ),
      ],
    );
  }

  Widget _buildProgressCard({
    required String title,
    required double progress,
    required String current,
    required String total,
    required String unit,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText.titleMedium(
            text: title,
            fontWeight: FontWeight.w500,
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: AppColors.background,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
            minHeight: 8,
          ),
          const SizedBox(height: 8),
          AppText.bodySmall(
            text: '$current/$total $unit',
            color: AppColors.textSecondary,
          ),
        ],
      ),
    );
  }

    Widget _buildActivityHeatmapSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText.titleLarge(
              text: 'Activity Heatmap',
              fontWeight: FontWeight.w600,
            ),
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/activity-heatmap'),
              child: AppText.bodyMedium(
                text: 'View Map',
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          height: 200,
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.primary.withOpacity(0.3),
            ),
          ),
          child: Stack(
            children: [
              // Map placeholder
              Container(
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Icon(
                    Icons.map,
                    size: 60,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              // Map overlay with locations
              _buildMapLocation('Golden Gate', 0.1, 0.2),
              _buildMapLocation('Fisherman\'s Wharf', 0.3, 0.4),
              _buildMapLocation('Chinatown', 0.6, 0.3),
              _buildMapLocation('Union Square', 0.8, 0.6),
              _buildMapLocation('San Francisco', 0.5, 0.8),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMapLocation(String name, double left, double top) {
    return Positioned(
      left: left * 300,
      top: top * 150,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.8),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          name,
          style: const TextStyle(
            color: AppColors.white,
            fontSize: 10,
            fontWeight: FontWeight.normal,
            fontFamily: 'sans-serif',
          ),
        ),
      ),
    );
  }

  Widget _buildMonthlyStatsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText.titleLarge(
              text: 'Monthly Stats',
              fontWeight: FontWeight.w600,
            ),
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/monthly-stats'),
              child: AppText.bodyMedium(
                text: 'View Analytics',
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        
        // Time Period Selection
        Row(
          children: [
            _buildTimePeriodButton('This Month', true),
            const SizedBox(width: 8),
            _buildTimePeriodButton('Last Month', false),
            const SizedBox(width: 8),
            _buildTimePeriodButton('All Time', false),
          ],
        ),
        
        const SizedBox(height: 16),
        
        // Stats Cards
        _buildStatCard('Protein Intake', '120g', 'This Month'),
        const SizedBox(height: 12),
        _buildStatCard('Walking', '15000 steps', 'This Month'),
        const SizedBox(height: 12),
        _buildStatCard('Gym Workouts', '5 sessions', 'This Month'),
        const SizedBox(height: 12),
        _buildStatCard('Diet', '2000 calories', 'This Month'),
      ],
    );
  }

  Widget _buildTimePeriodButton(String text, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.3),
        ),
      ),
      child: AppText.bodySmall(
        text: text,
        color: isSelected ? AppColors.white : AppColors.textSecondary,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
    );
  }

  Widget _buildStatCard(String title, String value, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.titleMedium(
                    text: title,
                    fontWeight: FontWeight.w500,
                  ),
                  const SizedBox(height: 4),
                  AppText.bodyLarge(
                    text: value,
                    fontWeight: FontWeight.w600,
                  ),
                  AppText.bodySmall(
                    text: subtitle,
                    color: AppColors.textSecondary,
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: SizedBox(
                  height: 60,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']
                        .map((day) => _buildBarChart(day))
                        .toList(),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBarChart(String day) {
    return Column(
      children: [
        Container(
          width: 8,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.6),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(height: 4),
                 Text(
           day,
           style: const TextStyle(
             color: AppColors.textSecondary,
             fontSize: 8,
             fontWeight: FontWeight.normal,
             fontFamily: 'sans-serif',
           ),
         ),
      ],
    );
  }

  Widget _buildRecentActivitiesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText.titleLarge(
              text: 'Recent Activities',
              fontWeight: FontWeight.w600,
            ),
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/activities-history'),
              child: AppText.bodyMedium(
                text: 'View History',
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        
        _buildActivityItem(
          category: 'Workout',
          activity: 'Morning Yoga',
          duration: '30 minutes',
          icon: Icons.fitness_center,
        ),
        const SizedBox(height: 12),
        _buildActivityItem(
          category: 'Diet',
          activity: 'Healthy Lunch',
          duration: '500 calories',
          icon: Icons.restaurant,
        ),
        const SizedBox(height: 12),
        _buildActivityItem(
          category: 'Mindfulness',
          activity: 'Meditation',
          duration: '15 minutes',
          icon: Icons.self_improvement,
        ),
      ],
    );
  }

  Widget _buildActivityItem({
    required String category,
    required String activity,
    required String duration,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.3),
        ),
      ),
      child: Row(
        children: [
          // Activity Icon
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: AppColors.primary,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          // Activity Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.label(
                  text: category,
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
                const SizedBox(height: 4),
                AppText.titleMedium(
                  text: activity,
                  fontWeight: FontWeight.w500,
                ),
                const SizedBox(height: 2),
                AppText.bodySmall(
                  text: duration,
                  color: AppColors.textSecondary,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLearningSessionsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText.titleLarge(
              text: 'Learning Sessions',
              fontWeight: FontWeight.w600,
            ),
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/learning-sessions'),
              child: AppText.bodyMedium(
                text: 'View All',
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        
        _buildLearningCard(
          title: 'Nutrition Basics',
          instructor: 'Dr. Sarah Johnson',
          duration: '25 min',
          progress: 0.75,
          icon: '🥗',
        ),
        
        const SizedBox(height: 12),
        
        _buildLearningCard(
          title: 'Proper Form Guide',
          instructor: 'Mike Chen',
          duration: '35 min',
          progress: 0.45,
          icon: '💪',
        ),
      ],
    );
  }

  Widget _buildLearningCard({
    required String title,
    required String instructor,
    required String duration,
    required double progress,
    required String icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.3),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                icon,
                style: const TextStyle(fontSize: 24),
              ),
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
                AppText.bodySmall(
                  text: 'by $instructor',
                  color: AppColors.textSecondary,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.access_time, color: AppColors.textSecondary, size: 16),
                    const SizedBox(width: 4),
                    AppText.bodySmall(
                      text: duration,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: 16),
                    AppText.bodySmall(
                      text: '${(progress * 100).toInt()}% completed',
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Icon(
            Icons.play_circle,
            color: AppColors.primary,
            size: 32,
          ),
        ],
      ),
    );
  }
} 