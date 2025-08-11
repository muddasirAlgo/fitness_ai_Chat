import 'package:flutter/material.dart';
import '../../components/app_text.dart';
import '../../theme/app_colors.dart';

class ActivityHeatmapScreen extends StatefulWidget {
  const ActivityHeatmapScreen({super.key});

  @override
  State<ActivityHeatmapScreen> createState() => _ActivityHeatmapScreenState();
}

class _ActivityHeatmapScreenState extends State<ActivityHeatmapScreen> {
  String selectedTimeFrame = 'This Week';
  String selectedActivity = 'All Activities';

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
          text: 'Activity Heatmap',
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
                      // Map Section
                      _buildMapSection(),
                      
                      const SizedBox(height: 24),
                      
                      // Activity Summary
                      _buildActivitySummary(),
                      
                      const SizedBox(height: 24),
                      
                      // Location Details
                      _buildLocationDetails(),
                      
                      const SizedBox(height: 24),
                      
                      // Activity Timeline
                      _buildActivityTimeline(),
                      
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
          // Time Frame Filter
          Row(
            children: [
              AppText.bodyMedium(
                text: 'Time Frame:',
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
                      value: selectedTimeFrame,
                      icon: const Icon(Icons.arrow_drop_down, color: AppColors.white),
                      dropdownColor: AppColors.cardBackground,
                      style: const TextStyle(color: AppColors.white),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setState(() {
                            selectedTimeFrame = newValue;
                          });
                        }
                      },
                      items: ['This Week', 'This Month', 'Last Month', 'All Time']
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
                      value: selectedActivity,
                      icon: const Icon(Icons.arrow_drop_down, color: AppColors.white),
                      dropdownColor: AppColors.cardBackground,
                      style: const TextStyle(color: AppColors.white),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setState(() {
                            selectedActivity = newValue;
                          });
                        }
                      },
                      items: ['All Activities', 'Walking', 'Running', 'Cycling', 'Gym Workouts']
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

  Widget _buildMapSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Activity Map',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        Container(
          height: 300,
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.primary.withOpacity(0.3)),
          ),
          child: Stack(
            children: [
              // Map background with grid
              Container(
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: CustomPaint(
                  painter: MapGridPainter(),
                  size: const Size(double.infinity, double.infinity),
                ),
              ),
              
              // Activity locations
              _buildActivityLocation('Golden Gate Park', 0.2, 0.3, 85, Colors.blue),
              _buildActivityLocation('Fisherman\'s Wharf', 0.4, 0.5, 120, Colors.green),
              _buildActivityLocation('Chinatown', 0.6, 0.4, 95, Colors.orange),
              _buildActivityLocation('Union Square', 0.7, 0.6, 150, Colors.red),
              _buildActivityLocation('Mission District', 0.5, 0.8, 75, Colors.purple),
              _buildActivityLocation('Alcatraz Island', 0.1, 0.7, 60, Colors.teal),
              
              // Legend
              Positioned(
                top: 16,
                right: 16,
                child: _buildLegend(),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActivityLocation(String name, double left, double top, int intensity, Color color) {
    final size = (intensity / 150) * 40 + 20; // Size based on intensity
    
    return Positioned(
      left: left * 300,
      top: top * 250,
      child: GestureDetector(
        onTap: () => _showLocationDetails(name, intensity),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: color.withOpacity(0.8),
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.white, width: 2),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.4),
                blurRadius: 8,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Center(
            child: AppText.bodySmall(
              text: intensity.toString(),
              color: AppColors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLegend() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.cardBackground.withOpacity(0.9),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText.bodySmall(
            text: 'Activity Intensity',
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 8),
          _buildLegendItem('Low', Colors.blue, '0-50'),
          _buildLegendItem('Medium', Colors.orange, '51-100'),
          _buildLegendItem('High', Colors.red, '101-150'),
        ],
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color, String range) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          AppText.bodySmall(
            text: '$label ($range)',
          ),
        ],
      ),
    );
  }

  Widget _buildActivitySummary() {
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
              _buildSummaryItem('Total Activities', '24', 'sessions'),
              _buildSummaryItem('Distance', '45.2', 'km'),
              _buildSummaryItem('Duration', '12.5', 'hours'),
              _buildSummaryItem('Calories', '2,450', 'kcal'),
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

  Widget _buildLocationDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Popular Locations',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        _buildLocationCard(
          name: 'Golden Gate Park',
          activities: 8,
          totalTime: '4.5 hours',
          distance: '12.3 km',
          icon: Icons.park,
        ),
        
        const SizedBox(height: 12),
        
        _buildLocationCard(
          name: 'Fisherman\'s Wharf',
          activities: 6,
          totalTime: '3.2 hours',
          distance: '8.7 km',
          icon: Icons.water,
        ),
        
        const SizedBox(height: 12),
        
        _buildLocationCard(
          name: 'Union Square',
          activities: 5,
          totalTime: '2.8 hours',
          distance: '6.1 km',
          icon: Icons.location_city,
        ),
      ],
    );
  }

  Widget _buildLocationCard({
    required String name,
    required int activities,
    required String totalTime,
    required String distance,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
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
            child: Icon(
              icon,
              color: AppColors.primary,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.titleMedium(
                  text: name,
                  fontWeight: FontWeight.w600,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    _buildLocationStat('$activities activities'),
                    const SizedBox(width: 16),
                    _buildLocationStat(totalTime),
                    const SizedBox(width: 16),
                    _buildLocationStat(distance),
                  ],
                ),
              ],
            ),
          ),
          Icon(
            Icons.arrow_forward_ios,
            color: AppColors.textSecondary,
            size: 16,
          ),
        ],
      ),
    );
  }

  Widget _buildLocationStat(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: AppText.bodySmall(
        text: text,
        color: AppColors.primary,
        fontWeight: FontWeight.w500,
      ),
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
          time: 'Today, 2:30 PM',
          activity: 'Evening Walk',
          location: 'Golden Gate Park',
          duration: '45 minutes',
          distance: '3.2 km',
        ),
        
        const SizedBox(height: 12),
        
        _buildTimelineItem(
          time: 'Today, 8:00 AM',
          activity: 'Morning Run',
          location: 'Fisherman\'s Wharf',
          duration: '30 minutes',
          distance: '5.1 km',
        ),
        
        const SizedBox(height: 12),
        
        _buildTimelineItem(
          time: 'Yesterday, 6:15 PM',
          activity: 'Cycling',
          location: 'Mission District',
          duration: '1 hour',
          distance: '12.8 km',
        ),
      ],
    );
  }

  Widget _buildTimelineItem({
    required String time,
    required String activity,
    required String location,
    required String duration,
    required String distance,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.fitness_center,
              color: AppColors.primary,
              size: 20,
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
                    AppText.bodySmall(
                      text: time,
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                AppText.bodySmall(
                  text: location,
                  color: AppColors.primary,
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
                      text: distance,
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showLocationDetails(String location, int intensity) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardBackground,
        title: AppText.titleLarge(
          text: location,
          fontWeight: FontWeight.w600,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText.bodyMedium(text: 'Activity Intensity: $intensity'),
            const SizedBox(height: 8),
            AppText.bodyMedium(text: 'Total Visits: 12'),
            const SizedBox(height: 8),
            AppText.bodyMedium(text: 'Average Duration: 45 min'),
            const SizedBox(height: 8),
            AppText.bodyMedium(text: 'Favorite Time: Evening'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: AppText.bodyMedium(
              text: 'Close',
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primary.withOpacity(0.1)
      ..strokeWidth = 1;

    // Draw vertical lines
    for (int i = 0; i <= 10; i++) {
      final x = (size.width / 10) * i;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }

    // Draw horizontal lines
    for (int i = 0; i <= 10; i++) {
      final y = (size.height / 10) * i;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
} 