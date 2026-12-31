import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../core/database/app_database.dart';

class SaveMemberInput {
  const SaveMemberInput({
    required this.fullName,
    required this.phone,
    required this.joinedDate,
    this.email,
  });

  final String fullName;
  final String phone;
  final String? email;
  final DateTime joinedDate;
}

class MemberValidationException implements Exception {
  const MemberValidationException(this.message);

  final String message;

  @override
  String toString() => message;
}

class MemberRepository {
  MemberRepository(this._database, {Uuid? uuid}) : _uuid = uuid ?? const Uuid();

  final AppDatabase _database;
  final Uuid _uuid;

  Stream<List<Membership>> watchMembers(String groupId) {
    return (_database.select(_database.memberships)
          ..where((member) => member.groupId.equals(groupId))
          ..orderBy([(member) => OrderingTerm(expression: member.fullName)]))
        .watch();
  }

  Future<Membership?> getMember(String groupId, String memberId) {
    return (_database.select(_database.memberships)..where(
          (member) =>
              member.groupId.equals(groupId) & member.id.equals(memberId),
        ))
        .getSingleOrNull();
  }

  Future<Membership> createMember(String groupId, SaveMemberInput input) async {
    final values = _validated(input);
    final id = _uuid.v4();
    final operationId = _uuid.v4();
    final now = DateTime.now().toUtc();

    return _database.transaction(() async {
      final group = await _requireEditableGroup(groupId);
      _requireDraftRoster(group);
      final count = await _countMembers(groupId);
      if (count >= group.memberLimit) {
        throw const MemberValidationException(
          'This group has reached its member limit.',
        );
      }
      await _ensurePhoneAvailable(groupId, values.phone);

      await _database
          .into(_database.memberships)
          .insert(
            MembershipsCompanion.insert(
              id: id,
              groupId: groupId,
              fullName: values.fullName,
              phone: values.phone,
              email: Value(values.email),
              joinedDate: values.joinedDate,
              createdAt: now,
              updatedAt: now,
            ),
          );
      final member = await getMember(groupId, id);
      if (member == null) {
        throw StateError('The newly created member could not be read.');
      }
      await _writeAudit(
        groupId: groupId,
        memberId: id,
        action: 'member_added',
        operationId: operationId,
        now: now,
        payload: {'new': _memberPayload(member)},
      );
      return member;
    });
  }

  Future<Membership> editMember(
    String groupId,
    String memberId,
    SaveMemberInput input,
  ) async {
    final values = _validated(input);
    final operationId = _uuid.v4();

    return _database.transaction(() async {
      await _requireEditableGroup(groupId);
      final oldMember = await _requireEditableMember(groupId, memberId);
      final now = _nextUpdatedAt(oldMember.updatedAt);
      await _ensurePhoneAvailable(groupId, values.phone, excludingId: memberId);

      await (_database.update(
        _database.memberships,
      )..where((member) => member.id.equals(memberId))).write(
        MembershipsCompanion(
          fullName: Value(values.fullName),
          phone: Value(values.phone),
          email: Value(values.email),
          joinedDate: Value(values.joinedDate),
          updatedAt: Value(now),
          version: Value(oldMember.version + 1),
        ),
      );
      final updatedMember = await getMember(groupId, memberId);
      if (updatedMember == null) {
        throw StateError('The edited member could not be read.');
      }
      await _writeAudit(
        groupId: groupId,
        memberId: memberId,
        action: 'member_edited',
        operationId: operationId,
        now: now,
        payload: {
          'old': _memberPayload(oldMember),
          'new': _memberPayload(updatedMember),
        },
      );
      return updatedMember;
    });
  }

  Future<Membership> suspendMember(String groupId, String memberId) =>
      _changeStatus(groupId, memberId, 'suspended');

  Future<Membership> reactivateMember(String groupId, String memberId) =>
      _changeStatus(groupId, memberId, 'active');

  Future<Membership> removeMember(
    String groupId,
    String memberId,
    String reason,
  ) async {
    final trimmedReason = reason.trim();
    if (trimmedReason.isEmpty) {
      throw const MemberValidationException('A removal reason is required.');
    }
    final operationId = _uuid.v4();

    return _database.transaction(() async {
      final group = await _requireEditableGroup(groupId);
      _requireDraftRoster(group);
      final oldMember = await _requireEditableMember(groupId, memberId);
      final now = _nextUpdatedAt(oldMember.updatedAt);
      final removedMember = oldMember.copyWith(
        status: 'removed',
        endedAt: Value(now),
        updatedAt: now,
        version: oldMember.version + 1,
      );
      await (_database.update(
        _database.memberships,
      )..where((member) => member.id.equals(memberId))).write(
        MembershipsCompanion(
          status: const Value('removed'),
          endedAt: Value(now),
          updatedAt: Value(now),
          version: Value(oldMember.version + 1),
        ),
      );
      await _writeAudit(
        groupId: groupId,
        memberId: memberId,
        action: 'member_removed',
        operationId: operationId,
        now: now,
        payload: {
          'old': _memberPayload(oldMember),
          'new': _memberPayload(removedMember),
          'reason': trimmedReason,
        },
      );
      return removedMember;
    });
  }

  Future<Membership> _changeStatus(
    String groupId,
    String memberId,
    String newStatus,
  ) async {
    final operationId = _uuid.v4();

    return _database.transaction(() async {
      await _requireEditableGroup(groupId);
      final oldMember = await _requireEditableMember(groupId, memberId);
      final now = _nextUpdatedAt(oldMember.updatedAt);
      final expectedStatus = newStatus == 'suspended' ? 'active' : 'suspended';
      if (oldMember.status != expectedStatus) {
        throw MemberValidationException(
          newStatus == 'suspended'
              ? 'Only active members can be suspended.'
              : 'Only suspended members can be reactivated.',
        );
      }
      final updatedMember = oldMember.copyWith(
        status: newStatus,
        updatedAt: now,
        version: oldMember.version + 1,
      );
      await (_database.update(
        _database.memberships,
      )..where((member) => member.id.equals(memberId))).write(
        MembershipsCompanion(
          status: Value(newStatus),
          updatedAt: Value(now),
          version: Value(oldMember.version + 1),
        ),
      );
      await _writeAudit(
        groupId: groupId,
        memberId: memberId,
        action: newStatus == 'suspended'
            ? 'member_suspended'
            : 'member_reactivated',
        operationId: operationId,
        now: now,
        payload: {
          'old': _memberPayload(oldMember),
          'new': _memberPayload(updatedMember),
        },
      );
      return updatedMember;
    });
  }

  Future<EqubGroup> _requireEditableGroup(String groupId) async {
    final group = await (_database.select(
      _database.equbGroups,
    )..where((item) => item.id.equals(groupId))).getSingleOrNull();
    if (group == null) {
      throw const MemberValidationException('Group not found.');
    }
    if (group.status == 'completed') {
      throw const MemberValidationException('Completed groups are read-only.');
    }
    return group;
  }

  void _requireDraftRoster(EqubGroup group) {
    if (group.status != 'draft') {
      throw const MemberValidationException(
        'Members cannot be added or removed after group activation.',
      );
    }
  }

  Future<Membership> _requireEditableMember(
    String groupId,
    String memberId,
  ) async {
    final member = await getMember(groupId, memberId);
    if (member == null) {
      throw const MemberValidationException('Member not found.');
    }
    if (member.status == 'removed') {
      throw const MemberValidationException(
        'Removed members cannot be edited or reactivated.',
      );
    }
    return member;
  }

  Future<int> _countMembers(String groupId) async {
    final count = _database.memberships.id.count();
    final query = _database.selectOnly(_database.memberships)
      ..addColumns([count])
      ..where(
        _database.memberships.groupId.equals(groupId) &
            _database.memberships.status.isNotValue('removed'),
      );
    return (await query.getSingle()).read(count) ?? 0;
  }

  Future<void> _ensurePhoneAvailable(
    String groupId,
    String phone, {
    String? excludingId,
  }) async {
    final query = _database.select(_database.memberships)
      ..where(
        (member) =>
            member.groupId.equals(groupId) &
            member.phone.equals(phone) &
            member.status.isNotValue('removed'),
      );
    if (excludingId != null) {
      query.where((member) => member.id.isNotValue(excludingId));
    }
    if (await query.getSingleOrNull() != null) {
      throw const MemberValidationException(
        'A non-removed member already uses this phone number.',
      );
    }
  }

  Future<void> _writeAudit({
    required String groupId,
    required String memberId,
    required String action,
    required String operationId,
    required DateTime now,
    required Map<String, Object?> payload,
  }) async {
    await _database
        .into(_database.auditEvents)
        .insert(
          AuditEventsCompanion.insert(
            id: _uuid.v4(),
            groupId: groupId,
            actionType: action,
            entityType: 'membership',
            entityId: memberId,
            payload: jsonEncode(payload),
            operationId: operationId,
            createdAt: now,
          ),
        );
  }

  _ValidatedMember _validated(SaveMemberInput input) {
    final fullName = input.fullName.trim();
    if (fullName.length < 3 || fullName.length > 80) {
      throw const MemberValidationException(
        'Name must be between 3 and 80 characters.',
      );
    }
    final phone = normalizeEthiopianPhone(input.phone);
    if (phone == null) {
      throw const MemberValidationException(
        'Enter a valid Ethiopian mobile number.',
      );
    }
    final email = _optionalText(input.email);
    if (email != null &&
        !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      throw const MemberValidationException('Enter a valid email address.');
    }
    if (!_isValidDate(input.joinedDate)) {
      throw const MemberValidationException('Choose a valid joined date.');
    }
    return _ValidatedMember(
      fullName: fullName,
      phone: phone,
      email: email,
      joinedDate: _dateOnly(input.joinedDate),
    );
  }

  Map<String, Object?> _memberPayload(Membership member) => {
    'id': member.id,
    'groupId': member.groupId,
    'userId': member.userId,
    'fullName': member.fullName,
    'phone': member.phone,
    'email': member.email,
    'joinedDate': member.joinedDate,
    'status': member.status,
    'endedAt': member.endedAt?.toUtc().toIso8601String(),
    'createdAt': member.createdAt.toUtc().toIso8601String(),
    'updatedAt': member.updatedAt.toUtc().toIso8601String(),
    'version': member.version,
  };

  String? _optionalText(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }

  bool _isValidDate(DateTime date) =>
      date.year >= 1 &&
      date.year <= 9999 &&
      date.month >= 1 &&
      date.month <= 12 &&
      date.day >= 1 &&
      date.day <= DateTime(date.year, date.month + 1, 0).day;

  String _dateOnly(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';

  DateTime _nextUpdatedAt(DateTime previous) {
    final now = DateTime.now().toUtc();
    return now.isAfter(previous)
        ? now
        : previous.add(const Duration(microseconds: 1));
  }
}

String? normalizeEthiopianPhone(String value) {
  final phone = value.replaceAll(RegExp(r'\s+'), '');
  if (RegExp(r'^0[97]\d{8}$').hasMatch(phone)) {
    return '+251${phone.substring(1)}';
  }
  if (RegExp(r'^\+251[97]\d{8}$').hasMatch(phone)) return phone;
  return null;
}

class _ValidatedMember {
  const _ValidatedMember({
    required this.fullName,
    required this.phone,
    required this.email,
    required this.joinedDate,
  });

  final String fullName;
  final String phone;
  final String? email;
  final String joinedDate;
}
