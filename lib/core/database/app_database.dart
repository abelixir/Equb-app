import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

class UtcDateTimeConverter extends TypeConverter<DateTime, int> {
  const UtcDateTimeConverter();

  @override
  DateTime fromSql(int fromDb) =>
      DateTime.fromMillisecondsSinceEpoch(fromDb, isUtc: true);

  @override
  int toSql(DateTime value) => value.toUtc().millisecondsSinceEpoch;
}

class EqubGroups extends Table {
  @override
  String get tableName => 'groups';

  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
  TextColumn get rules => text().nullable()();
  TextColumn get currencyCode => text().withDefault(const Constant('ETB'))();
  IntColumn get contributionAmountMinor => integer()();
  TextColumn get contributionFrequency => text()();
  IntColumn get customIntervalDays => integer().nullable()();
  TextColumn get payoutFrequency => text()();
  TextColumn get rotationMethod => text()();
  IntColumn get memberLimit => integer()();
  TextColumn get startDate => text()();
  TextColumn get firstDueDate => text()();
  TextColumn get timeZone =>
      text().withDefault(const Constant('Africa/Addis_Ababa'))();
  TextColumn get status => text().withDefault(const Constant('draft'))();
  TextColumn get createdBy => text().nullable()();
  IntColumn get createdAt => integer().map(const UtcDateTimeConverter())();
  IntColumn get updatedAt => integer().map(const UtcDateTimeConverter())();
  IntColumn get version => integer().withDefault(const Constant(1))();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'CHECK (length(trim(name)) BETWEEN 3 AND 60)',
    'CHECK (contribution_amount_minor > 0)',
    "CHECK (contribution_frequency IN ('weekly', 'biweekly', 'monthly', 'custom'))",
    "CHECK (payout_frequency IN ('weekly', 'biweekly', 'monthly', 'custom'))",
    'CHECK (payout_frequency = contribution_frequency)',
    "CHECK ((contribution_frequency = 'custom' AND custom_interval_days IS NOT NULL AND custom_interval_days > 0) OR (contribution_frequency <> 'custom' AND custom_interval_days IS NULL))",
    "CHECK (rotation_method IN ('manual', 'random'))",
    'CHECK (member_limit BETWEEN 2 AND 500)',
    "CHECK (date(start_date) IS NOT NULL AND date(start_date) = start_date)",
    "CHECK (date(first_due_date) IS NOT NULL AND date(first_due_date) = first_due_date)",
    'CHECK (first_due_date >= start_date)',
    "CHECK (status IN ('draft', 'active', 'paused', 'completed'))",
    'CHECK (version >= 1)',
  ];
}

class AuditEvents extends Table {
  @override
  String get tableName => 'audit_events';

  TextColumn get id => text()();
  TextColumn get groupId =>
      text().references(EqubGroups, #id, onDelete: KeyAction.restrict)();
  TextColumn get actionType => text()();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get payload => text()();
  TextColumn get operationId => text()();
  IntColumn get createdAt => integer().map(const UtcDateTimeConverter())();

  @override
  Set<Column> get primaryKey => {id};
}

class Memberships extends Table {
  @override
  String get tableName => 'memberships';

  TextColumn get id => text()();
  TextColumn get groupId =>
      text().references(EqubGroups, #id, onDelete: KeyAction.restrict)();
  TextColumn get userId => text().nullable()();
  TextColumn get fullName => text()();
  TextColumn get phone => text()();
  TextColumn get email => text().nullable()();
  TextColumn get joinedDate => text()();
  TextColumn get status => text().withDefault(const Constant('active'))();
  IntColumn get endedAt =>
      integer().map(const UtcDateTimeConverter()).nullable()();
  IntColumn get createdAt => integer().map(const UtcDateTimeConverter())();
  IntColumn get updatedAt => integer().map(const UtcDateTimeConverter())();
  IntColumn get version => integer().withDefault(const Constant(1))();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'CHECK (length(trim(full_name)) BETWEEN 3 AND 80)',
    "CHECK (status IN ('active', 'suspended', 'removed'))",
    "CHECK (date(joined_date) IS NOT NULL AND date(joined_date) = joined_date)",
    'CHECK (version >= 1)',
    "CHECK ((status = 'removed' AND ended_at IS NOT NULL) OR (status <> 'removed' AND ended_at IS NULL))",
  ];
}

@DriftDatabase(tables: [EqubGroups, AuditEvents, Memberships])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'equb_app'));

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) async {
      await migrator.createAll();
      await _createMembershipPhoneIndex();
      await customStatement('''
        CREATE TRIGGER audit_events_no_update
        BEFORE UPDATE ON audit_events
        BEGIN
          SELECT RAISE(ABORT, 'audit_events is append-only');
        END
      ''');
      await customStatement('''
        CREATE TRIGGER audit_events_no_delete
        BEFORE DELETE ON audit_events
        BEGIN
          SELECT RAISE(ABORT, 'audit_events is append-only');
        END
      ''');
    },
    onUpgrade: (migrator, from, to) async {
      if (from < 2) {
        await migrator.createTable(memberships);
        await _createMembershipPhoneIndex();
      }
    },
    beforeOpen: (_) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  Future<void> _createMembershipPhoneIndex() => customStatement('''
    CREATE UNIQUE INDEX memberships_group_phone_active_unique
    ON memberships (group_id, phone)
    WHERE status <> 'removed'
  ''');
}
