import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../components/app_text.dart';
import '../../theme/app_colors.dart';
import '../../controllers/health_metrics/health_metrics_controller.dart';

class DailyInputScreen extends StatelessWidget {
  DailyInputScreen({super.key});

  final HealthMetricsController controller = Get.put(HealthMetricsController());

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
            onPressed: () => controller.selectDate(context),
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: AppColors.white),
            onSelected: (value) => controller.navigateToScreen(value),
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
          key: controller.formKey,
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
                        // const SizedBox(height: 24),
                        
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
    return Obx(() => Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.calendar_today, color: AppColors.white, size: 20),
          const SizedBox(width: 8),
          AppText.titleLarge(
            text: '${controller.selectedDate.value.day}/${controller.selectedDate.value.month}/${controller.selectedDate.value.year}',
            color: AppColors.white,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
    ));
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
          controller: controller.stepsController,
          label: 'Steps',
          hint: 'Enter your daily steps',
          icon: Icons.directions_walk,
          keyboardType: TextInputType.number,
          suffix: 'steps',
        ),
        
        const SizedBox(height: 16),
        
        // Calories Input
        _buildInputField(
          controller: controller.caloriesController,
          label: 'Calories Burned',
          hint: 'Enter calories burned',
          icon: Icons.local_fire_department,
          keyboardType: TextInputType.number,
          suffix: 'kcal',
        ),
        
        const SizedBox(height: 16),
        
        // Water Intake
        _buildInputField(
          controller: controller.waterController,
          label: 'Water Intake',
          hint: 'Enter water consumption',
          icon: Icons.water_drop,
          keyboardType: TextInputType.number,
          suffix: 'liters',
        ),
        
        const SizedBox(height: 16),
        
        // Sleep Hours
        _buildInputField(
          controller: controller.sleepController,
          label: 'Sleep Hours',
          hint: 'Enter sleep duration',
          icon: Icons.bedtime,
          keyboardType: TextInputType.number,
          suffix: 'hours',
        ),
        
        const SizedBox(height: 16),
        
        // Weight
        _buildInputField(
          controller: controller.weightController,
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
            hintStyle: const TextStyle(color: AppColors.textSecondary),
            prefixIcon: Icon(icon, color: AppColors.primary),
            suffixText: suffix,
            suffixStyle: const TextStyle(color: AppColors.textSecondary),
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
              borderSide: const BorderSide(color: AppColors.primary),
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
          value: controller.selectedActivity.value,
          items: ['Walking', 'Running', 'Cycling', 'Swimming', 'Gym Workout', 'Yoga', 'Pilates', 'Dancing', 'Hiking', 'Other'],
          onChanged: (value) => controller.selectedActivity.value = value ?? '',
          icon: Icons.fitness_center,
        ),
        
        const SizedBox(height: 16),
        
        // Duration
        _buildDropdownField(
          label: 'Duration',
          value: controller.selectedDuration.value,
          items: ['15 minutes', '30 minutes', '45 minutes', '1 hour', '1.5 hours', '2 hours', '2.5 hours', '3+ hours'],
          onChanged: (value) => controller.selectedDuration.value = value ?? '',
          icon: Icons.access_time,
        ),
        
        const SizedBox(height: 16),
        
        // Intensity
        _buildDropdownField(
          label: 'Intensity Level',
          value: controller.selectedIntensity.value,
          items: ['Low', 'Moderate', 'High', 'Very High'],
          onChanged: (value) => controller.selectedIntensity.value = value ?? '',
          icon: Icons.speed,
        ),
        
        const SizedBox(height: 16),
        
        // Add Activity Button
        Obx(() => controller.selectedActivity.value.isNotEmpty && 
                   controller.selectedDuration.value.isNotEmpty && 
                   controller.selectedIntensity.value.isNotEmpty
            ? SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: controller.addActivity,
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
              )
            : const SizedBox.shrink()),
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
              onPressed: () => _showMealDialog(),
              icon: const Icon(Icons.add_circle, color: AppColors.primary),
            ),
          ],
        ),
        const SizedBox(height: 16),
        
        Obx(() => controller.meals.isEmpty
          ? Container(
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
          : Column(
              children: controller.meals.map((meal) => _buildMealCard(meal)).toList(),
            )),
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
            onPressed: () => controller.removeMeal(meal),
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
              onPressed: () => _showWorkoutDialog(),
              icon: const Icon(Icons.add_circle, color: AppColors.primary),
            ),
          ],
        ),
        const SizedBox(height: 16),
        
        Obx(() => controller.workouts.isEmpty
          ? Container(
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
          : Column(
              children: controller.workouts.map((workout) => _buildWorkoutCard(workout)).toList(),
            )),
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
          const Icon(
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
                  text: workout['activityType'].toString().capitalizeFirst!,
                  fontWeight: FontWeight.w600,
                ),
                AppText.bodySmall(
                  text: '${workout['duration']} • ${workout['intensityLevel'].toString().capitalizeFirst!} intensity',
                  color: AppColors.textSecondary,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => controller.removeWorkout(workout),
            icon: const Icon(Icons.delete, color: AppColors.redColor),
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
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.center,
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
          controller: controller.notesController,
          maxLines: 3,
          style: const TextStyle(color: AppColors.white),
          decoration: InputDecoration(
            hintText: 'Add any notes about your day...',
            hintStyle: const TextStyle(color: AppColors.textSecondary),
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
              borderSide: const BorderSide(color: AppColors.primary),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMoodButton(String emoji, String label) {
    return Obx(() {
      final isSelected = controller.selectedMood.value == label;
      return GestureDetector(
        onTap: () => controller.setMood(label),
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
    });
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: controller.submitData,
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

  void _showMealDialog() {
    final nameController = TextEditingController();
    final caloriesController = TextEditingController();
    String selectedType = 'Breakfast';

    Get.dialog(
      AlertDialog(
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
                labelStyle: const TextStyle(color: AppColors.textSecondary),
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
                labelStyle: const TextStyle(color: AppColors.textSecondary),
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
                labelStyle: const TextStyle(color: AppColors.textSecondary),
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
            onPressed: () => Get.back(),
            child: AppText.bodyMedium(
              text: 'Cancel',
              color: AppColors.textSecondary,
            ),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isNotEmpty && caloriesController.text.isNotEmpty) {
                controller.meals.add({
                  'name': nameController.text,
                  'calories': int.tryParse(caloriesController.text) ?? 0,
                  'type': selectedType,
                });
                Get.back();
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

    Get.dialog(
      AlertDialog(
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
                labelStyle: const TextStyle(color: AppColors.textSecondary),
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
                labelStyle: const TextStyle(color: AppColors.textSecondary),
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
                labelStyle: const TextStyle(color: AppColors.textSecondary),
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
            onPressed: () => Get.back(),
            child: AppText.bodyMedium(
              text: 'Cancel',
              color: AppColors.textSecondary,
            ),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isNotEmpty) {
                controller.workouts.add({
                  'activityType': nameController.text,
                  'duration': selectedDuration,
                  'intensityLevel': selectedIntensity,
                });
                Get.back();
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
} 