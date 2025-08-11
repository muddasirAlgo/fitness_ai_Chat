import 'package:flutter/material.dart';
import '../../components/app_text.dart';
import '../../theme/app_colors.dart';

class DailyInputScreen extends StatefulWidget {
  const DailyInputScreen({super.key});

  @override
  State<DailyInputScreen> createState() => _DailyInputScreenState();
}

class _DailyInputScreenState extends State<DailyInputScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Form controllers
  final TextEditingController _stepsController = TextEditingController();
  final TextEditingController _caloriesController = TextEditingController();
  final TextEditingController _waterController = TextEditingController();
  final TextEditingController _sleepController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _moodController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  
  // Activity tracking
  String selectedActivity = '';
  String selectedDuration = '';
  String selectedIntensity = '';
  
  // Meal tracking
  List<Map<String, dynamic>> meals = [];
  
  // Workout tracking
  List<Map<String, dynamic>> workouts = [];
  
  // Date selection
  DateTime selectedDate = DateTime.now();

  @override
  void dispose() {
    _stepsController.dispose();
    _caloriesController.dispose();
    _waterController.dispose();
    _sleepController.dispose();
    _weightController.dispose();
    _moodController.dispose();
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
          text: 'Daily Input',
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
              const PopupMenuItem(
                value: '/mindfulness',
                child: Row(
                  children: [
                    Icon(Icons.self_improvement, color: AppColors.primary),
                    SizedBox(width: 8),
                    Text('Mindfulness'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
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
                        // Basic Metrics
                        _buildBasicMetrics(),
                        
                        const SizedBox(height: 24),
                        
                        // Activity Input
                        _buildActivityInput(),
                        
                        const SizedBox(height: 24),
                        
                        // Meal Tracking
                        _buildMealTracking(),
                        
                        const SizedBox(height: 24),
                        
                        // Workout Tracking
                        _buildWorkoutTracking(),
                        
                        const SizedBox(height: 24),
                        
                        // Mood & Notes
                        _buildMoodAndNotes(),
                        
                        const SizedBox(height: 24),
                        
                        // Quick Navigation
                        // _buildQuickNavigation(),
                        
                        const SizedBox(height: 24),
                        
                        // Submit Button
                        _buildSubmitButton(),
                        
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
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

  Widget _buildBasicMetrics() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Basic Metrics',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        // Steps Input
        _buildInputField(
          controller: _stepsController,
          label: 'Steps',
          hint: 'Enter your daily steps',
          icon: Icons.directions_walk,
          keyboardType: TextInputType.number,
          suffix: 'steps',
        ),
        
        const SizedBox(height: 16),
        
        // Calories Input
        _buildInputField(
          controller: _caloriesController,
          label: 'Calories Burned',
          hint: 'Enter calories burned',
          icon: Icons.local_fire_department,
          keyboardType: TextInputType.number,
          suffix: 'kcal',
        ),
        
        const SizedBox(height: 16),
        
        // Water Intake
        _buildInputField(
          controller: _waterController,
          label: 'Water Intake',
          hint: 'Enter water consumption',
          icon: Icons.water_drop,
          keyboardType: TextInputType.number,
          suffix: 'liters',
        ),
        
        const SizedBox(height: 16),
        
        // Sleep Hours
        _buildInputField(
          controller: _sleepController,
          label: 'Sleep Hours',
          hint: 'Enter sleep duration',
          icon: Icons.bedtime,
          keyboardType: TextInputType.number,
          suffix: 'hours',
        ),
        
        const SizedBox(height: 16),
        
        // Weight
        _buildInputField(
          controller: _weightController,
          label: 'Weight',
          hint: 'Enter your weight',
          icon: Icons.monitor_weight,
          keyboardType: TextInputType.number,
          suffix: 'kg',
        ),
      ],
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    required TextInputType keyboardType,
    required String suffix,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.bodyMedium(
          text: label,
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          style: const TextStyle(color: AppColors.white),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: AppColors.textSecondary),
            prefixIcon: Icon(icon, color: AppColors.primary),
            suffixText: suffix,
            suffixStyle: TextStyle(color: AppColors.textSecondary),
            filled: true,
            fillColor: AppColors.background,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColors.primary.withOpacity(0.3)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColors.primary.withOpacity(0.3)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColors.primary),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActivityInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Activity Input',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        // Activity Type
        _buildDropdownField(
          label: 'Activity Type',
          value: selectedActivity,
          items: ['Walking', 'Running', 'Cycling', 'Swimming', 'Gym Workout', 'Yoga', 'Pilates', 'Dancing', 'Hiking', 'Other'],
          onChanged: (value) => setState(() => selectedActivity = value ?? ''),
          icon: Icons.fitness_center,
        ),
        
        const SizedBox(height: 16),
        
        // Duration
        _buildDropdownField(
          label: 'Duration',
          value: selectedDuration,
          items: ['15 minutes', '30 minutes', '45 minutes', '1 hour', '1.5 hours', '2 hours', '2.5 hours', '3+ hours'],
          onChanged: (value) => setState(() => selectedDuration = value ?? ''),
          icon: Icons.access_time,
        ),
        
        const SizedBox(height: 16),
        
        // Intensity
        _buildDropdownField(
          label: 'Intensity Level',
          value: selectedIntensity,
          items: ['Low', 'Moderate', 'High', 'Very High'],
          onChanged: (value) => setState(() => selectedIntensity = value ?? ''),
          icon: Icons.speed,
        ),
        
        const SizedBox(height: 16),
        
        // Add Activity Button
        if (selectedActivity.isNotEmpty && selectedDuration.isNotEmpty && selectedIntensity.isNotEmpty)
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _addActivity,
              icon: const Icon(Icons.add),
              label: AppText.bodyMedium(text: 'Add Activity'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.bodyMedium(
          text: label,
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.primary.withOpacity(0.3)),
          ),
          child: DropdownButtonFormField<String>(
            value: value.isEmpty ? null : value,
            decoration: InputDecoration(
              prefixIcon: Icon(icon, color: AppColors.primary),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            dropdownColor: AppColors.cardBackground,
            style: const TextStyle(color: AppColors.white),
            hint: AppText.bodySmall(
              text: 'Select $label',
              color: AppColors.textSecondary,
            ),
            items: items.map((String item) {
              return DropdownMenuItem<String>(
                value: item,
                child: AppText.bodyMedium(text: item),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildMealTracking() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText.titleLarge(
              text: 'Meal Tracking',
              fontWeight: FontWeight.w600,
            ),
            IconButton(
              onPressed: _addMeal,
              icon: const Icon(Icons.add_circle, color: AppColors.primary),
            ),
          ],
        ),
        const SizedBox(height: 16),
        
        if (meals.isEmpty)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.primary.withOpacity(0.3)),
            ),
            child: Center(
              child: AppText.bodyMedium(
                text: 'No meals added yet. Tap + to add a meal.',
                color: AppColors.textSecondary,
              ),
            ),
          )
        else
          ...meals.map((meal) => _buildMealCard(meal)).toList(),
      ],
    );
  }

  Widget _buildMealCard(Map<String, dynamic> meal) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(
            _getMealIcon(meal['type']),
            color: AppColors.primary,
            size: 24,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.titleMedium(
                  text: meal['name'],
                  fontWeight: FontWeight.w600,
                ),
                AppText.bodySmall(
                  text: '${meal['calories']} kcal • ${meal['type']}',
                  color: AppColors.textSecondary,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => _removeMeal(meal),
            icon: const Icon(Icons.delete, color: Colors.red),
          ),
        ],
      ),
    );
  }

  IconData _getMealIcon(String type) {
    switch (type.toLowerCase()) {
      case 'breakfast': return Icons.wb_sunny;
      case 'lunch': return Icons.restaurant;
      case 'dinner': return Icons.dinner_dining;
      case 'snack': return Icons.cake;
      default: return Icons.fastfood;
    }
  }

  Widget _buildWorkoutTracking() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText.titleLarge(
              text: 'Workout Tracking',
              fontWeight: FontWeight.w600,
            ),
            IconButton(
              onPressed: _addWorkout,
              icon: const Icon(Icons.add_circle, color: AppColors.primary),
            ),
          ],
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
                text: 'No workouts added yet. Tap + to add a workout.',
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
      child: Row(
        children: [
          Icon(
            Icons.fitness_center,
            color: AppColors.primary,
            size: 24,
          ),
          const SizedBox(width: 16),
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
    );
  }

  Widget _buildMoodAndNotes() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Mood & Notes',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        // Mood Selection
        AppText.bodyMedium(
          text: 'How are you feeling today?',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildMoodButton('😊', 'Great'),
            _buildMoodButton('😐', 'Good'),
            _buildMoodButton('😔', 'Okay'),
            _buildMoodButton('😢', 'Bad'),
            _buildMoodButton('😡', 'Terrible'),
          ],
        ),
        
        const SizedBox(height: 16),
        
        // Notes
        AppText.bodyMedium(
          text: 'Notes',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: _notesController,
          maxLines: 3,
          style: const TextStyle(color: AppColors.white),
          decoration: InputDecoration(
            hintText: 'Add any notes about your day...',
            hintStyle: TextStyle(color: AppColors.textSecondary),
            filled: true,
            fillColor: AppColors.background,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColors.primary.withOpacity(0.3)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColors.primary.withOpacity(0.3)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColors.primary),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMoodButton(String emoji, String label) {
    final isSelected = _moodController.text == label;
    return GestureDetector(
      onTap: () => setState(() => _moodController.text = label),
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

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _submitData,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: AppText.titleMedium(
          text: 'Save Daily Data',
          fontWeight: FontWeight.w600,
        ),
      ),
    );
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

  void _addActivity() {
    if (selectedActivity.isNotEmpty && selectedDuration.isNotEmpty && selectedIntensity.isNotEmpty) {
      setState(() {
        workouts.add({
          'name': selectedActivity,
          'duration': selectedDuration,
          'intensity': selectedIntensity,
        });
        selectedActivity = '';
        selectedDuration = '';
        selectedIntensity = '';
      });
    }
  }

  void _addMeal() {
    _showMealDialog();
  }

  void _addWorkout() {
    _showWorkoutDialog();
  }

  void _removeMeal(Map<String, dynamic> meal) {
    setState(() {
      meals.remove(meal);
    });
  }

  void _removeWorkout(Map<String, dynamic> workout) {
    setState(() {
      workouts.remove(workout);
    });
  }

  void _showMealDialog() {
    final nameController = TextEditingController();
    final caloriesController = TextEditingController();
    String selectedType = 'Breakfast';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardBackground,
        title: AppText.titleLarge(
          text: 'Add Meal',
          fontWeight: FontWeight.w600,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: nameController,
              style: const TextStyle(color: AppColors.white),
              decoration: InputDecoration(
                labelText: 'Meal Name',
                labelStyle: TextStyle(color: AppColors.textSecondary),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: caloriesController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: AppColors.white),
              decoration: InputDecoration(
                labelText: 'Calories',
                labelStyle: TextStyle(color: AppColors.textSecondary),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: selectedType,
              dropdownColor: AppColors.cardBackground,
              style: const TextStyle(color: AppColors.white),
              decoration: InputDecoration(
                labelText: 'Meal Type',
                labelStyle: TextStyle(color: AppColors.textSecondary),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              items: ['Breakfast', 'Lunch', 'Dinner', 'Snack']
                  .map((type) => DropdownMenuItem(value: type, child: Text(type)))
                  .toList(),
              onChanged: (value) => selectedType = value ?? 'Breakfast',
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
              if (nameController.text.isNotEmpty && caloriesController.text.isNotEmpty) {
                setState(() {
                  meals.add({
                    'name': nameController.text,
                    'calories': int.tryParse(caloriesController.text) ?? 0,
                    'type': selectedType,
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

  void _showWorkoutDialog() {
    final nameController = TextEditingController();
    String selectedDuration = '30 minutes';
    String selectedIntensity = 'Moderate';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardBackground,
        title: AppText.titleLarge(
          text: 'Add Workout',
          fontWeight: FontWeight.w600,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: nameController,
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
            DropdownButtonFormField<String>(
              value: selectedDuration,
              dropdownColor: AppColors.cardBackground,
              style: const TextStyle(color: AppColors.white),
              decoration: InputDecoration(
                labelText: 'Duration',
                labelStyle: TextStyle(color: AppColors.textSecondary),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              items: ['15 minutes', '30 minutes', '45 minutes', '1 hour', '1.5 hours', '2 hours']
                  .map((duration) => DropdownMenuItem(value: duration, child: Text(duration)))
                  .toList(),
              onChanged: (value) => selectedDuration = value ?? '30 minutes',
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: selectedIntensity,
              dropdownColor: AppColors.cardBackground,
              style: const TextStyle(color: AppColors.white),
              decoration: InputDecoration(
                labelText: 'Intensity',
                labelStyle: TextStyle(color: AppColors.textSecondary),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              items: ['Low', 'Moderate', 'High', 'Very High']
                  .map((intensity) => DropdownMenuItem(value: intensity, child: Text(intensity)))
                  .toList(),
              onChanged: (value) => selectedIntensity = value ?? 'Moderate',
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
                  workouts.add({
                    'name': nameController.text,
                    'duration': selectedDuration,
                    'intensity': selectedIntensity,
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

  // Widget _buildQuickNavigation() {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       AppText.titleLarge(
  //         text: 'Quick Navigation',
  //         fontWeight: FontWeight.w600,
  //       ),
  //       const SizedBox(height: 16),
  //       Wrap(
  //         spacing: 12,
  //         runSpacing: 12,
  //         children: [
  //           _buildNavigationButton('Meal Tracking', Icons.restaurant, '/meal-tracking'),
  //           _buildNavigationButton('Workout Tracking', Icons.fitness_center, '/workout-tracking'),
  //           _buildNavigationButton('Water & Sleep', Icons.water_drop, '/water-sleep-tracking'),
  //           _buildNavigationButton('Activity Location', Icons.location_on, '/activity-location'),
  //           _buildNavigationButton('Body Measurements', Icons.monitor_weight, '/body-measurements'),
  //           _buildNavigationButton('Mindfulness', Icons.self_improvement, '/mindfulness'),
  //         ],
  //       ),
  //     ],
  //   );
  // }

  // Widget buildNavigationButton(String title, IconData icon, String route) {
  //   return GestureDetector(
  //     onTap: () => _navigateToScreen(route),
  //     child: Container(
  //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  //       decoration: BoxDecoration(
  //         color: AppColors.primary.withOpacity(0.1),
  //         borderRadius: BorderRadius.circular(12),
  //         border: Border.all(color: AppColors.primary.withOpacity(0.3)),
  //       ),
  //       child: Row(
  //         mainAxisSize: MainAxisSize.min,
  //         children: [
  //           Icon(icon, color: AppColors.primary, size: 20),
  //           const SizedBox(width: 8),
  //           AppText.bodyMedium(
  //             text: title,
  //             fontWeight: FontWeight.w600,
  //             color: AppColors.primary,
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  void _navigateToScreen(String route) {
    Navigator.pushNamed(context, route);
  }

  void _submitData() {
    if (_formKey.currentState!.validate()) {
      // Here you would typically send the data to your API
      final data = {
        'date': selectedDate.toIso8601String(),
        'steps': int.tryParse(_stepsController.text) ?? 0,
        'calories': int.tryParse(_caloriesController.text) ?? 0,
        'water': double.tryParse(_waterController.text) ?? 0,
        'sleep': double.tryParse(_sleepController.text) ?? 0,
        'weight': double.tryParse(_weightController.text) ?? 0,
        'mood': _moodController.text,
        'notes': _notesController.text,
        'meals': meals,
        'workouts': workouts,
      };
      
      print('Submitting data: $data');
      
      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: AppText.bodyMedium(
            text: 'Daily data saved successfully!',
            color: AppColors.white,
          ),
          backgroundColor: Colors.green,
        ),
      );
      
      // Clear form
      _formKey.currentState!.reset();
      setState(() {
        meals.clear();
        workouts.clear();
        _moodController.clear();
      });
    }
  }
} 