import 'package:flutter/material.dart';
import '../../components/app_text.dart';
import '../../theme/app_colors.dart';

class WorkoutTrackingScreen extends StatefulWidget {
  const WorkoutTrackingScreen({super.key});

  @override
  State<WorkoutTrackingScreen> createState() => _WorkoutTrackingScreenState();
}

class _WorkoutTrackingScreenState extends State<WorkoutTrackingScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Form controllers
  final TextEditingController _workoutNameController = TextEditingController();
  final TextEditingController _durationController = TextEditingController();
  final TextEditingController _caloriesController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  
  // Exercise tracking
  String selectedWorkoutType = 'Strength Training';
  String selectedIntensity = 'Moderate';
  DateTime selectedDate = DateTime.now();
  List<Map<String, dynamic>> workouts = [];
  
  // Exercise sets
  List<Map<String, dynamic>> exercises = [];
  
  // Quick workout templates
  List<Map<String, dynamic>> workoutTemplates = [
    {
      'name': 'Full Body Strength',
      'type': 'Strength Training',
      'duration': '60 minutes',
      'exercises': [
        {'name': 'Squats', 'sets': 3, 'reps': 12, 'weight': 0},
        {'name': 'Push-ups', 'sets': 3, 'reps': 15, 'weight': 0},
        {'name': 'Deadlifts', 'sets': 3, 'reps': 10, 'weight': 0},
        {'name': 'Pull-ups', 'sets': 3, 'reps': 8, 'weight': 0},
      ]
    },
    {
      'name': 'Cardio HIIT',
      'type': 'Cardio',
      'duration': '30 minutes',
      'exercises': [
        {'name': 'Burpees', 'sets': 5, 'reps': 10, 'weight': 0},
        {'name': 'Mountain Climbers', 'sets': 5, 'reps': 20, 'weight': 0},
        {'name': 'Jump Squats', 'sets': 5, 'reps': 15, 'weight': 0},
        {'name': 'High Knees', 'sets': 5, 'reps': 30, 'weight': 0},
      ]
    },
    {
      'name': 'Upper Body Focus',
      'type': 'Strength Training',
      'duration': '45 minutes',
      'exercises': [
        {'name': 'Bench Press', 'sets': 4, 'reps': 8, 'weight': 0},
        {'name': 'Overhead Press', 'sets': 3, 'reps': 10, 'weight': 0},
        {'name': 'Rows', 'sets': 3, 'reps': 12, 'weight': 0},
        {'name': 'Bicep Curls', 'sets': 3, 'reps': 15, 'weight': 0},
      ]
    },
  ];

  @override
  void dispose() {
    _workoutNameController.dispose();
    _durationController.dispose();
    _caloriesController.dispose();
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
          text: 'Workout Tracking',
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
                      // Quick Workout Templates
                      _buildWorkoutTemplates(),
                      
                      const SizedBox(height: 24),
                      
                      // Add Custom Workout
                      _buildAddCustomWorkout(),
                      
                      const SizedBox(height: 24),
                      
                      // Today's Workouts
                      _buildTodaysWorkouts(),
                      
                      const SizedBox(height: 24),
                      
                      // Workout Summary
                      _buildWorkoutSummary(),
                      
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

  Widget _buildWorkoutTemplates() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Quick Workout Templates',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        // Workout Type Selector
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.primary.withOpacity(0.3)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selectedWorkoutType,
              icon: const Icon(Icons.arrow_drop_down, color: AppColors.white),
              dropdownColor: AppColors.cardBackground,
              style: const TextStyle(color: AppColors.white),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  setState(() {
                    selectedWorkoutType = newValue;
                  });
                }
              },
              items: ['Strength Training', 'Cardio', 'Flexibility', 'HIIT', 'Yoga', 'Pilates']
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
        
        // Template Cards
        ...workoutTemplates
            .where((template) => template['type'] == selectedWorkoutType)
            .map((template) => _buildWorkoutTemplateCard(template))
            .toList(),
      ],
    );
  }

  Widget _buildWorkoutTemplateCard(Map<String, dynamic> template) {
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
              Icon(
                _getWorkoutIcon(template['type']),
                color: AppColors.primary,
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText.titleMedium(
                      text: template['name'],
                      fontWeight: FontWeight.w600,
                    ),
                    AppText.bodySmall(
                      text: '${template['duration']} • ${template['exercises'].length} exercises',
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () => _addWorkoutTemplate(template),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: AppText.bodySmall(
                  text: 'Use Template',
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: template['exercises']
                .take(3)
                .map<Widget>((exercise) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: AppText.bodySmall(
                        text: exercise['name'],
                        color: AppColors.primary,
                      ),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildAddCustomWorkout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText.titleLarge(
              text: 'Add Custom Workout',
              fontWeight: FontWeight.w600,
            ),
            ElevatedButton.icon(
              onPressed: _showCustomWorkoutDialog,
              icon: const Icon(Icons.add),
              label: AppText.bodyMedium(text: 'Add Workout'),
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

  Widget _buildTodaysWorkouts() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: "Today's Workouts",
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        if (workouts.isEmpty)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.primary.withOpacity(0.3)),
            ),
            child: Center(
              child: AppText.bodyMedium(
                text: 'No workouts added yet. Add a workout to get started!',
                color: AppColors.textSecondary,
              ),
            ),
          )
        else
          ...workouts.map((workout) => _buildWorkoutCard(workout)).toList(),
      ],
    );
  }

  Widget _buildWorkoutCard(Map<String, dynamic> workout) {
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
                  _getWorkoutIcon(workout['type']),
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
                      text: workout['name'],
                      fontWeight: FontWeight.w600,
                    ),
                    AppText.bodySmall(
                      text: '${workout['duration']} • ${workout['intensity']} intensity',
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => _removeWorkout(workout),
                icon: const Icon(Icons.delete, color: Colors.red),
              ),
            ],
          ),
          if (workout['exercises'] != null && workout['exercises'].isNotEmpty) ...[
            const SizedBox(height: 12),
            ...workout['exercises'].map<Widget>((exercise) => _buildExerciseItem(exercise)).toList(),
          ],
        ],
      ),
    );
  }

  Widget _buildExerciseItem(Map<String, dynamic> exercise) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const SizedBox(width: 40),
          Expanded(
            child: AppText.bodyMedium(
              text: exercise['name'],
            ),
          ),
          AppText.bodySmall(
            text: '${exercise['sets']} sets × ${exercise['reps']} reps',
            color: AppColors.textSecondary,
          ),
          if (exercise['weight'] > 0) ...[
            const SizedBox(width: 8),
            AppText.bodySmall(
              text: '${exercise['weight']} kg',
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildWorkoutSummary() {
    if (workouts.isEmpty) return const SizedBox.shrink();
    
    int totalWorkouts = workouts.length;
    int totalDuration = 0;
    int totalCalories = 0;
    
    for (var workout in workouts) {
      totalDuration += _parseDuration(workout['duration']);
      totalCalories += (workout['calories'] as int?) ?? 0;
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
            text: 'Daily Workout Summary',
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildSummaryItem('Workouts', '$totalWorkouts', 'sessions'),
              _buildSummaryItem('Duration', '${totalDuration}min', 'total'),
              _buildSummaryItem('Calories', '$totalCalories', 'burned'),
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

  IconData _getWorkoutIcon(String type) {
    switch (type.toLowerCase()) {
      case 'strength training': return Icons.fitness_center;
      case 'cardio': return Icons.directions_run;
      case 'flexibility': return Icons.self_improvement;
      case 'hiit': return Icons.speed;
      case 'yoga': return Icons.self_improvement;
      case 'pilates': return Icons.accessibility_new;
      default: return Icons.fitness_center;
    }
  }

  int _parseDuration(String duration) {
    // Parse "60 minutes" to 60
    final match = RegExp(r'(\d+)').firstMatch(duration);
    return match != null ? int.parse(match.group(1)!) : 0;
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

  void _addWorkoutTemplate(Map<String, dynamic> template) {
    setState(() {
      workouts.add({
        'name': template['name'],
        'type': template['type'],
        'duration': template['duration'],
        'intensity': 'Moderate',
        'calories': _estimateCalories(template['duration'], 'Moderate'),
        'exercises': List.from(template['exercises']),
      });
    });
  }

  void _showCustomWorkoutDialog() {
    _workoutNameController.clear();
    _durationController.clear();
    _caloriesController.clear();
    _notesController.clear();
    exercises.clear();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardBackground,
        title: AppText.titleLarge(
          text: 'Add Custom Workout',
          fontWeight: FontWeight.w600,
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _workoutNameController,
                style: const TextStyle(color: AppColors.white),
                decoration: InputDecoration(
                  labelText: 'Workout Name',
                  labelStyle: TextStyle(color: AppColors.textSecondary),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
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
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _caloriesController,
                      keyboardType: TextInputType.number,
                      style: const TextStyle(color: AppColors.white),
                      decoration: InputDecoration(
                        labelText: 'Calories Burned',
                        labelStyle: TextStyle(color: AppColors.textSecondary),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.primary.withOpacity(0.3)),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedIntensity,
                    icon: const Icon(Icons.arrow_drop_down, color: AppColors.white),
                    dropdownColor: AppColors.cardBackground,
                    style: const TextStyle(color: AppColors.white),
                    onChanged: (String? newValue) {
                      if (newValue != null) {
                        setState(() {
                          selectedIntensity = newValue;
                        });
                      }
                    },
                    items: ['Low', 'Moderate', 'High', 'Very High']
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText.bodyMedium(
                    text: 'Exercises',
                    fontWeight: FontWeight.w600,
                  ),
                  ElevatedButton.icon(
                    onPressed: _showAddExerciseDialog,
                    icon: const Icon(Icons.add, size: 16),
                    label: AppText.bodySmall(text: 'Add Exercise'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ],
              ),
              if (exercises.isNotEmpty) ...[
                const SizedBox(height: 12),
                ...exercises.map((exercise) => _buildExerciseItemInDialog(exercise)).toList(),
              ],
            ],
          ),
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
              if (_workoutNameController.text.isNotEmpty && _durationController.text.isNotEmpty) {
                setState(() {
                  workouts.add({
                    'name': _workoutNameController.text,
                    'type': selectedWorkoutType,
                    'duration': '${_durationController.text} minutes',
                    'intensity': selectedIntensity,
                    'calories': int.tryParse(_caloriesController.text) ?? 
                        _estimateCalories('${_durationController.text} minutes', selectedIntensity),
                    'exercises': List.from(exercises),
                    'notes': _notesController.text,
                  });
                });
                Navigator.pop(context);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
            ),
            child: AppText.bodyMedium(
              text: 'Add Workout',
              color: AppColors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExerciseItemInDialog(Map<String, dynamic> exercise) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: AppText.bodyMedium(
              text: '${exercise['name']} - ${exercise['sets']}×${exercise['reps']}',
            ),
          ),
          IconButton(
            onPressed: () => setState(() => exercises.remove(exercise)),
            icon: const Icon(Icons.delete, color: Colors.red, size: 16),
          ),
        ],
      ),
    );
  }

  void _showAddExerciseDialog() {
    final nameController = TextEditingController();
    final setsController = TextEditingController(text: '3');
    final repsController = TextEditingController(text: '10');
    final weightController = TextEditingController(text: '0');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardBackground,
        title: AppText.titleMedium(
          text: 'Add Exercise',
          fontWeight: FontWeight.w600,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: nameController,
              style: const TextStyle(color: AppColors.white),
              decoration: InputDecoration(
                labelText: 'Exercise Name',
                labelStyle: TextStyle(color: AppColors.textSecondary),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: setsController,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(color: AppColors.white),
                    decoration: InputDecoration(
                      labelText: 'Sets',
                      labelStyle: TextStyle(color: AppColors.textSecondary),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: repsController,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(color: AppColors.white),
                    decoration: InputDecoration(
                      labelText: 'Reps',
                      labelStyle: TextStyle(color: AppColors.textSecondary),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: weightController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: AppColors.white),
              decoration: InputDecoration(
                labelText: 'Weight (kg)',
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
              if (nameController.text.isNotEmpty) {
                setState(() {
                  exercises.add({
                    'name': nameController.text,
                    'sets': int.tryParse(setsController.text) ?? 3,
                    'reps': int.tryParse(repsController.text) ?? 10,
                    'weight': double.tryParse(weightController.text) ?? 0,
                  });
                });
                Navigator.pop(context);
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

  int _estimateCalories(String duration, String intensity) {
    final minutes = _parseDuration(duration);
    final intensityMultiplier = {
      'Low': 3,
      'Moderate': 5,
      'High': 7,
      'Very High': 10,
    }[intensity] ?? 5;
    
    return minutes * intensityMultiplier;
  }

  void _navigateToScreen(String route) {
    Navigator.pushNamed(context, route);
  }

  void _removeWorkout(Map<String, dynamic> workout) {
    setState(() {
      workouts.remove(workout);
    });
  }
} 