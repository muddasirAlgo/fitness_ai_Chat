import 'package:flutter/material.dart';
import '../../components/app_text.dart';
import '../../theme/app_colors.dart';

class MindfulnessScreen extends StatefulWidget {
  const MindfulnessScreen({super.key});

  @override
  State<MindfulnessScreen> createState() => _MindfulnessScreenState();
}

class _MindfulnessScreenState extends State<MindfulnessScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Form controllers
  final TextEditingController _activityNameController = TextEditingController();
  final TextEditingController _durationController = TextEditingController();
  final TextEditingController _moodBeforeController = TextEditingController();
  final TextEditingController _moodAfterController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  
  // Mindfulness tracking
  String selectedActivityType = 'Meditation';
  String selectedDuration = '15 minutes';
  DateTime selectedDate = DateTime.now();
  List<Map<String, dynamic>> activities = [];
  
  // Mood tracking
  String selectedMoodBefore = '';
  String selectedMoodAfter = '';
  
  // Quick activities
  List<Map<String, dynamic>> quickActivities = [
    {'name': 'Breathing Exercise', 'type': 'Meditation', 'duration': '5 minutes', 'icon': '🫁'},
    {'name': 'Body Scan', 'type': 'Meditation', 'duration': '10 minutes', 'icon': '🧘'},
    {'name': 'Walking Meditation', 'type': 'Meditation', 'duration': '20 minutes', 'icon': '🚶'},
    {'name': 'Gratitude Journal', 'type': 'Journaling', 'duration': '10 minutes', 'icon': '📝'},
    {'name': 'Progressive Relaxation', 'type': 'Relaxation', 'duration': '15 minutes', 'icon': '😌'},
    {'name': 'Mindful Eating', 'type': 'Mindfulness', 'duration': '20 minutes', 'icon': '🍽️'},
  ];

  @override
  void dispose() {
    _activityNameController.dispose();
    _durationController.dispose();
    _moodBeforeController.dispose();
    _moodAfterController.dispose();
    _notesController.dispose();
    super.dispose();
  }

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
          text: 'Mindfulness & Wellness',
          color: AppColors.white,
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today, color: AppColors.white),
            onPressed: () => _selectDate(context),
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: AppColors.white),
            onSelected: (value) => _navigateToScreen(value),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: '/daily-input',
                child: Row(
                  children: [
                    Icon(Icons.dashboard, color: AppColors.primary),
                    SizedBox(width: 8),
                    Text('Daily Input'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: '/meal-tracking',
                child: Row(
                  children: [
                    Icon(Icons.restaurant, color: AppColors.primary),
                    SizedBox(width: 8),
                    Text('Meal Tracking'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: '/workout-tracking',
                child: Row(
                  children: [
                    Icon(Icons.fitness_center, color: AppColors.primary),
                    SizedBox(width: 8),
                    Text('Workout Tracking'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: '/water-sleep-tracking',
                child: Row(
                  children: [
                    Icon(Icons.water_drop, color: AppColors.primary),
                    SizedBox(width: 8),
                    Text('Water & Sleep'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: '/activity-location',
                child: Row(
                  children: [
                    Icon(Icons.location_on, color: AppColors.primary),
                    SizedBox(width: 8),
                    Text('Activity Location'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: '/body-measurements',
                child: Row(
                  children: [
                    Icon(Icons.monitor_weight, color: AppColors.primary),
                    SizedBox(width: 8),
                    Text('Body Measurements'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Date Display
            _buildDateDisplay(),
            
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
                      // Quick Activities
                      _buildQuickActivities(),
                      
                      const SizedBox(height: 24),
                      
                      // Add Custom Activity
                      _buildAddCustomActivity(),
                      
                      const SizedBox(height: 24),
                      
                      // Mood Tracking
                      _buildMoodTracking(),
                      
                      const SizedBox(height: 24),
                      
                      // Today's Activities
                      _buildTodaysActivities(),
                      
                      const SizedBox(height: 24),
                      
                      // Wellness Summary
                      _buildWellnessSummary(),
                      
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

  Widget _buildDateDisplay() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.calendar_today, color: AppColors.white, size: 20),
          const SizedBox(width: 8),
          AppText.titleLarge(
            text: '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
            color: AppColors.white,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActivities() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Quick Activities',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        // Activity Type Selector
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.primary.withOpacity(0.3)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selectedActivityType,
              icon: const Icon(Icons.arrow_drop_down, color: AppColors.white),
              dropdownColor: AppColors.cardBackground,
              style: const TextStyle(color: AppColors.white),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  setState(() {
                    selectedActivityType = newValue;
                  });
                }
              },
              items: ['Meditation', 'Journaling', 'Relaxation', 'Mindfulness', 'Yoga', 'Breathing', 'Other']
                  .map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: AppText.bodyMedium(text: value),
                );
              }).toList(),
            ),
          ),
        ),
        
        const SizedBox(height: 16),
        
        // Activity Grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.2,
          ),
          itemCount: quickActivities
              .where((activity) => activity['type'] == selectedActivityType)
              .length,
          itemBuilder: (context, index) {
            final filteredActivities = quickActivities
                .where((activity) => activity['type'] == selectedActivityType)
                .toList();
            final activity = filteredActivities[index];
            return _buildActivityCard(activity);
          },
        ),
      ],
    );
  }

  Widget _buildActivityCard(Map<String, dynamic> activity) {
    return GestureDetector(
      onTap: () => _addQuickActivity(activity),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.primary.withOpacity(0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  activity['icon'],
                  style: const TextStyle(fontSize: 24),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: AppText.titleMedium(
                    text: activity['name'],
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            AppText.bodySmall(
              text: activity['duration'],
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(
                  Icons.add_circle,
                  color: AppColors.primary,
                  size: 20,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddCustomActivity() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText.titleLarge(
              text: 'Add Custom Activity',
              fontWeight: FontWeight.w600,
            ),
            ElevatedButton.icon(
              onPressed: _showCustomActivityDialog,
              icon: const Icon(Icons.add),
              label: AppText.bodyMedium(text: 'Add Activity'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMoodTracking() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Mood Tracking',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        // Mood Before Activity
        AppText.bodyMedium(
          text: 'How are you feeling before your activity?',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildMoodButton('😢', 'Stressed', selectedMoodBefore, (mood) => setState(() => selectedMoodBefore = mood)),
            _buildMoodButton('😐', 'Neutral', selectedMoodBefore, (mood) => setState(() => selectedMoodBefore = mood)),
            _buildMoodButton('😊', 'Good', selectedMoodBefore, (mood) => setState(() => selectedMoodBefore = mood)),
            _buildMoodButton('😄', 'Great', selectedMoodBefore, (mood) => setState(() => selectedMoodBefore = mood)),
          ],
        ),
        
        const SizedBox(height: 16),
        
        // Mood After Activity
        AppText.bodyMedium(
          text: 'How are you feeling after your activity?',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildMoodButton('😢', 'Stressed', selectedMoodAfter, (mood) => setState(() => selectedMoodAfter = mood)),
            _buildMoodButton('😐', 'Neutral', selectedMoodAfter, (mood) => setState(() => selectedMoodAfter = mood)),
            _buildMoodButton('😊', 'Good', selectedMoodAfter, (mood) => setState(() => selectedMoodAfter = mood)),
            _buildMoodButton('😄', 'Great', selectedMoodAfter, (mood) => setState(() => selectedMoodAfter = mood)),
          ],
        ),
      ],
    );
  }

  Widget _buildMoodButton(String emoji, String label, String selectedMood, Function(String) onTap) {
    final isSelected = selectedMood == label;
    return GestureDetector(
      onTap: () => onTap(label),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.primary.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 4),
            AppText.bodySmall(
              text: label,
              color: isSelected ? AppColors.white : AppColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTodaysActivities() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: "Today's Activities",
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        if (activities.isEmpty)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.primary.withOpacity(0.3)),
            ),
            child: Center(
              child: AppText.bodyMedium(
                text: 'No activities added yet. Add some mindfulness activities!',
                color: AppColors.textSecondary,
              ),
            ),
          )
        else
          ...activities.map((activity) => _buildActivityItem(activity)).toList(),
      ],
    );
  }

  Widget _buildActivityItem(Map<String, dynamic> activity) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  _getActivityIcon(activity['type']),
                  color: AppColors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText.titleMedium(
                      text: activity['name'],
                      fontWeight: FontWeight.w600,
                    ),
                    AppText.bodySmall(
                      text: '${activity['duration']} • ${activity['type']}',
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => _removeActivity(activity),
                icon: const Icon(Icons.delete, color: Colors.red),
              ),
            ],
          ),
          if (activity['moodBefore'] != null || activity['moodAfter'] != null) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                if (activity['moodBefore'] != null) ...[
                  AppText.bodySmall(
                    text: 'Before: ${activity['moodBefore']}',
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: 16),
                ],
                if (activity['moodAfter'] != null)
                  AppText.bodySmall(
                    text: 'After: ${activity['moodAfter']}',
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildWellnessSummary() {
    if (activities.isEmpty) return const SizedBox.shrink();
    
    int totalActivities = activities.length;
    int totalDuration = 0;
    int moodImprovements = 0;
    
    for (var activity in activities) {
      totalDuration += _parseDuration(activity['duration']);
      if (activity['moodBefore'] != null && activity['moodAfter'] != null) {
        final beforeIndex = _getMoodIndex(activity['moodBefore']);
        final afterIndex = _getMoodIndex(activity['moodAfter']);
        if (afterIndex > beforeIndex) moodImprovements++;
      }
    }
    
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
            text: 'Daily Wellness Summary',
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildSummaryItem('Activities', '$totalActivities', 'sessions'),
              _buildSummaryItem('Duration', '${totalDuration}min', 'total'),
              _buildSummaryItem('Mood Boost', '$moodImprovements', 'improvements'),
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

  IconData _getActivityIcon(String type) {
    switch (type.toLowerCase()) {
      case 'meditation': return Icons.self_improvement;
      case 'journaling': return Icons.edit_note;
      case 'relaxation': return Icons.spa;
      case 'mindfulness': return Icons.psychology;
      case 'yoga': return Icons.accessibility_new;
      case 'breathing': return Icons.air;
      default: return Icons.self_improvement;
    }
  }

  int _parseDuration(String duration) {
    final match = RegExp(r'(\d+)').firstMatch(duration);
    return match != null ? int.parse(match.group(1)!) : 0;
  }

  int _getMoodIndex(String mood) {
    switch (mood.toLowerCase()) {
      case 'stressed': return 0;
      case 'neutral': return 1;
      case 'good': return 2;
      case 'great': return 3;
      default: return 1;
    }
  }

  void _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.dark(
              primary: AppColors.primary,
              onPrimary: AppColors.white,
              surface: AppColors.cardBackground,
              onSurface: AppColors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  void _addQuickActivity(Map<String, dynamic> activity) {
    setState(() {
      activities.add({
        'name': activity['name'],
        'type': activity['type'],
        'duration': activity['duration'],
        'moodBefore': selectedMoodBefore.isNotEmpty ? selectedMoodBefore : null,
        'moodAfter': selectedMoodAfter.isNotEmpty ? selectedMoodAfter : null,
        'time': TimeOfDay.now().format(context),
      });
    });
    
    // Reset mood selections
    setState(() {
      selectedMoodBefore = '';
      selectedMoodAfter = '';
    });
  }

  void _showCustomActivityDialog() {
    _activityNameController.clear();
    _durationController.clear();
    _notesController.clear();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardBackground,
        title: AppText.titleLarge(
          text: 'Add Custom Activity',
          fontWeight: FontWeight.w600,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _activityNameController,
              style: const TextStyle(color: AppColors.white),
              decoration: InputDecoration(
                labelText: 'Activity Name',
                labelStyle: TextStyle(color: AppColors.textSecondary),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _durationController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: AppColors.white),
              decoration: InputDecoration(
                labelText: 'Duration (minutes)',
                labelStyle: TextStyle(color: AppColors.textSecondary),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _notesController,
              maxLines: 2,
              style: const TextStyle(color: AppColors.white),
              decoration: InputDecoration(
                labelText: 'Notes (optional)',
                labelStyle: TextStyle(color: AppColors.textSecondary),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: AppText.bodyMedium(
              text: 'Cancel',
              color: AppColors.textSecondary,
            ),
          ),
          ElevatedButton(
            onPressed: () {
              if (_activityNameController.text.isNotEmpty && _durationController.text.isNotEmpty) {
                setState(() {
                  activities.add({
                    'name': _activityNameController.text,
                    'type': selectedActivityType,
                    'duration': '${_durationController.text} minutes',
                    'moodBefore': selectedMoodBefore.isNotEmpty ? selectedMoodBefore : null,
                    'moodAfter': selectedMoodAfter.isNotEmpty ? selectedMoodAfter : null,
                    'notes': _notesController.text,
                    'time': TimeOfDay.now().format(context),
                  });
                });
                Navigator.pop(context);
                
                // Reset mood selections
                setState(() {
                  selectedMoodBefore = '';
                  selectedMoodAfter = '';
                });
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
            ),
            child: AppText.bodyMedium(
              text: 'Add',
              color: AppColors.white,
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToScreen(String route) {
    Navigator.pushNamed(context, route);
  }

  void _removeActivity(Map<String, dynamic> activity) {
    setState(() {
      activities.remove(activity);
    });
  }
} 