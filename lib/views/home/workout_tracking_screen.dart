import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../components/app_text.dart';
import '../../theme/app_colors.dart';
import '../../controllers/health_metrics/health_metrics_controller.dart';

class WorkoutTrackingScreen extends StatelessWidget {
  const WorkoutTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HealthMetricsController());
    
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
            onPressed: () => controller.selectDate(context),
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: AppColors.white),
            onSelected: (value) => controller.navigateToScreen(value),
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
            _buildDateDisplay(controller),
            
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
                      _buildWorkoutTemplates(controller),
                      
                      const SizedBox(height: 24),
                      
                      // Add Custom Workout
                      _buildAddCustomWorkout(controller),
                      
                      const SizedBox(height: 24),
                      
                      // Today's Workouts
                      _buildTodaysWorkouts(controller),
                      
                      const SizedBox(height: 24),
                      
                      // Workout Summary
                      _buildWorkoutSummary(controller),
                      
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

  Widget _buildDateDisplay(HealthMetricsController controller) {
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

  Widget _buildWorkoutTemplates(HealthMetricsController controller) {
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
          child: Obx(() => DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: controller.selectedWorkoutType.value,
              icon: const Icon(Icons.arrow_drop_down, color: AppColors.white),
              dropdownColor: AppColors.cardBackground,
              style: const TextStyle(color: AppColors.white),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  controller.setWorkoutType(newValue);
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
          )),
        ),
        
        const SizedBox(height: 16),
        
        // Template Cards
        ...controller.workoutTemplates
            .where((template) => template['type'] == controller.selectedWorkoutType.value)
            .map((template) => _buildWorkoutTemplateCard(template, controller))
            .toList(),
      ],
    );
  }

  Widget _buildWorkoutTemplateCard(Map<String, dynamic> template, HealthMetricsController controller) {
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
                controller.getWorkoutIcon(template['type']),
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
                onPressed: () => controller.addWorkoutTemplate(template),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: AppText.bodySmall(
                  color: AppColors.white,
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

  Widget _buildAddCustomWorkout(HealthMetricsController controller) {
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
              onPressed: () => _showCustomWorkoutDialog(controller),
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

  Widget _buildTodaysWorkouts(HealthMetricsController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: "Today's Workouts",
          fontWeight: FontWeight.w600,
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
                text: 'No workouts added yet. Add a workout to get started!',
                color: AppColors.textSecondary,
              ),
            ),
          )
          : Column(
            children: controller.workouts.map((workout) => _buildWorkoutCard(workout, controller)).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildWorkoutCard(Map<String, dynamic> workout, HealthMetricsController controller) {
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
                  controller.getWorkoutIcon(workout['type']),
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
                onPressed: () => controller.removeWorkout(workout),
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

  Widget _buildWorkoutSummary(HealthMetricsController controller) {
    return Obx(() {
      if (controller.workouts.isEmpty) return const SizedBox.shrink();
      
      int totalWorkouts = controller.workouts.length;
      int totalDuration = 0;
      int totalCalories = 0;
      
      for (var workout in controller.workouts) {
        totalDuration += controller.parseDuration(workout['duration']);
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
    });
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

  void _showCustomWorkoutDialog(HealthMetricsController controller) {
    controller.clearWorkoutForm();

    Get.dialog(
      AlertDialog(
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
                controller: controller.workoutNameController,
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
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: controller.durationController,
                      keyboardType: TextInputType.number,
                      style: const TextStyle(color: AppColors.white),
                      decoration: InputDecoration(
                        labelText: 'Duration (minutes)',
                        labelStyle: const TextStyle(color: AppColors.textSecondary),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: controller.workoutCaloriesController,
                      keyboardType: TextInputType.number,
                      style: const TextStyle(color: AppColors.white),
                      decoration: InputDecoration(
                        labelText: 'Calories Burned',
                        labelStyle: const TextStyle(color: AppColors.textSecondary),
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
                child: Obx(() => DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: controller.selectedWorkoutIntensity.value,
                    icon: const Icon(Icons.arrow_drop_down, color: AppColors.white),
                    dropdownColor: AppColors.cardBackground,
                    style: const TextStyle(color: AppColors.white),
                    onChanged: (String? newValue) {
                      if (newValue != null) {
                        controller.setWorkoutIntensity(newValue);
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
                )),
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
                    onPressed: () => _showAddExerciseDialog(controller),
                    icon: const Icon(Icons.add, size: 16),
                    label: AppText.bodySmall(text: 'Add Exercise', color: AppColors.white),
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
              Obx(() {
                if (controller.workoutExercises.isEmpty) return const SizedBox.shrink();
                return Column(
                  children: [
                    const SizedBox(height: 12),
                    ...controller.workoutExercises.map((exercise) => _buildExerciseItemInDialog(exercise, controller)).toList(),
                  ],
                );
              }),
            ],
          ),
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
              controller.addCustomWorkout();
              Get.back();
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

  Widget _buildExerciseItemInDialog(Map<String, dynamic> exercise, HealthMetricsController controller) {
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
            onPressed: () => controller.removeExercise(exercise),
            icon: const Icon(Icons.delete, color: Colors.red, size: 16),
          ),
        ],
      ),
    );
  }

  void _showAddExerciseDialog(HealthMetricsController controller) {

    Get.dialog(
      AlertDialog(
        backgroundColor: AppColors.cardBackground,
        title: AppText.titleMedium(
          text: 'Add Exercise',
          fontWeight: FontWeight.w600,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: controller.exerciseNameController,
              style: const TextStyle(color: AppColors.white),
              decoration: InputDecoration(
                labelText: 'Exercise Name',
                labelStyle: const TextStyle(color: AppColors.textSecondary),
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
                    controller: controller.exerciseSetsController,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(color: AppColors.white),
                    decoration: InputDecoration(
                      labelText: 'Sets',
                      labelStyle: const TextStyle(color: AppColors.textSecondary),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: controller.exerciseRepsController,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(color: AppColors.white),
                    decoration: InputDecoration(
                      labelText: 'Reps',
                      labelStyle: const TextStyle(color: AppColors.textSecondary),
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
              controller: controller.exerciseWeightController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: AppColors.white),
              decoration: InputDecoration(
                labelText: 'Weight (kg)',
                labelStyle: const TextStyle(color: AppColors.textSecondary),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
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
              if (controller.exerciseNameController.text.isNotEmpty) {
                controller.addExercise(
                  controller.exerciseNameController.text,
                  int.tryParse(controller.exerciseSetsController.text) ?? 3,
                  int.tryParse(controller.exerciseRepsController.text) ?? 10,
                  double.tryParse(controller.exerciseWeightController.text) ?? 0,
                );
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