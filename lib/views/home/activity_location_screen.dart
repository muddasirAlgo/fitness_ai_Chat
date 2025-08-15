import 'package:flutter/material.dart';
import '../../components/app_text.dart';
import '../../theme/app_colors.dart';

class ActivityLocationScreen extends StatefulWidget {
  const ActivityLocationScreen({super.key});

  @override
  State<ActivityLocationScreen> createState() => _ActivityLocationScreenState();
}

class _ActivityLocationScreenState extends State<ActivityLocationScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Form controllers
  final TextEditingController _activityNameController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _durationController = TextEditingController();
  final TextEditingController _caloriesController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  
  // Activity tracking
  String selectedActivityType = 'Walking';
  String selectedIntensity = 'Moderate';
  DateTime selectedDate = DateTime.now();
  List<Map<String, dynamic>> activities = [];
  
  // Location tracking
  double? latitude;
  double? longitude;
  String selectedLocation = '';
  
  // Quick locations
  List<Map<String, dynamic>> quickLocations = [
    {'name': 'Golden Gate Park', 'lat': 37.7694, 'lng': -122.4862},
    {'name': 'Fisherman\'s Wharf', 'lat': 37.8080, 'lng': -122.4177},
    {'name': 'Chinatown', 'lat': 37.7941, 'lng': -122.4078},
    {'name': 'Union Square', 'lat': 37.7879, 'lng': -122.4074},
    {'name': 'Alcatraz Island', 'lat': 37.8270, 'lng': -122.4230},
    {'name': 'Lombard Street', 'lat': 37.8021, 'lng': -122.4189},
  ];

  @override
  void dispose() {
    _activityNameController.dispose();
    _locationController.dispose();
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
          text: 'Activity Location',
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
                      // Quick Locations
                      _buildQuickLocations(),
                      
                      const SizedBox(height: 24),
                      
                      // Add Custom Activity
                      _buildAddCustomActivity(),
                      
                      const SizedBox(height: 24),
                      
                      // Today's Activities
                      _buildTodaysActivities(),
                      
                      const SizedBox(height: 24),
                      
                      // Activity Summary
                      _buildActivitySummary(),
                      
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
          const Icon(Icons.calendar_today, color: AppColors.white, size: 20),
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

  Widget _buildQuickLocations() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleLarge(
          text: 'Quick Locations',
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
              items: ['Walking', 'Running', 'Cycling', 'Hiking', 'Swimming', 'Gym Workout', 'Yoga', 'Other']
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
        
        // Location Grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.5,
          ),
          itemCount: quickLocations.length,
          itemBuilder: (context, index) {
            final location = quickLocations[index];
            return _buildLocationCard(location);
          },
        ),
      ],
    );
  }

  Widget _buildLocationCard(Map<String, dynamic> location) {
    return GestureDetector(
      onTap: () => _addQuickActivity(location),
      child: Container(
        padding: const EdgeInsets.all(12),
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
                  Icons.location_on,
                  color: AppColors.primary,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: AppText.titleMedium(
                    text: location['name'],
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            AppText.bodySmall(
              text: selectedActivityType,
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
                text: 'No activities added yet. Add some activities to get started!',
                color: AppColors.textSecondary,
              ),
            ),
          )
        else
          ...activities.map((activity) => _buildActivityCard(activity)).toList(),
      ],
    );
  }

  Widget _buildActivityCard(Map<String, dynamic> activity) {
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
                      text: activity['location'],
                      color: AppColors.primary,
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
          const SizedBox(height: 8),
          Row(
            children: [
              AppText.bodySmall(
                text: '${activity['duration']} • ${activity['intensity']} intensity',
                color: AppColors.textSecondary,
              ),
              const Spacer(),
              AppText.bodySmall(
                text: '${activity['calories']} kcal',
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActivitySummary() {
    if (activities.isEmpty) return const SizedBox.shrink();
    
    int totalActivities = activities.length;
    int totalDuration = 0;
    int totalCalories = 0;
    Set<String> uniqueLocations = {};
    
    for (var activity in activities) {
      totalDuration += _parseDuration(activity['duration']);
      totalCalories += (activity['calories'] as int?) ?? 0;
      uniqueLocations.add(activity['location']);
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
            text: 'Daily Activity Summary',
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildSummaryItem('Activities', '$totalActivities', 'sessions'),
              _buildSummaryItem('Duration', '${totalDuration}min', 'total'),
              _buildSummaryItem('Calories', '$totalCalories', 'burned'),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildSummaryItem('Locations', '${uniqueLocations.length}', 'visited'),
              _buildSummaryItem('Distance', '~${(totalDuration * 0.1).toStringAsFixed(1)}', 'km'),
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
      case 'walking': return Icons.directions_walk;
      case 'running': return Icons.directions_run;
      case 'cycling': return Icons.directions_bike;
      case 'hiking': return Icons.terrain;
      case 'swimming': return Icons.pool;
      case 'gym workout': return Icons.fitness_center;
      case 'yoga': return Icons.self_improvement;
      default: return Icons.fitness_center;
    }
  }

  int _parseDuration(String duration) {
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

  void _addQuickActivity(Map<String, dynamic> location) {
    _showQuickActivityDialog(location);
  }

  void _showQuickActivityDialog(Map<String, dynamic> location) {
    final durationController = TextEditingController(text: '30');
    final caloriesController = TextEditingController();
    String selectedIntensity = 'Moderate';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardBackground,
        title: AppText.titleLarge(
          text: 'Add ${selectedActivityType} at ${location['name']}',
          fontWeight: FontWeight.w600,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: durationController,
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
                      selectedIntensity = newValue;
                    }
                  },
                  items: ['Low', 'Moderate', 'High', 'Very High']
                      .map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: AppText.bodySmall(text: value),
                    );
                  }).toList(),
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
              final duration = int.tryParse(durationController.text) ?? 30;
              final calories = int.tryParse(caloriesController.text) ?? 
                  _estimateCalories(duration, selectedIntensity);
              
              setState(() {
                activities.add({
                  'name': selectedActivityType,
                  'type': selectedActivityType,
                  'location': location['name'],
                  'latitude': location['lat'],
                  'longitude': location['lng'],
                  'duration': '${duration} minutes',
                  'intensity': selectedIntensity,
                  'calories': calories,
                  'time': TimeOfDay.now().format(context),
                });
              });
              Navigator.pop(context);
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

  void _showCustomActivityDialog() {
    _activityNameController.clear();
    _locationController.clear();
    _durationController.clear();
    _caloriesController.clear();
    _notesController.clear();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardBackground,
        title: AppText.titleLarge(
          text: 'Add Custom Activity',
          fontWeight: FontWeight.w600,
        ),
        content: SingleChildScrollView(
          child: Column(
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
                controller: _locationController,
                style: const TextStyle(color: AppColors.white),
                decoration: InputDecoration(
                  labelText: 'Location',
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
                        labelText: 'Calories',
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
              if (_activityNameController.text.isNotEmpty && 
                  _locationController.text.isNotEmpty && 
                  _durationController.text.isNotEmpty) {
                setState(() {
                  activities.add({
                    'name': _activityNameController.text,
                    'type': selectedActivityType,
                    'location': _locationController.text,
                    'duration': '${_durationController.text} minutes',
                    'intensity': selectedIntensity,
                    'calories': int.tryParse(_caloriesController.text) ?? 
                        _estimateCalories(int.tryParse(_durationController.text) ?? 30, selectedIntensity),
                    'notes': _notesController.text,
                    'time': TimeOfDay.now().format(context),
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

  int _estimateCalories(int duration, String intensity) {
    final intensityMultiplier = {
      'Low': 3,
      'Moderate': 5,
      'High': 7,
      'Very High': 10,
    }[intensity] ?? 5;
    
    return duration * intensityMultiplier;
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