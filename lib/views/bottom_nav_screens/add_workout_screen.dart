import 'package:fit_life_mini/controllers/workout_controller.dart';
import 'package:fit_life_mini/models/workout_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class AddWorkoutScreen extends StatefulWidget {
  const AddWorkoutScreen({super.key});

  @override
  State<AddWorkoutScreen> createState() => _AddWorkoutScreenState();
}

class _AddWorkoutScreenState extends State<AddWorkoutScreen> {
  final WorkoutController workoutController = Get.find<WorkoutController>();

  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _durationController = TextEditingController();
  final _caloriesController = TextEditingController();

  static const List<String> workoutTypes = [
    'Cardio',
    'Strength',
    'Yoga',
    'HIIT',
    'Cycling',
    'Walking',
    'Other',
  ];

  // Not null when we are editing an existing workout.
  WorkoutModel? _editing;

  String _selectedType = workoutTypes.first;
  DateTime _selectedDate = DateTime.now();
  bool _isSaving = false;

  bool get _isEditing => _editing != null;

  @override
  void initState() {
    super.initState();

    final args = Get.arguments;

    if (args is WorkoutModel) {
      _editing = args;

      _titleController.text = args.title;
      _durationController.text = args.duration.toString();
      _caloriesController.text = args.calories.toString();
      _selectedType = workoutTypes.contains(args.type) ? args.type : 'Other';
      _selectedDate = args.date;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _durationController.dispose();
    _caloriesController.dispose();
    super.dispose();
  }

  String _formatDate(DateTime d) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }

  Future<void> _pickDate() async {
    final firstDate = DateTime(2020);
    final lastDate = DateTime.now();

    // Keep the initial date inside the allowed range.
    var initial = _selectedDate;
    if (initial.isBefore(firstDate)) initial = firstDate;
    if (initial.isAfter(lastDate)) initial = lastDate;

    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: firstDate,
      lastDate: lastDate,
    );

    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _save() async {
    if (_isSaving || _formKey.currentState?.validate() != true) return;

    setState(() => _isSaving = true);

    try {
      // Keep the picked day. When adding, use the current time; when
      // editing, keep the workout's original time so its order is stable.
      final time = _isEditing ? _editing!.date : DateTime.now();

      final date = DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day,
        time.hour,
        time.minute,
        time.second,
      );

      final title = _titleController.text.trim();
      final duration = int.parse(_durationController.text);
      final calories = int.parse(_caloriesController.text);

      if (_isEditing) {
        await workoutController.updateWorkout(
          id: _editing!.id!,
          title: title,
          type: _selectedType,
          duration: duration,
          calories: calories,
          date: date,
        );
      } else {
        await workoutController.addWorkout(
          title: title,
          type: _selectedType,
          duration: duration,
          calories: calories,
          date: date,
        );
      }

      Get.back();
      Get.snackbar(
        'Saved',
        _isEditing ? 'Workout updated successfully' : 'Workout added successfully',
      );
    } catch (e) {
      Get.snackbar('Error', 'Could not save workout');
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Workout' : 'Add Workout'),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              TextFormField(
                controller: _titleController,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  hintText: 'e.g. Morning Run',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a title';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                initialValue: _selectedType,
                decoration: const InputDecoration(
                  labelText: 'Type',
                  border: OutlineInputBorder(),
                ),
                items: workoutTypes
                    .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                    .toList(),
                onChanged: (value) {
                  if (value != null) setState(() => _selectedType = value);
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _durationController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  labelText: 'Duration (minutes)',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final n = int.tryParse(value ?? '');
                  if (n == null || n <= 0) return 'Enter a valid duration';
                  if (n > 600) return 'Duration seems too long';
                  return null;
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _caloriesController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  labelText: 'Calories burned (kcal)',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final n = int.tryParse(value ?? '');
                  if (n == null || n <= 0) return 'Enter valid calories';
                  if (n > 5000) return 'Calories seem too high';
                  return null;
                },
              ),

              const SizedBox(height: 16),

              InkWell(
                onTap: _pickDate,
                borderRadius: BorderRadius.circular(4),
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: 'Date',
                    border: OutlineInputBorder(),
                    suffixIcon: Icon(Icons.calendar_today_outlined),
                  ),
                  child: Text(_formatDate(_selectedDate)),
                ),
              ),

              const SizedBox(height: 28),

              SizedBox(
                height: 52,
                child: FilledButton(
                  onPressed: _isSaving ? null : _save,
                  child: _isSaving
                      ? const SizedBox(
                          height: 22,
                          width: 22,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(_isEditing ? 'Update Workout' : 'Save Workout'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}