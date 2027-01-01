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

class ContributionPeriods extends Table {
  @override
  String get tableName => 'contribution_periods';

  TextColumn get id => text()();
  TextColumn get groupId =>
      text().references(EqubGroups, #id, onDelete: KeyAction.restrict)();
  IntColumn get sequenceNumber => integer()();
  TextColumn get dueDate => text()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {groupId, sequenceNumber},
  ];

  @override
  List<String> get customConstraints => [
    'CHECK (sequence_number >= 1)',
    "CHECK (date(due_date) IS NOT NULL AND date(due_date) = due_date)",
  ];
}

class Obligations extends Table {
  @override
  String get tableName => 'obligations';

  TextColumn get id => text()();
  TextColumn get groupId =>
      text().references(EqubGroups, #id, onDelete: KeyAction.restrict)();
  TextColumn get periodId => text().references(
    ContributionPeriods,
    #id,
    onDelete: KeyAction.restrict,
  )();
  TextColumn get memberId =>
      text().references(Memberships, #id, onDelete: KeyAction.restrict)();
  IntColumn get expectedAmountMinor => integer()();
  IntColumn get createdAt => integer().map(const UtcDateTimeConverter())();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {periodId, memberId},
  ];

  @override
  List<String> get customConstraints => ['CHECK (expected_amount_minor > 0)'];
}

class PaymentEntries extends Table {
  @override
  String get tableName => 'payment_entries';

  TextColumn get id => text()();
  TextColumn get groupId =>
      text().references(EqubGroups, #id, onDelete: KeyAction.restrict)();
  TextColumn get obligationId =>
      text().references(Obligations, #id, onDelete: KeyAction.restrict)();
  IntColumn get amountMinor => integer()();
  TextColumn get paymentDate => text()();
  TextColumn get method => text()();
  TextColumn get reference => text().nullable()();
  TextColumn get note => text().nullable()();
  TextColumn get operationId => text().unique()();
  IntColumn get recordedAt => integer().map(const UtcDateTimeConverter())();
  TextColumn get recordedBy => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'CHECK (amount_minor > 0)',
    "CHECK (date(payment_date) IS NOT NULL AND date(payment_date) = payment_date)",
    "CHECK (method IN ('cash', 'bank_transfer', 'mobile_money', 'other'))",
  ];
}

class PaymentReversals extends Table {
  @override
  String get tableName => 'payment_reversals';

  TextColumn get id => text()();
  TextColumn get groupId =>
      text().references(EqubGroups, #id, onDelete: KeyAction.restrict)();
  TextColumn get paymentEntryId => text().unique().references(
    PaymentEntries,
    #id,
    onDelete: KeyAction.restrict,
  )();
  TextColumn get reason => text()();
  TextColumn get operationId => text().unique()();
  IntColumn get recordedAt => integer().map(const UtcDateTimeConverter())();
  TextColumn get recordedBy => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => ['CHECK (length(trim(reason)) > 0)'];
}

class PayoutAssignments extends Table {
  @override
  String get tableName => 'payout_assignments';

  TextColumn get groupId =>
      text().references(EqubGroups, #id, onDelete: KeyAction.restrict)();
  TextColumn get periodId => text().references(
    ContributionPeriods,
    #id,
    onDelete: KeyAction.restrict,
  )();
  TextColumn get memberId =>
      text().references(Memberships, #id, onDelete: KeyAction.restrict)();
  IntColumn get sequenceNumber => integer()();
  IntColumn get confirmedAt => integer().map(const UtcDateTimeConverter())();

  @override
  Set<Column> get primaryKey => {groupId, periodId};

  @override
  List<Set<Column>> get uniqueKeys => [
    {groupId, memberId},
    {groupId, sequenceNumber},
  ];

  @override
  List<String> get customConstraints => ['CHECK (sequence_number >= 1)'];
}

class Payouts extends Table {
  @override
  String get tableName => 'payouts';

  TextColumn get id => text()();
  TextColumn get groupId =>
      text().references(EqubGroups, #id, onDelete: KeyAction.restrict)();
  TextColumn get periodId => text().references(
    ContributionPeriods,
    #id,
    onDelete: KeyAction.restrict,
  )();
  TextColumn get memberId =>
      text().references(Memberships, #id, onDelete: KeyAction.restrict)();
  IntColumn get amountMinor => integer()();
  TextColumn get payoutDate => text()();
  TextColumn get method => text()();
  TextColumn get reference => text().nullable()();
  TextColumn get note => text().nullable()();
  TextColumn get operationId => text().unique()();
  IntColumn get recordedAt => integer().map(const UtcDateTimeConverter())();
  TextColumn get recordedBy => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {groupId, periodId},
    {groupId, memberId},
  ];

  @override
  List<String> get customConstraints => [
    'CHECK (amount_minor > 0)',
    "CHECK (date(payout_date) IS NOT NULL AND date(payout_date) = payout_date)",
    "CHECK (method IN ('cash', 'bank_transfer', 'mobile_money', 'other'))",
  ];
}

@DriftDatabase(
  tables: [
    EqubGroups,
    AuditEvents,
    Memberships,
    ContributionPeriods,
    Obligations,
    PaymentEntries,
    PaymentReversals,
    PayoutAssignments,
    Payouts,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'equb_app'));

  @override
  int get schemaVersion => 5;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) async {
      await migrator.createAll();
      await _createMembershipPhoneIndex();
      await _createAppendOnlyTriggers();
      await _createPayoutTriggers();
      await _createEffectivePaymentTotalsView();
      await _createPaymentReversalTriggers();
    },
    onUpgrade: (migrator, from, to) async {
      if (from < 2) {
        await migrator.createTable(memberships);
        await _createMembershipPhoneIndex();
      }
      if (from < 3) {
        await migrator.createTable(contributionPeriods);
        await migrator.createTable(obligations);
        await migrator.createTable(paymentEntries);
        await _createAppendOnlyTriggers();
      }
      if (from < 4) {
        await migrator.createTable(payoutAssignments);
        await migrator.createTable(payouts);
        await _createPayoutTriggers();
      }
      if (from < 5) {
        await migrator.createTable(paymentReversals);
        await _createEffectivePaymentTotalsView();
        await _createPaymentReversalTriggers();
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

  Future<void> _createAppendOnlyTriggers() async {
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS audit_events_no_update
      BEFORE UPDATE ON audit_events
      BEGIN
        SELECT RAISE(ABORT, 'audit_events is append-only');
      END
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS audit_events_no_delete
      BEFORE DELETE ON audit_events
      BEGIN
        SELECT RAISE(ABORT, 'audit_events is append-only');
      END
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS payment_entries_no_update
      BEFORE UPDATE ON payment_entries
      BEGIN
        SELECT RAISE(ABORT, 'payment_entries is append-only');
      END
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS payment_entries_no_delete
      BEFORE DELETE ON payment_entries
      BEGIN
        SELECT RAISE(ABORT, 'payment_entries is append-only');
      END
    ''');
  }

  Future<void> _createPayoutTriggers() async {
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS payout_assignments_no_update
      BEFORE UPDATE ON payout_assignments
      BEGIN
        SELECT RAISE(ABORT, 'payout assignments are locked');
      END
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS payout_assignments_no_delete
      BEFORE DELETE ON payout_assignments
      BEGIN
        SELECT RAISE(ABORT, 'payout assignments are locked');
      END
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS payouts_no_update
      BEFORE UPDATE ON payouts
      BEGIN
        SELECT RAISE(ABORT, 'payouts are append-only');
      END
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS payouts_no_delete
      BEFORE DELETE ON payouts
      BEGIN
        SELECT RAISE(ABORT, 'payouts are append-only');
      END
    ''');
  }

  Future<void> _createEffectivePaymentTotalsView() => customStatement('''
    CREATE VIEW IF NOT EXISTS effective_payment_totals AS
    SELECT
      payment.group_id,
      payment.obligation_id,
      SUM(payment.amount_minor) AS paid_amount_minor
    FROM payment_entries AS payment
    LEFT JOIN payment_reversals AS reversal
      ON reversal.payment_entry_id = payment.id
    WHERE reversal.id IS NULL
    GROUP BY payment.group_id, payment.obligation_id
  ''');

  Future<void> _createPaymentReversalTriggers() async {
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS payment_reversals_no_update
      BEFORE UPDATE ON payment_reversals
      BEGIN
        SELECT RAISE(ABORT, 'payment reversals are append-only');
      END
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS payment_reversals_no_delete
      BEFORE DELETE ON payment_reversals
      BEGIN
        SELECT RAISE(ABORT, 'payment reversals are append-only');
      END
    ''');
  }
}
