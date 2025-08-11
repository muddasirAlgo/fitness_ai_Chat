import 'package:flutter/material.dart';
import '../../components/app_text.dart';
import '../../theme/app_colors.dart';

class WaterSleepTrackingScreen extends StatefulWidget {
  const WaterSleepTrackingScreen({super.key});

  @override
  State<WaterSleepTrackingScreen> createState() => _WaterSleepTrackingScreenState();
}

class _WaterSleepTrackingScreenState extends State<WaterSleepTrackingScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Form controllers
  final TextEditingController _waterAmountController = TextEditingController();
  final TextEditingController _sleepHoursController = TextEditingController();
  final TextEditingController _sleepQualityController = TextEditingController();
  final TextEditingController _bedtimeController = TextEditingController();
  final TextEditingController _wakeTimeController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  
  // Tracking data
  DateTime selectedDate = DateTime.now();
  List<Map<String, dynamic>> waterEntries = [];
  Map<String, dynamic>? sleepEntry;
  
  // Water tracking
  double dailyWaterGoal = 3.0; // liters
  double currentWaterIntake = 0.0;
  
  // Sleep tracking
  double dailySleepGoal = 8.0; // hours
  double currentSleepHours = 0.0;
  
  // Quick water amounts
  List<double> quickWaterAmounts = [0.25, 0.5, 0.75, 1.0, 1.5, 2.0];

  @override
  void dispose() {
    _waterAmountController.dispose();
    _sleepHoursController.dispose();
    _sleepQualityController.dispose();
    _bedtimeController.dispose();
    _wakeTimeController.dispose();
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
          text: 'Water & Sleep Tracking',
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
                      // Water Tracking Section
                      _buildWaterTrackingSection(),
                      
                      const SizedBox(height: 24),
                      
                      // Sleep Tracking Section
                      _buildSleepTrackingSection(),
                      
                      const SizedBox(height: 24),
                      
                      // Daily Summary
                      _buildDailySummary(),
                      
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

  Widget _buildWaterTrackingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText.titleLarge(
              text: 'Water Tracking',
              fontWeight: FontWeight.w600,
            ),
            ElevatedButton.icon(
              onPressed: _showAddWaterDialog,
              icon: const Icon(Icons.add),
              label: AppText.bodyMedium(text: 'Add Water'),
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
        
        const SizedBox(height: 16),
        
        // Water Progress Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.primary.withOpacity(0.3)),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText.titleLarge(
                        text: '${currentWaterIntake.toStringAsFixed(1)}L',
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                      AppText.bodySmall(
                        text: 'of ${dailyWaterGoal}L goal',
                        color: AppColors.textSecondary,
                      ),
                    ],
                  ),
                  Container(
                    width: 80,
                    height: 80,
                    child: CircularProgressIndicator(
                      value: currentWaterIntake / dailyWaterGoal,
                      backgroundColor: AppColors.background,
                      valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                      strokeWidth: 8,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              LinearProgressIndicator(
                value: currentWaterIntake / dailyWaterGoal,
                backgroundColor: AppColors.background,
                valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                minHeight: 8,
              ),
            ],
          ),
        ),
        
        const SizedBox(height: 16),
        
        // Quick Add Water Buttons
        AppText.bodyMedium(
          text: 'Quick Add',
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: quickWaterAmounts.map((amount) => _buildQuickWaterButton(amount)).toList(),
        ),
        
        const SizedBox(height: 16),
        
        // Water Entries
        if (waterEntries.isNotEmpty) ...[
          AppText.bodyMedium(
            text: 'Today\'s Water Intake',
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 12),
          ...waterEntries.map((entry) => _buildWaterEntryCard(entry)).toList(),
        ],
      ],
    );
  }

  Widget _buildQuickWaterButton(double amount) {
    return GestureDetector(
      onTap: () => _addWaterEntry(amount),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.primary.withOpacity(0.3)),
        ),
        child: AppText.bodyMedium(
          text: '${amount}L',
          fontWeight: FontWeight.w600,
          color: AppColors.primary,
        ),
      ),
    );
  }

  Widget _buildWaterEntryCard(Map<String, dynamic> entry) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(
            Icons.water_drop,
            color: AppColors.primary,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.bodyMedium(
                  text: '${entry['amount']}L of water',
                  fontWeight: FontWeight.w600,
                ),
                AppText.bodySmall(
                  text: entry['time'],
                  color: AppColors.textSecondary,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => _removeWaterEntry(entry),
            icon: const Icon(Icons.delete, color: Colors.red, size: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildSleepTrackingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText.titleLarge(
              text: 'Sleep Tracking',
              fontWeight: FontWeight.w600,
            ),
            ElevatedButton.icon(
              onPressed: _showAddSleepDialog,
              icon: const Icon(Icons.add),
              label: AppText.bodyMedium(text: 'Add Sleep'),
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
        
        const SizedBox(height: 16),
        
        // Sleep Progress Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.primary.withOpacity(0.3)),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText.titleLarge(
                        text: '${currentSleepHours.toStringAsFixed(1)}h',
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                      AppText.bodySmall(
                        text: 'of ${dailySleepGoal}h goal',
                        color: AppColors.textSecondary,
                      ),
                    ],
                  ),
                  Container(
                    width: 80,
                    height: 80,
                    child: CircularProgressIndicator(
                      value: currentSleepHours / dailySleepGoal,
                      backgroundColor: AppColors.background,
                      valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                      strokeWidth: 8,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              LinearProgressIndicator(
                value: currentSleepHours / dailySleepGoal,
                backgroundColor: AppColors.background,
                valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                minHeight: 8,
              ),
            ],
          ),
        ),
        
        const SizedBox(height: 16),
        
        // Sleep Entry
        if (sleepEntry != null) ...[
          AppText.bodyMedium(
            text: 'Last Night\'s Sleep',
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 12),
          _buildSleepEntryCard(sleepEntry!),
        ],
      ],
    );
  }

  Widget _buildSleepEntryCard(Map<String, dynamic> entry) {
    return Container(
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
                Icons.bedtime,
                color: AppColors.primary,
                size: 20,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText.bodyMedium(
                      text: '${entry['hours']} hours of sleep',
                      fontWeight: FontWeight.w600,
                    ),
                    AppText.bodySmall(
                      text: 'Quality: ${entry['quality']}',
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => _removeSleepEntry(),
                icon: const Icon(Icons.delete, color: Colors.red, size: 16),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              AppText.bodySmall(
                text: 'Bedtime: ${entry['bedtime']}',
                color: AppColors.textSecondary,
              ),
              const SizedBox(width: 16),
              AppText.bodySmall(
                text: 'Wake time: ${entry['wakeTime']}',
                color: AppColors.textSecondary,
              ),
            ],
          ),
          if (entry['notes']?.isNotEmpty == true) ...[
            const SizedBox(height: 8),
            AppText.bodySmall(
              text: 'Notes: ${entry['notes']}',
              color: AppColors.textSecondary,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDailySummary() {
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
            text: 'Daily Summary',
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildSummaryItem('Water Intake', '${currentWaterIntake.toStringAsFixed(1)}L', '${(currentWaterIntake / dailyWaterGoal * 100).toInt()}%'),
              _buildSummaryItem('Sleep Hours', '${currentSleepHours.toStringAsFixed(1)}h', '${(currentSleepHours / dailySleepGoal * 100).toInt()}%'),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildSummaryItem('Water Entries', '${waterEntries.length}', 'times'),
              _buildSummaryItem('Sleep Quality', sleepEntry?['quality'] ?? 'N/A', 'rating'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String label, String value, String subtitle) {
    return Column(
      children: [
        AppText.titleLarge(
          text: value,
          fontWeight: FontWeight.w700,
          color: AppColors.primary,
        ),
        const SizedBox(height: 4),
        AppText.bodySmall(
          text: subtitle,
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

  void _addWaterEntry(double amount) {
    setState(() {
      waterEntries.add({
        'amount': amount,
        'time': TimeOfDay.now().format(context),
      });
      currentWaterIntake += amount;
    });
  }

  void _removeWaterEntry(Map<String, dynamic> entry) {
    setState(() {
      waterEntries.remove(entry);
      currentWaterIntake -= entry['amount'];
    });
  }

  void _navigateToScreen(String route) {
    Navigator.pushNamed(context, route);
  }

  void _removeSleepEntry() {
    setState(() {
      sleepEntry = null;
      currentSleepHours = 0.0;
    });
  }

  void _showAddWaterDialog() {
    _waterAmountController.clear();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardBackground,
        title: AppText.titleLarge(
          text: 'Add Water Intake',
          fontWeight: FontWeight.w600,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _waterAmountController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: AppColors.white),
              decoration: InputDecoration(
                labelText: 'Amount (liters)',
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
              final amount = double.tryParse(_waterAmountController.text);
              if (amount != null && amount > 0) {
                _addWaterEntry(amount);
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

  void _showAddSleepDialog() {
    _sleepHoursController.clear();
    _sleepQualityController.clear();
    _bedtimeController.clear();
    _wakeTimeController.clear();
    _notesController.clear();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardBackground,
        title: AppText.titleLarge(
          text: 'Add Sleep Data',
          fontWeight: FontWeight.w600,
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _sleepHoursController,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: AppColors.white),
                decoration: InputDecoration(
                  labelText: 'Sleep Hours',
                  labelStyle: TextStyle(color: AppColors.textSecondary),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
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
                    value: _sleepQualityController.text.isEmpty ? null : _sleepQualityController.text,
                    icon: const Icon(Icons.arrow_drop_down, color: AppColors.white),
                    dropdownColor: AppColors.cardBackground,
                    style: const TextStyle(color: AppColors.white),
                    hint: AppText.bodyMedium(
                      text: 'Select Sleep Quality',
                      color: AppColors.textSecondary,
                    ),
                    onChanged: (String? newValue) {
                      if (newValue != null) {
                        setState(() {
                          _sleepQualityController.text = newValue;
                        });
                      }
                    },
                    items: ['Poor', 'Fair', 'Good', 'Excellent']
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
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _bedtimeController,
                      style: const TextStyle(color: AppColors.white),
                      decoration: InputDecoration(
                        labelText: 'Bedtime (e.g., 10:30 PM)',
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
                      controller: _wakeTimeController,
                      style: const TextStyle(color: AppColors.white),
                      decoration: InputDecoration(
                        labelText: 'Wake Time (e.g., 6:30 AM)',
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
              final hours = double.tryParse(_sleepHoursController.text);
              if (hours != null && hours > 0 && _sleepQualityController.text.isNotEmpty) {
                setState(() {
                  sleepEntry = {
                    'hours': hours,
                    'quality': _sleepQualityController.text,
                    'bedtime': _bedtimeController.text,
                    'wakeTime': _wakeTimeController.text,
                    'notes': _notesController.text,
                  };
                  currentSleepHours = hours;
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
} 