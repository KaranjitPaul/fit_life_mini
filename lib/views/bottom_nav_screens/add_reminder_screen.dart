import 'package:fit_life_mini/controllers/reminder_controller.dart';
import 'package:fit_life_mini/models/reminder_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddReminderScreen extends StatefulWidget {
  const AddReminderScreen({super.key});

  @override
  State<AddReminderScreen> createState() => _AddReminderScreenState();
}

class _AddReminderScreenState extends State<AddReminderScreen> {
  final ReminderController reminderController = Get.find<ReminderController>();

  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController(text: 'Time to work out');

  static const List<String> _dayLabels = [
    'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun',
  ];

  // Not null when editing an existing reminder.
  ReminderModel? _editing;

  TimeOfDay _time = const TimeOfDay(hour: 7, minute: 0);

  // 1 = Monday ... 7 = Sunday. New reminders default to every day.
  final Set<int> _selectedDays = {1, 2, 3, 4, 5, 6, 7};

  bool _isSaving = false;
  bool _showDaysError = false;

  bool get _isEditing => _editing != null;

  @override
  void initState() {
    super.initState();

    final args = Get.arguments;

    if (args is ReminderModel) {
      _editing = args;

      _titleController.text = args.title;
      _time = TimeOfDay(hour: args.hour, minute: args.minute);

      _selectedDays
        ..clear()
        ..addAll(args.days);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(context: context, initialTime: _time);

    if (picked != null) {
      setState(() => _time = picked);
    }
  }

  Future<void> _save() async {
    if (_isSaving) return;

    final formOk = _formKey.currentState?.validate() == true;

    if (_selectedDays.isEmpty) {
      setState(() => _showDaysError = true);
    }

    if (!formOk || _selectedDays.isEmpty) return;

    setState(() => _isSaving = true);

    try {
      final title = _titleController.text.trim();

      // Sorted so the stored text is always "1,2,3" and never "3,1,2".
      final days = _selectedDays.toList()..sort();

      if (_isEditing) {
        await reminderController.updateReminder(
          _editing!.copyWith(
            title: title,
            hour: _time.hour,
            minute: _time.minute,
            days: days,
          ),
        );
      } else {
        await reminderController.addReminder(
          title: title,
          hour: _time.hour,
          minute: _time.minute,
          days: days,
        );
      }

      Get.back();
      Get.snackbar(
        'Saved',
        _isEditing ? 'Reminder updated' : 'Reminder added',
      );
    } catch (e) {
      Get.snackbar('Error', 'Could not save reminder');
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Reminder' : 'Add Reminder'),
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
                  hintText: 'e.g. Evening run',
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

              InkWell(
                onTap: _pickTime,
                borderRadius: BorderRadius.circular(4),
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: 'Time',
                    border: OutlineInputBorder(),
                    suffixIcon: Icon(Icons.access_time_rounded),
                  ),
                  child: Text(_time.format(context)),
                ),
              ),

              const SizedBox(height: 24),

              Text(
                'Repeat on',
                style: textTheme.titleMedium!.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 10),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: List.generate(7, (index) {
                  final day = index + 1;

                  return FilterChip(
                    label: Text(_dayLabels[index]),
                    selected: _selectedDays.contains(day),
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          _selectedDays.add(day);
                          _showDaysError = false;
                        } else {
                          _selectedDays.remove(day);
                        }
                      });
                    },
                  );
                }),
              ),

              if (_showDaysError)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    'Select at least one day',
                    style: textTheme.bodySmall!.copyWith(color: colors.error),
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
                      : Text(_isEditing ? 'Update Reminder' : 'Save Reminder'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}