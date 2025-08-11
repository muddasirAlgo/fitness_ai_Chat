import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth/auth_controller.dart';
import '../../components/app_text.dart';
import '../../components/app_text_field.dart';
import '../../components/app_slider.dart';
import '../../components/app_button.dart';
import '../../components/app_nav_bar.dart';
import '../../theme/app_colors.dart';

class CreateProfileScreen extends StatefulWidget {
  const CreateProfileScreen({super.key});

  @override
  State<CreateProfileScreen> createState() => _CreateProfileScreenState();
}

class _CreateProfileScreenState extends State<CreateProfileScreen> {
  late AuthController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(AuthController());
    // Check if profile data is already loaded, if not fetch it
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (controller.userProfile.value == null) {
        controller.checkAndFetchUserProfile();
      }
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header with back button
            Container(
              padding: const EdgeInsets.all(16),
              child: Obx(() => AppText.headlineMedium(
                    text: controller.isLoadingProfile.value 
                        ? 'Loading Profile...'
                        : (controller.userProfile.value?.profile?.isProfileComplete ?? false)
                            ? 'Edit Your Profile'
                            : 'Create Your Profile',
                    textAlign: TextAlign.center,
                  )),
            ),

            // Profile Content
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 20),

                      // Profile Completion
                      Obx(() => Row(
                        children: [
                          AppText.titleLarge(
                            text: 'Profile Completion',
                          ),
                          const Spacer(),
                          AppText.titleMedium(
                            text: controller.isLoadingProfile.value
                                ? 'Loading...'
                                : '${controller.profileCompletionPercentage.value.toInt()}%',
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      )),

                      const SizedBox(height: 8),

                      // Progress Bar
                      Obx(() => LinearProgressIndicator(
                            value: controller.isLoadingProfile.value
                                ? 0.0
                                : controller.profileCompletionPercentage.value / 100,
                            backgroundColor: AppColors.background,
                            valueColor: const AlwaysStoppedAnimation<Color>(
                                AppColors.primary),
                            minHeight: 8,
                          )),

                      const SizedBox(height: 32),

                      // Input Fields Section
                      // Name Field
                      AppTextField.name(
                        hintText: 'Name',
                        onChanged: controller.updateName,
                        controller: controller.nameController,
                      ),

                      const SizedBox(height: 16),

                      // Phone Number Field
                      AppTextField.phone(
                        hintText: 'Phone Number',
                        onChanged: controller.updatePhoneNumber,
                        controller: controller.phoneNumberController,
                      ),

                      const SizedBox(height: 16),

                      // Location Field
                      AppTextField.basic(
                        hintText: 'Location',
                        onChanged: controller.updateLocation,
                        controller: controller.locationController,
                      ),

                      const SizedBox(height: 16),

                      // Purpose of Joining Field
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColors.primary.withOpacity(0.3),
                          ),
                        ),
                        child: DropdownButtonFormField<String>(
                          value: controller.purposeOfJoining.value.isEmpty
                              ? null
                              : controller.purposeOfJoining.value,
                          decoration: InputDecoration(
                            hintText: 'Purpose of Joining',
                            hintStyle: const TextStyle(
                              color: AppColors.textSecondary,
                              fontFamily: 'sans-serif',
                            ),
                            border: InputBorder.none,
                            contentPadding:
                                controller.purposeOfJoining.value.isEmpty
                                    ? const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 6)
                                    : const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 12),
                            suffixIcon: const Icon(
                              Icons.keyboard_arrow_down,
                              color: AppColors.textSecondary,
                              size: 20,
                            ),
                          ),
                          dropdownColor: AppColors.background,
                          style: const TextStyle(
                            color: AppColors.white,
                            fontFamily: 'sans-serif',
                          ),
                          icon: const SizedBox.shrink(),
                          items:
                              controller.purposeOptions.map((String purpose) {
                            return DropdownMenuItem<String>(
                              value: purpose,
                              child: Text(
                                purpose,
                                style: const TextStyle(
                                  color: AppColors.white,
                                  fontFamily: 'sans-serif',
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            if (newValue != null) {
                              controller.updatePurposeOfJoining(newValue);
                            }
                          },
                        ),
                      ),

                      const SizedBox(height: 32),

                      // Sliders Section
                      // Height Slider
                      Obx(() => AppSlider.basic(
                            value: controller.height.value,
                            min: 70.0,
                            max: 220.0,
                            onChanged: controller.updateHeight,
                            label: 'Height (cm)',
                            unit: 'cm',
                          )),

                      const SizedBox(height: 24),

                      // Weight Slider
                      Obx(() => AppSlider.basic(
                            value: controller.weight.value,
                            min: 40.0,
                            max: 150.0,
                            onChanged: controller.updateWeight,
                            label: 'Weight (kg)',
                            unit: 'kg',
                          )),

                      const SizedBox(height: 24),

                      // Protein Intake Slider
                      Obx(() => AppSlider.basic(
                            value: controller.proteinIntake.value,
                            min: 50.0,
                            max: 200.0,
                            onChanged: controller.updateProteinIntake,
                            label: 'Daily Protein Intake (grams)',
                            unit: 'grams',
                          )),

                      const SizedBox(height: 24),

                      // Calorie Intake Slider
                      Obx(() => AppSlider.basic(
                            value: controller.calorieIntake.value,
                            min: 800.0,
                            max: 4000.0,
                            onChanged: controller.updateCalorieIntake,
                            label: 'Daily Calorie Intake (kcal)',
                            unit: 'kcal',
                          )),

                      const SizedBox(height: 24),

                      // Fat Intake Slider
                      Obx(() => AppSlider.basic(
                            value: controller.fatIntake.value,
                            min: 5.0,
                            max: 100.0,
                            onChanged: controller.updateFatIntake,
                            label: 'Daily Fat Intake (grams)',
                            unit: 'grams',
                          )),

                      const SizedBox(height: 32),

                      // Date of Birth Calendar
                      buildDateOfBirthCalendar(controller),

                      const SizedBox(height: 32),

                      // Save Profile Button
                      Obx(() => AppButton.primary(
                            text: controller.isLoadingProfile.value
                                ? 'Loading...'
                                : (controller.userProfile.value?.profile?.isProfileComplete ?? false)
                                    ? 'Update Profile'
                                    : 'Save Profile',
                            onPressed: controller.isLoadingProfile.value ? () {} : controller.saveProfile,
                          )),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),

            // Bottom Navigation Bar
            const AppNavBar(currentIndex: 1),
          ],
        ),
      ),
    );
  }

  Widget buildDateOfBirthCalendar(AuthController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleMedium(
          text: 'Date of Birth',
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.background.withOpacity(0.3),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.primary.withOpacity(0.2),
            ),
          ),
          child: Column(
            children: [
              // Month/Year Header with Navigation
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                      final currentDate = controller.selectedDate.value;
                      final newDate =
                          DateTime(currentDate.year, currentDate.month - 1);
                      controller.updateSelectedDate(newDate);
                    },
                    icon: const Icon(
                      Icons.chevron_left,
                      color: AppColors.white,
                      size: 24,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => _showYearPicker(controller),
                    child: Obx(() => AppText.titleLarge(
                          text:
                              '${getMonthName(controller.selectedDate.value.month)} ${controller.selectedDate.value.year}',
                          textAlign: TextAlign.center,
                        )),
                  ),
                  IconButton(
                    onPressed: () {
                      final currentDate = controller.selectedDate.value;
                      final newDate =
                          DateTime(currentDate.year, currentDate.month + 1);
                      controller.updateSelectedDate(newDate);
                    },
                    icon: const Icon(
                      Icons.chevron_right,
                      color: AppColors.white,
                      size: 24,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Days of the week
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: ['S', 'M', 'T', 'W', 'T', 'F', 'S']
                    .map((day) => AppText.label(
                          text: day,
                          color: AppColors.textSecondary,
                        ))
                    .toList(),
              ),
              const SizedBox(height: 8),

              // Calendar Grid
              Obx(() => buildCalendarGrid(controller)),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildCalendarGrid(AuthController controller) {
    final selectedDate = controller.selectedDate.value;
    final firstDayOfMonth = DateTime(selectedDate.year, selectedDate.month, 1);
    final lastDayOfMonth =
        DateTime(selectedDate.year, selectedDate.month + 1, 0);
    final firstWeekday = firstDayOfMonth.weekday;
    final daysInMonth = lastDayOfMonth.day;

    // Calculate total cells needed (including empty cells at start)
    final totalCells = firstWeekday - 1 + daysInMonth;
    final weeks = (totalCells / 7).ceil();

    return Column(
      children: List.generate(weeks, (weekIndex) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(7, (dayIndex) {
            final cellIndex = weekIndex * 7 + dayIndex;
            final dayNumber = cellIndex - (firstWeekday - 1) + 1;

            if (dayNumber < 1 || dayNumber > daysInMonth) {
              return const SizedBox(width: 32, height: 32);
            }

            final isSelected = dayNumber == selectedDate.day &&
                selectedDate.month == selectedDate.month &&
                selectedDate.year == selectedDate.year;

            return GestureDetector(
              onTap: () {
                final newDate =
                    DateTime(selectedDate.year, selectedDate.month, dayNumber);
                controller.updateSelectedDate(newDate);
              },
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.transparent,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: AppText.label(
                    text: dayNumber.toString(),
                    color: isSelected ? AppColors.white : AppColors.white,
                    fontWeight:
                        isSelected ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ),
            );
          }),
        );
      }),
    );
  }

  String getMonthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    return months[month - 1];
  }

  void _showYearPicker(AuthController controller) {
    final currentYear = DateTime.now().year;
    final selectedYear = controller.selectedDate.value.year;

    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.cardBackground,
          title: AppText.headlineMedium(
            text: 'Select Year',
            textAlign: TextAlign.center,
          ),
          content: SizedBox(
            width: double.maxFinite,
            height: 300,
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 2.5,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount:
                  50, // Show 50 years (current year - 25 to current year + 24)
              itemBuilder: (context, index) {
                final year = currentYear - 25 + index;
                final isSelected = year == selectedYear;

                return GestureDetector(
                  onTap: () {
                    final newDate = DateTime(
                      year,
                      controller.selectedDate.value.month,
                      controller.selectedDate.value.day,
                    );
                    controller.updateSelectedDate(newDate);
                    Navigator.of(context).pop();
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color:
                          isSelected ? AppColors.primary : AppColors.background,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.primary.withOpacity(0.3),
                      ),
                    ),
                    child: Center(
                      child: AppText.titleMedium(
                        text: year.toString(),
                        color: isSelected ? AppColors.white : AppColors.white,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: AppText.bodyMedium(
                text: 'Cancel',
                color: AppColors.primary,
              ),
            ),
          ],
        );
      },
    );
  }
}
