import 'package:flutter/material.dart';
import '../../components/app_text.dart';
import '../../theme/app_colors.dart';

class BodyMeasurementsScreen extends StatefulWidget {
  const BodyMeasurementsScreen({super.key});

  @override
  State<BodyMeasurementsScreen> createState() => _BodyMeasurementsScreenState();
}

class _BodyMeasurementsScreenState extends State<BodyMeasurementsScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Form controllers
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _bodyFatController = TextEditingController();
  final TextEditingController _muscleMassController = TextEditingController();
  final TextEditingController _chestController = TextEditingController();
  final TextEditingController _waistController = TextEditingController();
  final TextEditingController _hipsController = TextEditingController();
  final TextEditingController _bicepsController = TextEditingController();
  final TextEditingController _thighsController = TextEditingController();
  final TextEditingController _bloodPressureController = TextEditingController();
  final TextEditingController _heartRateController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  
  // Date selection
  DateTime selectedDate = DateTime.now();
  List<Map<String, dynamic>> measurements = [];
  
  // Measurement units
  String weightUnit = 'kg';
  String measurementUnit = 'cm';
  String bodyFatUnit = '%';

  @override
  void dispose() {
    _weightController.dispose();
    _bodyFatController.dispose();
    _muscleMassController.dispose();
    _chestController.dispose();
    _waistController.dispose();
    _hipsController.dispose();
    _bicepsController.dispose();
    _thighsController.dispose();
    _bloodPressureController.dispose();
    _heartRateController.dispose();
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
          text: 'Body Measurements',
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
                      // Quick Measurements
                      _buildQuickMeasurements(),
                      
                      const SizedBox(height: 24),
                      
                      // Detailed Measurements
                      _buildDetailedMeasurements(),
                      
                      const SizedBox(height: 24),
                      
                      // Health Metrics
                      _buildHealthMetrics(),
                      
                      const SizedBox(height: 24),
                      
                      // Measurement History
                      _buildMeasurementHistory(),
                      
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

  Widget _buildQuickMeasurements() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Quick Measurements',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        // Weight Input
        _buildInputField(
          controller: _weightController,
          label: 'Weight',
          hint: 'Enter your weight',
          icon: Icons.monitor_weight,
          keyboardType: TextInputType.number,
          suffix: weightUnit,
        ),
        
        const SizedBox(height: 16),
        
        // Body Fat Input
        _buildInputField(
          controller: _bodyFatController,
          label: 'Body Fat %',
          hint: 'Enter body fat percentage',
          icon: Icons.pie_chart,
          keyboardType: TextInputType.number,
          suffix: bodyFatUnit,
        ),
        
        const SizedBox(height: 16),
        
        // Muscle Mass Input
        _buildInputField(
          controller: _muscleMassController,
          label: 'Muscle Mass',
          hint: 'Enter muscle mass',
          icon: Icons.fitness_center,
          keyboardType: TextInputType.number,
          suffix: weightUnit,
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

  Widget _buildDetailedMeasurements() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Body Measurements',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        Row(
          children: [
            Expanded(
              child: _buildInputField(
                controller: _chestController,
                label: 'Chest',
                hint: 'Chest circumference',
                icon: Icons.accessibility,
                keyboardType: TextInputType.number,
                suffix: measurementUnit,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildInputField(
                controller: _waistController,
                label: 'Waist',
                hint: 'Waist circumference',
                icon: Icons.accessibility,
                keyboardType: TextInputType.number,
                suffix: measurementUnit,
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 16),
        
        Row(
          children: [
            Expanded(
              child: _buildInputField(
                controller: _hipsController,
                label: 'Hips',
                hint: 'Hip circumference',
                icon: Icons.accessibility,
                keyboardType: TextInputType.number,
                suffix: measurementUnit,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildInputField(
                controller: _bicepsController,
                label: 'Biceps',
                hint: 'Bicep circumference',
                icon: Icons.accessibility,
                keyboardType: TextInputType.number,
                suffix: measurementUnit,
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 16),
        
        _buildInputField(
          controller: _thighsController,
          label: 'Thighs',
          hint: 'Thigh circumference',
          icon: Icons.accessibility,
          keyboardType: TextInputType.number,
          suffix: measurementUnit,
        ),
      ],
    );
  }

  Widget _buildHealthMetrics() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Health Metrics',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        Row(
          children: [
            Expanded(
              child: _buildInputField(
                controller: _bloodPressureController,
                label: 'Blood Pressure',
                hint: 'e.g., 120/80',
                icon: Icons.favorite,
                keyboardType: TextInputType.text,
                suffix: 'mmHg',
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildInputField(
                controller: _heartRateController,
                label: 'Heart Rate',
                hint: 'Resting heart rate',
                icon: Icons.favorite_border,
                keyboardType: TextInputType.number,
                suffix: 'bpm',
              ),
            ),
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
            hintText: 'Add any notes about your measurements...',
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

  Widget _buildMeasurementHistory() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Recent Measurements',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        
        if (measurements.isEmpty)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.primary.withOpacity(0.3)),
            ),
            child: Center(
              child: AppText.bodyMedium(
                text: 'No measurements recorded yet. Add your first measurement!',
                color: AppColors.textSecondary,
              ),
            ),
          )
        else
          ...measurements.map((measurement) => _buildMeasurementCard(measurement)).toList(),
      ],
    );
  }

  Widget _buildMeasurementCard(Map<String, dynamic> measurement) {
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
                Icons.monitor_weight,
                color: AppColors.primary,
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText.titleMedium(
                      text: '${measurement['weight']}${weightUnit}',
                      fontWeight: FontWeight.w600,
                    ),
                    AppText.bodySmall(
                      text: measurement['date'],
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => _removeMeasurement(measurement),
                icon: const Icon(Icons.delete, color: Colors.red),
              ),
            ],
          ),
          if (measurement['bodyFat'] != null) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                AppText.bodySmall(
                  text: 'Body Fat: ${measurement['bodyFat']}%',
                  color: AppColors.textSecondary,
                ),
                const SizedBox(width: 16),
                AppText.bodySmall(
                  text: 'Muscle: ${measurement['muscleMass']}${weightUnit}',
                  color: AppColors.textSecondary,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _saveMeasurements,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: AppText.titleMedium(
          text: 'Save Measurements',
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

  void _saveMeasurements() {
    if (_weightController.text.isNotEmpty) {
      final measurement = {
        'date': '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
        'weight': double.tryParse(_weightController.text),
        'bodyFat': double.tryParse(_bodyFatController.text),
        'muscleMass': double.tryParse(_muscleMassController.text),
        'chest': double.tryParse(_chestController.text),
        'waist': double.tryParse(_waistController.text),
        'hips': double.tryParse(_hipsController.text),
        'biceps': double.tryParse(_bicepsController.text),
        'thighs': double.tryParse(_thighsController.text),
        'bloodPressure': _bloodPressureController.text,
        'heartRate': int.tryParse(_heartRateController.text),
        'notes': _notesController.text,
      };
      
      setState(() {
        measurements.insert(0, measurement);
      });
      
      // Clear form
      _formKey.currentState?.reset();
      _weightController.clear();
      _bodyFatController.clear();
      _muscleMassController.clear();
      _chestController.clear();
      _waistController.clear();
      _hipsController.clear();
      _bicepsController.clear();
      _thighsController.clear();
      _bloodPressureController.clear();
      _heartRateController.clear();
      _notesController.clear();
      
      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: AppText.bodyMedium(
            text: 'Measurements saved successfully!',
            color: AppColors.white,
          ),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  void _navigateToScreen(String route) {
    Navigator.pushNamed(context, route);
  }

  void _removeMeasurement(Map<String, dynamic> measurement) {
    setState(() {
      measurements.remove(measurement);
    });
  }
} 