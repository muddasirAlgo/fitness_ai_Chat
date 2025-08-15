import 'package:fitness_chat_application/components/app_snackbar.dart';
import 'package:fitness_chat_application/modals/daily_health_matrics_model.dart';
import 'package:fitness_chat_application/services/network/api_list.dart';
import 'package:fitness_chat_application/services/network/api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HealthMetricsController extends GetxController {
  final formKey = GlobalKey<FormState>();

  // Form controllers for daily input
  final TextEditingController stepsController = TextEditingController();
  final TextEditingController caloriesController = TextEditingController();
  final TextEditingController waterController = TextEditingController();
  final TextEditingController sleepController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController moodController = TextEditingController();
  final TextEditingController notesController = TextEditingController();

  // Form controllers for water & sleep tracking
  final TextEditingController waterAmountController = TextEditingController();
  final TextEditingController sleepHoursController = TextEditingController();
  final TextEditingController sleepQualityController = TextEditingController();
  final TextEditingController bedtimeController = TextEditingController();
  final TextEditingController wakeTimeController = TextEditingController();

  // Form controllers for workout tracking
  final TextEditingController workoutNameController = TextEditingController();
  final TextEditingController durationController = TextEditingController();
  final TextEditingController workoutCaloriesController =
      TextEditingController();
  final TextEditingController workoutNotesController = TextEditingController();

// Form controllers for add exercise
  final TextEditingController exerciseNameController = TextEditingController();
  final TextEditingController exerciseSetsController =
      TextEditingController(text: '3');
  final TextEditingController exerciseRepsController =
      TextEditingController(text: '10');
  final TextEditingController exerciseWeightController =
      TextEditingController(text: '0');

  // Observable variables for daily input
  final selectedDate = DateTime.now().obs;
  final selectedActivity = ''.obs;
  final selectedDuration = ''.obs;
  final selectedIntensity = ''.obs;
  final selectedMood = ''.obs;
  final meals = <Map<String, dynamic>>[].obs;
  final workouts = <Map<String, dynamic>>[].obs;

  // Observable variables for water & sleep tracking
  final waterEntries = <Map<String, dynamic>>[].obs;
  final sleepEntry = Rxn<Map<String, dynamic>>();
  final currentWaterIntake = 0.0.obs;
  final currentSleepHours = 0.0.obs;

  // Observable variables for workout tracking
  final selectedWorkoutType = 'Strength Training'.obs;
  final selectedWorkoutIntensity = 'Moderate'.obs;
  final workoutExercises = <Map<String, dynamic>>[].obs;

  // Constants
  final double dailyWaterGoal = 3.0; // liters
  final double dailySleepGoal = 8.0; // hours
  final List<double> quickWaterAmounts = [0.25, 0.5, 0.75, 1.0, 1.5, 2.0];

  // Quick workout templates
  final List<Map<String, dynamic>> workoutTemplates = [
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
  void onClose() {
    // Dispose daily input controllers
    stepsController.dispose();
    caloriesController.dispose();
    waterController.dispose();
    sleepController.dispose();
    weightController.dispose();
    moodController.dispose();
    notesController.dispose();

    // Dispose water & sleep controllers
    waterAmountController.dispose();
    sleepHoursController.dispose();
    sleepQualityController.dispose();
    bedtimeController.dispose();
    wakeTimeController.dispose();

    // Dispose workout tracking controllers
    workoutNameController.dispose();
    durationController.dispose();
    workoutCaloriesController.dispose();
    workoutNotesController.dispose();

    super.onClose();
  }

  void selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate.value,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFF6C63FF), // AppColors.primary
              onPrimary: Colors.white,
              surface: Color(0xFF1E1E1E), // AppColors.cardBackground
              onSurface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != selectedDate.value) {
      selectedDate.value = picked;
      debugPrint('Selected date: ${selectedDate.value}');
    }
  }

  void removeWaterEntry(Map<String, dynamic> entry) {
    waterEntries.remove(entry);
    currentWaterIntake.value -= entry['amount'];
  }

  void clearWaterEntries() {
    waterEntries.clear();
    currentWaterIntake.value = 0.0;
  }

  void removeSleepEntry() {
    sleepEntry.value = null;
    currentSleepHours.value = 0.0;
  }

  void clearSleepEntry() {
    sleepEntry.value = null;
    currentSleepHours.value = 0.0;
  }

  // Daily input methods
  void addActivity() {
    if (selectedActivity.value.isNotEmpty &&
        selectedDuration.value.isNotEmpty &&
        selectedIntensity.value.isNotEmpty) {
      workouts.add({
        'activityType': selectedActivity.value.toLowerCase(),
        'duration': selectedDuration.value,
        'intensityLevel': selectedIntensity.value.toLowerCase(),
      });
      selectedActivity.value = '';
      selectedDuration.value = '';
      selectedIntensity.value = '';
    }
  }

  void addMeal() {
    // This will be handled by the UI through dialog
  }

  void addWorkout() {
    // This will be handled by the UI through dialog
  }

  void removeMeal(Map<String, dynamic> meal) {
    meals.remove(meal);
  }

  void removeWorkout(Map<String, dynamic> workout) {
    workouts.remove(workout);
  }

  void submitData() async {
    if (formKey.currentState!.validate()) {
      final data = {
        'date': selectedDate.value.toIso8601String(),
        'steps': int.tryParse(stepsController.text) ?? 0,
        'caloriesBurned': int.tryParse(caloriesController.text) ?? 0,
        'waterIntake': double.tryParse(waterController.text) ?? 0,
        'sleepHours': double.tryParse(sleepController.text) ?? 0,
        'weight': double.tryParse(weightController.text) ?? 0,
        'howAreYouFeeling': moodController.text.toLowerCase(),
        'notes': notesController.text,
        // 'meals': meals.toList(),
        'activities': workouts.toList(),
      };
      debugPrint('Submitting data: $data');
      await addDailyInput(data);

      // Log data submission (remove in production)
      // debugPrint('Submitting data: $data');

      // Clear form
      formKey.currentState!.reset();
      meals.clear();
      workouts.clear();
      moodController.clear();
    }
  }

  void navigateToScreen(String route) {
    Get.toNamed(route);
  }

  void setMood(String mood) {
    selectedMood.value = mood;
    moodController.text = mood;
  }

  void clearForm() {
    formKey.currentState!.reset();
    meals.clear();
    workouts.clear();
    selectedActivity.value = '';
    selectedDuration.value = '';
    selectedIntensity.value = '';
    selectedMood.value = '';
    moodController.clear();
  }

  void clearWaterAndSleepForm() {
    waterAmountController.clear();
    sleepHoursController.clear();
    sleepQualityController.clear();
    bedtimeController.clear();
    wakeTimeController.clear();
    notesController.clear();
  }

  // Workout tracking methods
  void setWorkoutType(String type) {
    selectedWorkoutType.value = type;
  }

  void setWorkoutIntensity(String intensity) {
    selectedWorkoutIntensity.value = intensity;
  }

  void addWorkoutTemplate(Map<String, dynamic> template) {
    workouts.add({
      'name': template['name'],
      'type': template['type'],
      'duration': template['duration'],
      'intensity': 'Moderate',
      'calories': estimateCalories(template['duration'], 'Moderate'),
      'exercises': List.from(template['exercises']),
    });
  }

  void addCustomWorkout() async {
    await addWorkoutInput();
    // if (workoutNameController.text.isNotEmpty &&
    //     durationController.text.isNotEmpty) {
          
    //   // Clear form
    //   workoutNameController.clear();
    //   durationController.clear();
    //   workoutCaloriesController.clear();
    //   workoutNotesController.clear();
    //   workoutExercises.clear();
    // }
  }

  void addExercise(String name, int sets, int reps, double weight) {
    workoutExercises.add({
      'name': name,
      'sets': sets,
      'reps': reps,
      'weight': weight,
    });
  }

  void removeExercise(Map<String, dynamic> exercise) {
    workoutExercises.remove(exercise);
  }

  void clearWorkoutForm() {
    workoutNameController.clear();
    durationController.clear();
    workoutCaloriesController.clear();
    workoutNotesController.clear();
    workoutExercises.clear();
  }

  int estimateCalories(String duration, String intensity) {
    final minutes = parseDuration(duration);
    final intensityMultiplier = {
          'Low': 3,
          'Moderate': 5,
          'High': 7,
          'Very High': 10,
        }[intensity] ??
        5;

    return minutes * intensityMultiplier;
  }

  int parseDuration(String duration) {
    // Parse "60 minutes" to 60
    final match = RegExp(r'(\d+)').firstMatch(duration);
    return match != null ? int.parse(match.group(1)!) : 0;
  }

  IconData getWorkoutIcon(String type) {
    switch (type.toLowerCase()) {
      case 'strength training':
        return Icons.fitness_center;
      case 'cardio':
        return Icons.directions_run;
      case 'flexibility':
        return Icons.self_improvement;
      case 'hiit':
        return Icons.speed;
      case 'yoga':
        return Icons.self_improvement;
      case 'pilates':
        return Icons.accessibility_new;
      default:
        return Icons.fitness_center;
    }
  }

  // API methods
  DailyInput? dailyInput;
  Future<void> getDailyInput() async {
    try {
      var response =
          await Api().get(url: "$getDailyInputByDate/${selectedDate.value}");
      if (response.statusCode == 200) {
        dailyInput = DailyInput.fromJson(response.data);
        debugPrint("Daily Input: $dailyInput");
      } else {
        debugPrint(response.data['message']);
        var errorMessage = response.data['message'] ?? 'Something went wrong';
        AppSnackbar.showError(
          title: 'Error',
          message: errorMessage,
        );
      }
    } catch (e) {
      debugPrint("Error Daily: $e");
    }
  }

  Future<void> addDailyInput(Map<String, dynamic> formData) async {
    try {
      debugPrint("Change Password FormData: $formData");
      var response = await Api().post(formData, addDailyInputByDate);

      if (response.statusCode == 200) {
        debugPrint("Change Password Response: $response");
        Get.snackbar(
          'Success',
          'Daily data saved successfully!',
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        debugPrint(response.data['message']);
        var errorMessage = response.data['message'] ?? 'Something went wrong';
        AppSnackbar.showError(
          title: 'Error',
          message: errorMessage,
        );
      }
    } catch (e) {
      debugPrint("Error Daily: $e");
    }
  }

//<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
  Future<void> addSleepInput({
    required double hours,
    required String quality,
    required String bedtime,
    required String wakeTime,
    String? notes,
  }) async {
    try {
      var formData = {
        'date': selectedDate.value.toIso8601String(),
        'sleepHours': hours,
        'sleepQuality': quality.toLowerCase(),
        'bedTime': bedtime,
        'wakeupTime': wakeTime,
        'notes': notes ?? '',
      };

      var response = await Api().post(formData, addSleepInputByDate);
      debugPrint("Add Sleep Entry Response: $response");
      if (response.statusCode == 201) {
        AppSnackbar.showSuccess(
          title: 'Success',
          message: 'Sleep data saved successfully!',
        );

        sleepEntry.value = {
          'date': selectedDate.value.toIso8601String(),
          'sleepHours': hours,
          'sleepQuality': quality,
          'bedTime': bedtime,
          'wakeupTime': wakeTime,
          'notes': notes ?? '',
        };
        currentSleepHours.value = hours;
        Get.back();
      } else {
        debugPrint(response.data['message']);
        Get.back();
        var errorMessage = response.data['message'] ?? 'Something went wrong';
        AppSnackbar.showError(
          title: 'Error',
          message: errorMessage,
        );
      }
    } catch (e) {
      debugPrint("Error Sleep: $e");
    }
  }

  //<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
  Future<void> addWaterEntry(double amount) async {
    try {
      var formData = {
        'date': selectedDate.value.toIso8601String(),
        'amount': amount,
        'notes': notesController.text,
      };

      debugPrint("Add Water Entry FormData: $formData");
      var response = await Api().post(formData, addWaterInputByDate);
      if (response.statusCode == 201) {
        AppSnackbar.showSuccess(
          title: 'Success',
          message: 'Water intake saved successfully!',
        );
        waterEntries.add({
          'date': selectedDate.value.toIso8601String(),
          'amount': amount,
          'time': TimeOfDay.now().format(Get.context!),
        });
        currentWaterIntake.value += amount;
      } else {
        debugPrint(response.data['message']);
        var errorMessage = response.data['message'] ?? 'Something went wrong';
        AppSnackbar.showError(
          title: 'Error',
          message: errorMessage,
        );
      }
    } catch (e) {
      debugPrint("Error Sleep: $e");
    }
  }

  //<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
  Future<void> addWorkoutInput() async {
    try {
      var formData = {
        'date': selectedDate.value.toIso8601String(),
        'workoutName': workoutNameController.text,
        'workoutType': selectedWorkoutType.value.toLowerCase(),
        'duration': durationController.text,
        'preference': selectedWorkoutIntensity.value.toLowerCase(),
        'calories': int.tryParse(workoutCaloriesController.text) ??
            estimateCalories(durationController.text,
                selectedWorkoutIntensity.value),
        'exercises': {
          "exerciseName": exerciseNameController.text,
          "sets": exerciseSetsController.text,
          "reps": exerciseRepsController.text,
          "weight": exerciseWeightController.text,
        },
        'notes': workoutNotesController.text,
      };
      print("Add Workout Entry FormData: $formData");
      var response = await Api().post(formData, addWorkoutInputByDate);
      debugPrint("workout Entry Response: $response");
      if (response.statusCode == 201) {
        AppSnackbar.showSuccess(
          title: 'Success',
          message: 'Workout data saved successfully!',
        );


        workouts.add({
          'name': workoutNameController.text,
          'type': selectedWorkoutType.value,
          'duration': '${durationController.text} minutes',
          'intensity': selectedWorkoutIntensity.value,
          'calories': int.tryParse(workoutCaloriesController.text) ??
              estimateCalories('${durationController.text} minutes',
                  selectedWorkoutIntensity.value),
          'exercises': List.from(workoutExercises),
          'notes': workoutNotesController.text,
        });

      } else {
        debugPrint(response.data['message']);
        var errorMessage = response.data['message'] ?? 'Something went wrong';
        AppSnackbar.showError(
          title: 'Error',
          message: errorMessage,
        );
      }
    } catch (e) {
      debugPrint("Error Sleep: $e");
    }
  }
}
