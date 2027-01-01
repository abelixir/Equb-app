import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/money.dart';
import 'group_providers.dart';
import 'group_repository.dart';

class CreateGroupScreen extends ConsumerStatefulWidget {
  const CreateGroupScreen({super.key});

  @override
  ConsumerState<CreateGroupScreen> createState() => _CreateGroupScreenState();
}

class _CreateGroupScreenState extends ConsumerState<CreateGroupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _startDateKey = GlobalKey<FormFieldState<DateTime>>();
  final _firstDueDateKey = GlobalKey<FormFieldState<DateTime>>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _rulesController = TextEditingController();
  final _currencyController = TextEditingController(text: 'ETB');
  final _amountController = TextEditingController();
  final _customIntervalController = TextEditingController();
  final _memberLimitController = TextEditingController(text: '10');
  final _timeZoneController = TextEditingController(text: 'Africa/Addis_Ababa');

  late DateTime _startDate;
  late DateTime _firstDueDate;
  String _frequency = 'monthly';
  String _rotationMethod = 'manual';
  bool _isSaving = false;
  String? _saveError;

  @override
  void initState() {
    super.initState();
    final today = DateTime.now();
    _startDate = DateTime(today.year, today.month, today.day);
    _firstDueDate = _startDate;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _rulesController.dispose();
    _currencyController.dispose();
    _amountController.dispose();
    _customIntervalController.dispose();
    _memberLimitController.dispose();
    _timeZoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('Create group'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            TextFormField(
              controller: _nameController,
              enabled: !_isSaving,
              maxLength: 60,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(labelText: 'Name'),
              validator: _validateName,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _descriptionController,
              enabled: !_isSaving,
              maxLines: 2,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _rulesController,
              enabled: !_isSaving,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Rules'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _currencyController,
              enabled: !_isSaving,
              textCapitalization: TextCapitalization.characters,
              decoration: const InputDecoration(labelText: 'Currency code'),
              validator: _validateCurrencyCode,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _amountController,
              enabled: !_isSaving,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Contribution amount',
                hintText: '1000.00',
              ),
              validator: _validateAmount,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _frequency,
              decoration: const InputDecoration(
                labelText: 'Contribution frequency',
              ),
              items: const [
                DropdownMenuItem(value: 'weekly', child: Text('Weekly')),
                DropdownMenuItem(
                  value: 'biweekly',
                  child: Text('Every two weeks'),
                ),
                DropdownMenuItem(value: 'monthly', child: Text('Monthly')),
                DropdownMenuItem(value: 'custom', child: Text('Custom')),
              ],
              onChanged: _isSaving
                  ? null
                  : (value) {
                      if (value == null) return;
                      setState(() {
                        _frequency = value;
                        if (value != 'custom') {
                          _customIntervalController.clear();
                        }
                      });
                    },
            ),
            if (_frequency == 'custom') ...[
              const SizedBox(height: 12),
              TextFormField(
                controller: _customIntervalController,
                enabled: !_isSaving,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Custom interval (days)',
                ),
                validator: _validateCustomInterval,
              ),
            ],
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _rotationMethod,
              decoration: const InputDecoration(labelText: 'Rotation method'),
              items: const [
                DropdownMenuItem(value: 'manual', child: Text('Manual')),
                DropdownMenuItem(value: 'random', child: Text('Random')),
              ],
              onChanged: _isSaving
                  ? null
                  : (value) {
                      if (value != null) {
                        setState(() => _rotationMethod = value);
                      }
                    },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _memberLimitController,
              enabled: !_isSaving,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Member limit'),
              validator: _validateMemberLimit,
            ),
            const SizedBox(height: 12),
            _DateFormField(
              key: _startDateKey,
              label: 'Start date',
              initialDate: _startDate,
              enabled: !_isSaving,
              onDateSelected: (date) {
                setState(() => _startDate = date);
                _startDateKey.currentState?.didChange(date);
              },
            ),
            const SizedBox(height: 12),
            _DateFormField(
              key: _firstDueDateKey,
              label: 'First due date',
              initialDate: _firstDueDate,
              enabled: !_isSaving,
              validator: (date) {
                if (date == null) return 'Choose a first due date.';
                if (_dateOnly(date).compareTo(_dateOnly(_startDate)) < 0) {
                  return 'First due date cannot be before the start date.';
                }
                return null;
              },
              onDateSelected: (date) {
                setState(() => _firstDueDate = date);
                _firstDueDateKey.currentState?.didChange(date);
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _timeZoneController,
              enabled: !_isSaving,
              decoration: const InputDecoration(labelText: 'Time zone'),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Enter a time zone.'
                  : null,
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_saveError != null) ...[
              Text(
                _saveError!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
              const SizedBox(height: 12),
            ],
            FilledButton(
              onPressed: _isSaving ? null : _save,
              child: _isSaving
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Save group'),
            ),
          ],
        ),
      ),
    );
  }

  String? _validateName(String? value) {
    final length = value?.trim().length ?? 0;
    if (length < 3 || length > 60) {
      return 'Name must be between 3 and 60 characters.';
    }
    return null;
  }

  String? _validateCurrencyCode(String? value) {
    if (value == null || !RegExp(r'^[A-Za-z]{3}$').hasMatch(value.trim())) {
      return 'Enter a three-letter currency code.';
    }
    return null;
  }

  String? _validateAmount(String? value) {
    final amount = value == null ? null : parseMoney(value);
    if (amount == null || amount <= 0) {
      return 'Enter an amount greater than zero with up to 2 decimal places.';
    }
    return null;
  }

  String? _validateCustomInterval(String? value) {
    final days = int.tryParse(value?.trim() ?? '');
    if (days == null || days <= 0) {
      return 'Enter a custom interval greater than zero days.';
    }
    return null;
  }

  String? _validateMemberLimit(String? value) {
    final limit = int.tryParse(value?.trim() ?? '');
    if (limit == null || limit < 2 || limit > 500) {
      return 'Member limit must be between 2 and 500.';
    }
    return null;
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final amountMinor = parseMoney(_amountController.text)!;
    final customInterval = _frequency == 'custom'
        ? int.parse(_customIntervalController.text.trim())
        : null;
    setState(() {
      _isSaving = true;
      _saveError = null;
    });

    try {
      await ref
          .read(groupRepositoryProvider)
          .createGroup(
            CreateGroupInput(
              name: _nameController.text,
              description: _descriptionController.text,
              rules: _rulesController.text,
              currencyCode: _currencyController.text,
              contributionAmountMinor: amountMinor,
              contributionFrequency: _frequency,
              customIntervalDays: customInterval,
              rotationMethod: _rotationMethod,
              memberLimit: int.parse(_memberLimitController.text.trim()),
              startDate: _startDate,
              firstDueDate: _firstDueDate,
              timeZone: _timeZoneController.text,
            ),
          );
      if (mounted) context.pop();
    } on Exception catch (error) {
      if (mounted) setState(() => _saveError = 'Could not save group: $error');
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }
}

class _DateFormField extends FormField<DateTime> {
  _DateFormField({
    super.key,
    required String label,
    required DateTime initialDate,
    required bool enabled,
    required ValueChanged<DateTime> onDateSelected,
    FormFieldValidator<DateTime>? validator,
  }) : super(
         initialValue: initialDate,
         validator:
             validator ?? (date) => date == null ? 'Choose a $label.' : null,
         builder: (state) => InputDecorator(
           decoration: InputDecoration(
             labelText: label,
             errorText: state.errorText,
           ),
           child: Align(
             alignment: Alignment.centerLeft,
             child: TextButton.icon(
               onPressed: enabled
                   ? () async {
                       final selected = await showDatePicker(
                         context: state.context,
                         initialDate: state.value ?? initialDate,
                         firstDate: DateTime(1900),
                         lastDate: DateTime(2100),
                       );
                       if (selected != null) onDateSelected(selected);
                     }
                   : null,
               icon: const Icon(Icons.calendar_today_outlined),
               label: Text(_dateOnly(state.value ?? initialDate)),
             ),
           ),
         ),
       );
}

String _dateOnly(DateTime date) {
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');
  return '${date.year.toString().padLeft(4, '0')}-$month-$day';
}
