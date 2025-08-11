import 'package:flutter/material.dart';
import '../../components/app_text.dart';
import '../../theme/app_colors.dart';

class LearningSessionsScreen extends StatefulWidget {
  const LearningSessionsScreen({super.key});

  @override
  State<LearningSessionsScreen> createState() => _LearningSessionsScreenState();
}

class _LearningSessionsScreenState extends State<LearningSessionsScreen> {
  String selectedCategory = 'All Categories';
  String selectedLevel = 'All Levels';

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
          text: 'Learning Sessions',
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
                      // Learning Progress
                      _buildLearningProgress(),
                      
                      const SizedBox(height: 24),
                      
                      // Featured Courses
                      _buildFeaturedCourses(),
                      
                      const SizedBox(height: 24),
                      
                      // Course Categories
                      _buildCourseCategories(),
                      
                      const SizedBox(height: 24),
                      
                      // Recent Sessions
                      _buildRecentSessions(),
                      
                      const SizedBox(height: 24),
                      
                      // Certifications
                      _buildCertifications(),
                      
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
          // Category Filter
          Row(
            children: [
              AppText.bodyMedium(
                text: 'Category:',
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
                      value: selectedCategory,
                      icon: const Icon(Icons.arrow_drop_down, color: AppColors.white),
                      dropdownColor: AppColors.cardBackground,
                      style: const TextStyle(color: AppColors.white),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setState(() {
                            selectedCategory = newValue;
                          });
                        }
                      },
                      items: ['All Categories', 'Nutrition', 'Workout Techniques', 'Mental Health', 'Recovery', 'Advanced Training']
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
          
          // Level Filter
          Row(
            children: [
              AppText.bodyMedium(
                text: 'Level:',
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
                      value: selectedLevel,
                      icon: const Icon(Icons.arrow_drop_down, color: AppColors.white),
                      dropdownColor: AppColors.cardBackground,
                      style: const TextStyle(color: AppColors.white),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setState(() {
                            selectedLevel = newValue;
                          });
                        }
                      },
                      items: ['All Levels', 'Beginner', 'Intermediate', 'Advanced', 'Expert']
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

  Widget _buildLearningProgress() {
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
            text: 'Learning Progress',
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildProgressItem('Courses Completed', '12', 'courses'),
              _buildProgressItem('Hours Learned', '45.5', 'hours'),
              _buildProgressItem('Certificates', '8', 'earned'),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildProgressItem('Current Streak', '15', 'days'),
              _buildProgressItem('Total XP', '2,450', 'points'),
              _buildProgressItem('Level', '7', 'fitness'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressItem(String label, String value, String unit) {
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

  Widget _buildFeaturedCourses() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Featured Courses',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        _buildCourseCard(
          title: 'Complete Nutrition Guide',
          instructor: 'Dr. Sarah Johnson',
          duration: '8 hours',
          lessons: '24 lessons',
          rating: 4.8,
          students: '2,450',
          image: '🥗',
          isFeatured: true,
          progress: 0.75,
        ),
        
        const SizedBox(height: 12),
        
        _buildCourseCard(
          title: 'Advanced Workout Techniques',
          instructor: 'Mike Chen',
          duration: '12 hours',
          lessons: '36 lessons',
          rating: 4.9,
          students: '1,890',
          image: '💪',
          isFeatured: true,
          progress: 0.45,
        ),
      ],
    );
  }

  Widget _buildCourseCard({
    required String title,
    required String instructor,
    required String duration,
    required String lessons,
    required double rating,
    required String students,
    required String image,
    required bool isFeatured,
    double? progress,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isFeatured ? AppColors.primary.withOpacity(0.5) : AppColors.primary.withOpacity(0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    image,
                    style: const TextStyle(fontSize: 24),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: AppText.titleMedium(
                            text: title,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (isFeatured)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: AppText.bodySmall(
                              text: 'Featured',
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    AppText.bodySmall(
                      text: 'by $instructor',
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 16),
                        const SizedBox(width: 4),
                        AppText.bodySmall(
                          text: rating.toString(),
                          color: AppColors.white,
                        ),
                        const SizedBox(width: 8),
                        AppText.bodySmall(
                          text: '($students students)',
                          color: AppColors.textSecondary,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.access_time, color: AppColors.textSecondary, size: 16),
                  const SizedBox(width: 4),
                  AppText.bodySmall(
                    text: duration,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: 16),
                  Icon(Icons.play_circle, color: AppColors.textSecondary, size: 16),
                  const SizedBox(width: 4),
                  AppText.bodySmall(
                    text: lessons,
                    color: AppColors.textSecondary,
                  ),
                ],
              ),
              if (progress != null)
                AppText.bodySmall(
                  text: '${(progress * 100).toInt()}% completed',
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
            ],
          ),
          if (progress != null) ...[
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: AppColors.background,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
              minHeight: 4,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCourseCategories() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Course Categories',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        Row(
          children: [
            Expanded(
              child: _buildCategoryCard(
                title: 'Nutrition',
                courses: '15',
                icon: '🥗',
                color: Colors.green,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildCategoryCard(
                title: 'Workouts',
                courses: '28',
                icon: '💪',
                color: Colors.blue,
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 12),
        
        Row(
          children: [
            Expanded(
              child: _buildCategoryCard(
                title: 'Mental Health',
                courses: '12',
                icon: '🧠',
                color: Colors.purple,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildCategoryCard(
                title: 'Recovery',
                courses: '8',
                icon: '🛌',
                color: Colors.orange,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCategoryCard({
    required String title,
    required String courses,
    required String icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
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
          ),
          const SizedBox(height: 4),
          AppText.bodySmall(
            text: '$courses courses',
            color: AppColors.textSecondary,
          ),
        ],
      ),
    );
  }

  Widget _buildRecentSessions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Recent Learning Sessions',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        _buildSessionItem(
          title: 'Protein Timing for Muscle Growth',
          duration: '25 minutes',
          date: 'Today',
          time: '2:30 PM',
          category: 'Nutrition',
          icon: Icons.restaurant,
          color: Colors.green,
        ),
        
        const SizedBox(height: 12),
        
        _buildSessionItem(
          title: 'Proper Deadlift Form',
          duration: '35 minutes',
          date: 'Yesterday',
          time: '6:15 PM',
          category: 'Workout Techniques',
          icon: Icons.fitness_center,
          color: Colors.blue,
        ),
        
        const SizedBox(height: 12),
        
        _buildSessionItem(
          title: 'Mindfulness for Athletes',
          duration: '20 minutes',
          date: '2 days ago',
          time: '7:00 AM',
          category: 'Mental Health',
          icon: Icons.self_improvement,
          color: Colors.purple,
        ),
      ],
    );
  }

  Widget _buildSessionItem({
    required String title,
    required String duration,
    required String date,
    required String time,
    required String category,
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
                AppText.bodySmall(
                  text: category,
                  color: color,
                  fontWeight: FontWeight.w500,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    AppText.bodySmall(
                      text: duration,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: 16),
                    AppText.bodySmall(
                      text: '$date at $time',
                      color: AppColors.textSecondary,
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

  Widget _buildCertifications() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Certifications & Achievements',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        Row(
          children: [
            Expanded(
              child: _buildCertificationCard(
                title: 'Nutrition Expert',
                description: 'Completed advanced nutrition course',
                icon: '🥗',
                isEarned: true,
                date: 'Dec 15, 2024',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildCertificationCard(
                title: 'Fitness Trainer',
                description: 'Mastered workout techniques',
                icon: '💪',
                isEarned: true,
                date: 'Nov 28, 2024',
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 12),
        
        Row(
          children: [
            Expanded(
              child: _buildCertificationCard(
                title: 'Mental Wellness',
                description: 'Complete mindfulness course',
                icon: '🧠',
                isEarned: false,
                date: 'In Progress',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildCertificationCard(
                title: 'Recovery Specialist',
                description: 'Advanced recovery techniques',
                icon: '🛌',
                isEarned: false,
                date: 'Locked',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCertificationCard({
    required String title,
    required String description,
    required String icon,
    required bool isEarned,
    required String date,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isEarned ? AppColors.primary.withOpacity(0.3) : AppColors.textSecondary.withOpacity(0.3),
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
            color: isEarned ? AppColors.white : AppColors.textSecondary,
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
              color: isEarned ? Colors.green.withOpacity(0.2) : AppColors.textSecondary.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: AppText.bodySmall(
              text: isEarned ? 'Earned' : 'In Progress',
              color: isEarned ? Colors.green : AppColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          AppText.bodySmall(
            text: date,
            color: AppColors.textSecondary,
          ),
        ],
      ),
    );
  }
} 