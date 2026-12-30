import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../core/database/app_database.dart';

const contributionFrequencies = ['weekly', 'biweekly', 'monthly', 'custom'];
const rotationMethods = ['manual', 'random'];

class CreateGroupInput {
  const CreateGroupInput({
    required this.name,
    required this.contributionAmountMinor,
    required this.contributionFrequency,
    required this.customIntervalDays,
    required this.rotationMethod,
    required this.memberLimit,
    required this.startDate,
    required this.firstDueDate,
    this.description,
    this.rules,
    this.currencyCode = 'ETB',
    this.timeZone = 'Africa/Addis_Ababa',
  });

  final String name;
  final String? description;
  final String? rules;
  final String currencyCode;
  final int contributionAmountMinor;
  final String contributionFrequency;
  final int? customIntervalDays;
  final String rotationMethod;
  final int memberLimit;
  final DateTime startDate;
  final DateTime firstDueDate;
  final String timeZone;
}

class GroupValidationException implements Exception {
  const GroupValidationException(this.message);

  final String message;

  @override
  String toString() => message;
}

class GroupRepository {
  GroupRepository(this._database, {Uuid? uuid}) : _uuid = uuid ?? const Uuid();

  final AppDatabase _database;
  final Uuid _uuid;

  Stream<List<EqubGroup>> watchGroups() {
    return (_database.select(
      _database.equbGroups,
    )..orderBy([(group) => OrderingTerm.desc(group.createdAt)])).watch();
  }

  Future<EqubGroup?> getGroup(String id) {
    return (_database.select(
      _database.equbGroups,
    )..where((group) => group.id.equals(id))).getSingleOrNull();
  }

  Future<EqubGroup> createGroup(CreateGroupInput input) async {
    _validate(input);
    final id = _uuid.v4();
    final operationId = _uuid.v4();
    final now = DateTime.now().toUtc();
    final name = input.name.trim();
    final currencyCode = input.currencyCode.trim().toUpperCase();
    final timeZone = input.timeZone.trim();
    final description = _optionalText(input.description);
    final rules = _optionalText(input.rules);

    return _database.transaction(() async {
      await _database
          .into(_database.equbGroups)
          .insert(
            EqubGroupsCompanion.insert(
              id: id,
              name: name,
              description: Value(description),
              rules: Value(rules),
              currencyCode: Value(currencyCode),
              contributionAmountMinor: input.contributionAmountMinor,
              contributionFrequency: input.contributionFrequency,
              customIntervalDays: Value(input.customIntervalDays),
              payoutFrequency: input.contributionFrequency,
              rotationMethod: input.rotationMethod,
              memberLimit: input.memberLimit,
              startDate: _dateOnly(input.startDate),
              firstDueDate: _dateOnly(input.firstDueDate),
              timeZone: Value(timeZone),
              createdBy: const Value(null),
              createdAt: now,
              updatedAt: now,
            ),
          );
      final group = await getGroup(id);
      if (group == null) {
        throw StateError('The newly created group could not be read.');
      }

      await _database
          .into(_database.auditEvents)
          .insert(
            AuditEventsCompanion.insert(
              id: _uuid.v4(),
              groupId: id,
              actionType: 'group_created',
              entityType: 'group',
              entityId: id,
              payload: jsonEncode(_groupPayload(group)),
              operationId: operationId,
              createdAt: now,
            ),
          );
      return group;
    });
  }

  void _validate(CreateGroupInput input) {
    final name = input.name.trim();
    if (name.length < 3 || name.length > 60) {
      throw const GroupValidationException(
        'Name must be between 3 and 60 characters.',
      );
    }
    if (input.contributionAmountMinor <= 0) {
      throw const GroupValidationException(
        'Contribution amount must be greater than zero.',
      );
    }
    if (!contributionFrequencies.contains(input.contributionFrequency)) {
      throw const GroupValidationException(
        'Choose a valid contribution frequency.',
      );
    }
    final isCustom = input.contributionFrequency == 'custom';
    if (isCustom &&
        (input.customIntervalDays == null || input.customIntervalDays! <= 0)) {
      throw const GroupValidationException(
        'A custom interval must be greater than zero days.',
      );
    }
    if (!isCustom && input.customIntervalDays != null) {
      throw const GroupValidationException(
        'A custom interval is only valid for a custom frequency.',
      );
    }
    if (!rotationMethods.contains(input.rotationMethod)) {
      throw const GroupValidationException('Choose a valid rotation method.');
    }
    if (input.memberLimit < 2 || input.memberLimit > 500) {
      throw const GroupValidationException(
        'Member limit must be between 2 and 500.',
      );
    }
    if (!_isValidCalendarDate(input.startDate) ||
        !_isValidCalendarDate(input.firstDueDate)) {
      throw const GroupValidationException('Choose valid calendar dates.');
    }
    if (_dateOnly(input.firstDueDate).compareTo(_dateOnly(input.startDate)) <
        0) {
      throw const GroupValidationException(
        'First due date cannot be before the start date.',
      );
    }
    if (!RegExp(r'^[A-Za-z]{3}$').hasMatch(input.currencyCode.trim())) {
      throw const GroupValidationException(
        'Currency code must be a three-letter code.',
      );
    }
    if (input.timeZone.trim().isEmpty) {
      throw const GroupValidationException('Time zone is required.');
    }
  }

  bool _isValidCalendarDate(DateTime date) {
    return date.year >= 1 &&
        date.year <= 9999 &&
        date.month >= 1 &&
        date.month <= 12 &&
        date.day >= 1 &&
        date.day <= DateTime(date.year, date.month + 1, 0).day;
  }

  String _dateOnly(DateTime date) {
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '${date.year.toString().padLeft(4, '0')}-$month-$day';
  }

  String? _optionalText(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }

  Map<String, Object?> _groupPayload(EqubGroup group) => {
    'id': group.id,
    'name': group.name,
    'description': group.description,
    'rules': group.rules,
    'currencyCode': group.currencyCode,
    'contributionAmountMinor': group.contributionAmountMinor,
    'contributionFrequency': group.contributionFrequency,
    'customIntervalDays': group.customIntervalDays,
    'payoutFrequency': group.payoutFrequency,
    'rotationMethod': group.rotationMethod,
    'memberLimit': group.memberLimit,
    'startDate': group.startDate,
    'firstDueDate': group.firstDueDate,
    'timeZone': group.timeZone,
    'status': group.status,
    'createdBy': group.createdBy,
    'createdAt': group.createdAt.toUtc().toIso8601String(),
    'updatedAt': group.updatedAt.toUtc().toIso8601String(),
    'version': group.version,
  };
}
