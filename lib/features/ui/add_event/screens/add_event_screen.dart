import 'package:evently2/core/widgets/custom_back_button.dart';
import 'package:evently2/l10n/app_localizations.dart';
import 'package:evently2/features/models/event.dart';
import 'package:evently2/features/models/event_type.dart';
import 'package:evently2/features/providers/events_provider.dart';
import 'package:evently2/features/ui/add_event/widgets/date_and_time_field.dart';
import 'package:evently2/features/ui/add_event/widgets/event_type_selector.dart';
import 'package:evently2/core/utils/app_validators.dart';
import 'package:evently2/core/utils/error_text.dart';
import 'package:evently2/core/widgets/custom_button.dart';
import 'package:evently2/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class AddEventScreen extends StatefulWidget {
  const AddEventScreen({super.key});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  final List<EventType> _eventTypes = EventType.getEventTypes().sublist(1);

  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  int _selectedTypeIndex = 0;
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  Event? _editedEvent;
  bool _argumentsRead = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_argumentsRead) return;
    _argumentsRead = true;

    final argument = ModalRoute.of(context)?.settings.arguments;
    if (argument is! Event) return;

    _editedEvent = argument;
    _titleController.text = argument.title;
    _descriptionController.text = argument.description;
    _selectedDate = argument.dateTime;
    _selectedTime = TimeOfDay.fromDateTime(argument.dateTime);

    final typeIndex = _eventTypes.indexWhere(
      (type) => type.name == argument.eventType,
    );

    if (typeIndex != -1) _selectedTypeIndex = typeIndex;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  bool get _isEditing => _editedEvent != null;

  Future<void> _chooseDate() async {
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      initialDate: _selectedDate ?? DateTime.now(),
    );
    if (picked == null) return;
    setState(() => _selectedDate = picked);
  }

  Future<void> _chooseTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
    );
    if (picked == null) return;
    setState(() => _selectedTime = picked);
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final events = context.read<EventsProvider>();

    if (!_formKey.currentState!.validate()) return;

    if (_selectedDate == null || _selectedTime == null) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.pleasePickDateAndTime)),
      );
      return;
    }

    final selectedType = _eventTypes[_selectedTypeIndex];
    final event = Event(
      id: _editedEvent?.id ?? '',
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      eventType: selectedType.name,
      dateTime: _combinedDateTime,
      isFavourite: _editedEvent?.isFavourite ?? false,
    );

    final success = _isEditing
        ? await events.updateEvent(event)
        : await events.addEvent(event);

    if (!mounted) return;
    if (success) {
      navigator.pop();
    } else {
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            eventsErrorText(
              l10n,
              events.errorCode ?? EventsErrorCode.couldNotSave,
            ),
          ),
        ),
      );
    }
  }

  DateTime get _combinedDateTime {
    final date = _selectedDate!;
    final time = _selectedTime!;
    return DateTime(date.year, date.month, date.day, time.hour, time.minute);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isSaving = context.watch<EventsProvider>().isLoading;

    return Scaffold(
      appBar: AppBar(
        leading: const CustomBackButton(),
        title: Text(
          _isEditing ? l10n.editEvent : l10n.addEvent,
          style: theme.textTheme.titleLarge,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                EventTypeSelector(
                  eventTypes: _eventTypes,
                  selectedIndex: _selectedTypeIndex,
                  onChanged: (index) =>
                      setState(() => _selectedTypeIndex = index),
                ),
                Text(l10n.title, style: theme.textTheme.titleMedium),
                CustomTextFormField(
                  controller: _titleController,
                  labelText: l10n.eventTitle,
                  validator: (text) =>
                      AppValidators.required(text, l10n.pleaseEnterTitle),
                ),
                Text(l10n.description, style: theme.textTheme.titleMedium),
                CustomTextFormField(
                  controller: _descriptionController,
                  maxLines: 5,
                  labelText: l10n.eventDescription,
                  validator: (text) =>
                      AppValidators.required(text, l10n.pleaseEnterDescription),
                ),
                DateAndTimeField(
                  onTap: _chooseDate,
                  icon: Icons.calendar_month_outlined,
                  label: l10n.eventDate,
                  chooseText: _selectedDate == null
                      ? l10n.chooseDate
                      : DateFormat('yMd').format(_selectedDate!),
                ),
                DateAndTimeField(
                  onTap: _chooseTime,
                  icon: Icons.access_time,
                  label: l10n.eventTime,
                  chooseText: _selectedTime == null
                      ? l10n.chooseTime
                      : _selectedTime!.format(context),
                ),
                CustomButton(
                  onPressed: isSaving ? null : _save,
                  label: isSaving
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          _isEditing ? l10n.updateEvent : l10n.addEvent,
                          style: theme.textTheme.labelMedium!.copyWith(
                            color: theme.colorScheme.onPrimary,
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
