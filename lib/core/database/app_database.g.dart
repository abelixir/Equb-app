// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $EqubGroupsTable extends EqubGroups
    with TableInfo<$EqubGroupsTable, EqubGroup> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EqubGroupsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rulesMeta = const VerificationMeta('rules');
  @override
  late final GeneratedColumn<String> rules = GeneratedColumn<String>(
    'rules',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ETB'),
  );
  static const VerificationMeta _contributionAmountMinorMeta =
      const VerificationMeta('contributionAmountMinor');
  @override
  late final GeneratedColumn<int> contributionAmountMinor =
      GeneratedColumn<int>(
        'contribution_amount_minor',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _contributionFrequencyMeta =
      const VerificationMeta('contributionFrequency');
  @override
  late final GeneratedColumn<String> contributionFrequency =
      GeneratedColumn<String>(
        'contribution_frequency',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _customIntervalDaysMeta =
      const VerificationMeta('customIntervalDays');
  @override
  late final GeneratedColumn<int> customIntervalDays = GeneratedColumn<int>(
    'custom_interval_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _payoutFrequencyMeta = const VerificationMeta(
    'payoutFrequency',
  );
  @override
  late final GeneratedColumn<String> payoutFrequency = GeneratedColumn<String>(
    'payout_frequency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rotationMethodMeta = const VerificationMeta(
    'rotationMethod',
  );
  @override
  late final GeneratedColumn<String> rotationMethod = GeneratedColumn<String>(
    'rotation_method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _memberLimitMeta = const VerificationMeta(
    'memberLimit',
  );
  @override
  late final GeneratedColumn<int> memberLimit = GeneratedColumn<int>(
    'member_limit',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<String> startDate = GeneratedColumn<String>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _firstDueDateMeta = const VerificationMeta(
    'firstDueDate',
  );
  @override
  late final GeneratedColumn<String> firstDueDate = GeneratedColumn<String>(
    'first_due_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timeZoneMeta = const VerificationMeta(
    'timeZone',
  );
  @override
  late final GeneratedColumn<String> timeZone = GeneratedColumn<String>(
    'time_zone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Africa/Addis_Ababa'),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('draft'),
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> createdAt =
      GeneratedColumn<int>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($EqubGroupsTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> updatedAt =
      GeneratedColumn<int>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($EqubGroupsTable.$converterupdatedAt);
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    description,
    rules,
    currencyCode,
    contributionAmountMinor,
    contributionFrequency,
    customIntervalDays,
    payoutFrequency,
    rotationMethod,
    memberLimit,
    startDate,
    firstDueDate,
    timeZone,
    status,
    createdBy,
    createdAt,
    updatedAt,
    version,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'groups';
  @override
  VerificationContext validateIntegrity(
    Insertable<EqubGroup> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('rules')) {
      context.handle(
        _rulesMeta,
        rules.isAcceptableOrUnknown(data['rules']!, _rulesMeta),
      );
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    }
    if (data.containsKey('contribution_amount_minor')) {
      context.handle(
        _contributionAmountMinorMeta,
        contributionAmountMinor.isAcceptableOrUnknown(
          data['contribution_amount_minor']!,
          _contributionAmountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contributionAmountMinorMeta);
    }
    if (data.containsKey('contribution_frequency')) {
      context.handle(
        _contributionFrequencyMeta,
        contributionFrequency.isAcceptableOrUnknown(
          data['contribution_frequency']!,
          _contributionFrequencyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contributionFrequencyMeta);
    }
    if (data.containsKey('custom_interval_days')) {
      context.handle(
        _customIntervalDaysMeta,
        customIntervalDays.isAcceptableOrUnknown(
          data['custom_interval_days']!,
          _customIntervalDaysMeta,
        ),
      );
    }
    if (data.containsKey('payout_frequency')) {
      context.handle(
        _payoutFrequencyMeta,
        payoutFrequency.isAcceptableOrUnknown(
          data['payout_frequency']!,
          _payoutFrequencyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payoutFrequencyMeta);
    }
    if (data.containsKey('rotation_method')) {
      context.handle(
        _rotationMethodMeta,
        rotationMethod.isAcceptableOrUnknown(
          data['rotation_method']!,
          _rotationMethodMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_rotationMethodMeta);
    }
    if (data.containsKey('member_limit')) {
      context.handle(
        _memberLimitMeta,
        memberLimit.isAcceptableOrUnknown(
          data['member_limit']!,
          _memberLimitMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_memberLimitMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('first_due_date')) {
      context.handle(
        _firstDueDateMeta,
        firstDueDate.isAcceptableOrUnknown(
          data['first_due_date']!,
          _firstDueDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_firstDueDateMeta);
    }
    if (data.containsKey('time_zone')) {
      context.handle(
        _timeZoneMeta,
        timeZone.isAcceptableOrUnknown(data['time_zone']!, _timeZoneMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EqubGroup map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EqubGroup(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      rules: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rules'],
      ),
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      contributionAmountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}contribution_amount_minor'],
      )!,
      contributionFrequency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contribution_frequency'],
      )!,
      customIntervalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}custom_interval_days'],
      ),
      payoutFrequency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payout_frequency'],
      )!,
      rotationMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rotation_method'],
      )!,
      memberLimit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}member_limit'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_date'],
      )!,
      firstDueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}first_due_date'],
      )!,
      timeZone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}time_zone'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: $EqubGroupsTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $EqubGroupsTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
    );
  }

  @override
  $EqubGroupsTable createAlias(String alias) {
    return $EqubGroupsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $convertercreatedAt =
      const UtcDateTimeConverter();
  static TypeConverter<DateTime, int> $converterupdatedAt =
      const UtcDateTimeConverter();
}

class EqubGroup extends DataClass implements Insertable<EqubGroup> {
  final String id;
  final String name;
  final String? description;
  final String? rules;
  final String currencyCode;
  final int contributionAmountMinor;
  final String contributionFrequency;
  final int? customIntervalDays;
  final String payoutFrequency;
  final String rotationMethod;
  final int memberLimit;
  final String startDate;
  final String firstDueDate;
  final String timeZone;
  final String status;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int version;
  const EqubGroup({
    required this.id,
    required this.name,
    this.description,
    this.rules,
    required this.currencyCode,
    required this.contributionAmountMinor,
    required this.contributionFrequency,
    this.customIntervalDays,
    required this.payoutFrequency,
    required this.rotationMethod,
    required this.memberLimit,
    required this.startDate,
    required this.firstDueDate,
    required this.timeZone,
    required this.status,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    required this.version,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || rules != null) {
      map['rules'] = Variable<String>(rules);
    }
    map['currency_code'] = Variable<String>(currencyCode);
    map['contribution_amount_minor'] = Variable<int>(contributionAmountMinor);
    map['contribution_frequency'] = Variable<String>(contributionFrequency);
    if (!nullToAbsent || customIntervalDays != null) {
      map['custom_interval_days'] = Variable<int>(customIntervalDays);
    }
    map['payout_frequency'] = Variable<String>(payoutFrequency);
    map['rotation_method'] = Variable<String>(rotationMethod);
    map['member_limit'] = Variable<int>(memberLimit);
    map['start_date'] = Variable<String>(startDate);
    map['first_due_date'] = Variable<String>(firstDueDate);
    map['time_zone'] = Variable<String>(timeZone);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    {
      map['created_at'] = Variable<int>(
        $EqubGroupsTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<int>(
        $EqubGroupsTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    map['version'] = Variable<int>(version);
    return map;
  }

  EqubGroupsCompanion toCompanion(bool nullToAbsent) {
    return EqubGroupsCompanion(
      id: Value(id),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      rules: rules == null && nullToAbsent
          ? const Value.absent()
          : Value(rules),
      currencyCode: Value(currencyCode),
      contributionAmountMinor: Value(contributionAmountMinor),
      contributionFrequency: Value(contributionFrequency),
      customIntervalDays: customIntervalDays == null && nullToAbsent
          ? const Value.absent()
          : Value(customIntervalDays),
      payoutFrequency: Value(payoutFrequency),
      rotationMethod: Value(rotationMethod),
      memberLimit: Value(memberLimit),
      startDate: Value(startDate),
      firstDueDate: Value(firstDueDate),
      timeZone: Value(timeZone),
      status: Value(status),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      version: Value(version),
    );
  }

  factory EqubGroup.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EqubGroup(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      rules: serializer.fromJson<String?>(json['rules']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      contributionAmountMinor: serializer.fromJson<int>(
        json['contributionAmountMinor'],
      ),
      contributionFrequency: serializer.fromJson<String>(
        json['contributionFrequency'],
      ),
      customIntervalDays: serializer.fromJson<int?>(json['customIntervalDays']),
      payoutFrequency: serializer.fromJson<String>(json['payoutFrequency']),
      rotationMethod: serializer.fromJson<String>(json['rotationMethod']),
      memberLimit: serializer.fromJson<int>(json['memberLimit']),
      startDate: serializer.fromJson<String>(json['startDate']),
      firstDueDate: serializer.fromJson<String>(json['firstDueDate']),
      timeZone: serializer.fromJson<String>(json['timeZone']),
      status: serializer.fromJson<String>(json['status']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      version: serializer.fromJson<int>(json['version']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'rules': serializer.toJson<String?>(rules),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'contributionAmountMinor': serializer.toJson<int>(
        contributionAmountMinor,
      ),
      'contributionFrequency': serializer.toJson<String>(contributionFrequency),
      'customIntervalDays': serializer.toJson<int?>(customIntervalDays),
      'payoutFrequency': serializer.toJson<String>(payoutFrequency),
      'rotationMethod': serializer.toJson<String>(rotationMethod),
      'memberLimit': serializer.toJson<int>(memberLimit),
      'startDate': serializer.toJson<String>(startDate),
      'firstDueDate': serializer.toJson<String>(firstDueDate),
      'timeZone': serializer.toJson<String>(timeZone),
      'status': serializer.toJson<String>(status),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'version': serializer.toJson<int>(version),
    };
  }

  EqubGroup copyWith({
    String? id,
    String? name,
    Value<String?> description = const Value.absent(),
    Value<String?> rules = const Value.absent(),
    String? currencyCode,
    int? contributionAmountMinor,
    String? contributionFrequency,
    Value<int?> customIntervalDays = const Value.absent(),
    String? payoutFrequency,
    String? rotationMethod,
    int? memberLimit,
    String? startDate,
    String? firstDueDate,
    String? timeZone,
    String? status,
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    int? version,
  }) => EqubGroup(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description.present ? description.value : this.description,
    rules: rules.present ? rules.value : this.rules,
    currencyCode: currencyCode ?? this.currencyCode,
    contributionAmountMinor:
        contributionAmountMinor ?? this.contributionAmountMinor,
    contributionFrequency: contributionFrequency ?? this.contributionFrequency,
    customIntervalDays: customIntervalDays.present
        ? customIntervalDays.value
        : this.customIntervalDays,
    payoutFrequency: payoutFrequency ?? this.payoutFrequency,
    rotationMethod: rotationMethod ?? this.rotationMethod,
    memberLimit: memberLimit ?? this.memberLimit,
    startDate: startDate ?? this.startDate,
    firstDueDate: firstDueDate ?? this.firstDueDate,
    timeZone: timeZone ?? this.timeZone,
    status: status ?? this.status,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    version: version ?? this.version,
  );
  EqubGroup copyWithCompanion(EqubGroupsCompanion data) {
    return EqubGroup(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      rules: data.rules.present ? data.rules.value : this.rules,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      contributionAmountMinor: data.contributionAmountMinor.present
          ? data.contributionAmountMinor.value
          : this.contributionAmountMinor,
      contributionFrequency: data.contributionFrequency.present
          ? data.contributionFrequency.value
          : this.contributionFrequency,
      customIntervalDays: data.customIntervalDays.present
          ? data.customIntervalDays.value
          : this.customIntervalDays,
      payoutFrequency: data.payoutFrequency.present
          ? data.payoutFrequency.value
          : this.payoutFrequency,
      rotationMethod: data.rotationMethod.present
          ? data.rotationMethod.value
          : this.rotationMethod,
      memberLimit: data.memberLimit.present
          ? data.memberLimit.value
          : this.memberLimit,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      firstDueDate: data.firstDueDate.present
          ? data.firstDueDate.value
          : this.firstDueDate,
      timeZone: data.timeZone.present ? data.timeZone.value : this.timeZone,
      status: data.status.present ? data.status.value : this.status,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      version: data.version.present ? data.version.value : this.version,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EqubGroup(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('rules: $rules, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('contributionAmountMinor: $contributionAmountMinor, ')
          ..write('contributionFrequency: $contributionFrequency, ')
          ..write('customIntervalDays: $customIntervalDays, ')
          ..write('payoutFrequency: $payoutFrequency, ')
          ..write('rotationMethod: $rotationMethod, ')
          ..write('memberLimit: $memberLimit, ')
          ..write('startDate: $startDate, ')
          ..write('firstDueDate: $firstDueDate, ')
          ..write('timeZone: $timeZone, ')
          ..write('status: $status, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('version: $version')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    description,
    rules,
    currencyCode,
    contributionAmountMinor,
    contributionFrequency,
    customIntervalDays,
    payoutFrequency,
    rotationMethod,
    memberLimit,
    startDate,
    firstDueDate,
    timeZone,
    status,
    createdBy,
    createdAt,
    updatedAt,
    version,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EqubGroup &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.rules == this.rules &&
          other.currencyCode == this.currencyCode &&
          other.contributionAmountMinor == this.contributionAmountMinor &&
          other.contributionFrequency == this.contributionFrequency &&
          other.customIntervalDays == this.customIntervalDays &&
          other.payoutFrequency == this.payoutFrequency &&
          other.rotationMethod == this.rotationMethod &&
          other.memberLimit == this.memberLimit &&
          other.startDate == this.startDate &&
          other.firstDueDate == this.firstDueDate &&
          other.timeZone == this.timeZone &&
          other.status == this.status &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.version == this.version);
}

class EqubGroupsCompanion extends UpdateCompanion<EqubGroup> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> description;
  final Value<String?> rules;
  final Value<String> currencyCode;
  final Value<int> contributionAmountMinor;
  final Value<String> contributionFrequency;
  final Value<int?> customIntervalDays;
  final Value<String> payoutFrequency;
  final Value<String> rotationMethod;
  final Value<int> memberLimit;
  final Value<String> startDate;
  final Value<String> firstDueDate;
  final Value<String> timeZone;
  final Value<String> status;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> version;
  final Value<int> rowid;
  const EqubGroupsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.rules = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.contributionAmountMinor = const Value.absent(),
    this.contributionFrequency = const Value.absent(),
    this.customIntervalDays = const Value.absent(),
    this.payoutFrequency = const Value.absent(),
    this.rotationMethod = const Value.absent(),
    this.memberLimit = const Value.absent(),
    this.startDate = const Value.absent(),
    this.firstDueDate = const Value.absent(),
    this.timeZone = const Value.absent(),
    this.status = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EqubGroupsCompanion.insert({
    required String id,
    required String name,
    this.description = const Value.absent(),
    this.rules = const Value.absent(),
    this.currencyCode = const Value.absent(),
    required int contributionAmountMinor,
    required String contributionFrequency,
    this.customIntervalDays = const Value.absent(),
    required String payoutFrequency,
    required String rotationMethod,
    required int memberLimit,
    required String startDate,
    required String firstDueDate,
    this.timeZone = const Value.absent(),
    this.status = const Value.absent(),
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.version = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       contributionAmountMinor = Value(contributionAmountMinor),
       contributionFrequency = Value(contributionFrequency),
       payoutFrequency = Value(payoutFrequency),
       rotationMethod = Value(rotationMethod),
       memberLimit = Value(memberLimit),
       startDate = Value(startDate),
       firstDueDate = Value(firstDueDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<EqubGroup> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? rules,
    Expression<String>? currencyCode,
    Expression<int>? contributionAmountMinor,
    Expression<String>? contributionFrequency,
    Expression<int>? customIntervalDays,
    Expression<String>? payoutFrequency,
    Expression<String>? rotationMethod,
    Expression<int>? memberLimit,
    Expression<String>? startDate,
    Expression<String>? firstDueDate,
    Expression<String>? timeZone,
    Expression<String>? status,
    Expression<String>? createdBy,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? version,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (rules != null) 'rules': rules,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (contributionAmountMinor != null)
        'contribution_amount_minor': contributionAmountMinor,
      if (contributionFrequency != null)
        'contribution_frequency': contributionFrequency,
      if (customIntervalDays != null)
        'custom_interval_days': customIntervalDays,
      if (payoutFrequency != null) 'payout_frequency': payoutFrequency,
      if (rotationMethod != null) 'rotation_method': rotationMethod,
      if (memberLimit != null) 'member_limit': memberLimit,
      if (startDate != null) 'start_date': startDate,
      if (firstDueDate != null) 'first_due_date': firstDueDate,
      if (timeZone != null) 'time_zone': timeZone,
      if (status != null) 'status': status,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (version != null) 'version': version,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EqubGroupsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? description,
    Value<String?>? rules,
    Value<String>? currencyCode,
    Value<int>? contributionAmountMinor,
    Value<String>? contributionFrequency,
    Value<int?>? customIntervalDays,
    Value<String>? payoutFrequency,
    Value<String>? rotationMethod,
    Value<int>? memberLimit,
    Value<String>? startDate,
    Value<String>? firstDueDate,
    Value<String>? timeZone,
    Value<String>? status,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? version,
    Value<int>? rowid,
  }) {
    return EqubGroupsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      rules: rules ?? this.rules,
      currencyCode: currencyCode ?? this.currencyCode,
      contributionAmountMinor:
          contributionAmountMinor ?? this.contributionAmountMinor,
      contributionFrequency:
          contributionFrequency ?? this.contributionFrequency,
      customIntervalDays: customIntervalDays ?? this.customIntervalDays,
      payoutFrequency: payoutFrequency ?? this.payoutFrequency,
      rotationMethod: rotationMethod ?? this.rotationMethod,
      memberLimit: memberLimit ?? this.memberLimit,
      startDate: startDate ?? this.startDate,
      firstDueDate: firstDueDate ?? this.firstDueDate,
      timeZone: timeZone ?? this.timeZone,
      status: status ?? this.status,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      version: version ?? this.version,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (rules.present) {
      map['rules'] = Variable<String>(rules.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (contributionAmountMinor.present) {
      map['contribution_amount_minor'] = Variable<int>(
        contributionAmountMinor.value,
      );
    }
    if (contributionFrequency.present) {
      map['contribution_frequency'] = Variable<String>(
        contributionFrequency.value,
      );
    }
    if (customIntervalDays.present) {
      map['custom_interval_days'] = Variable<int>(customIntervalDays.value);
    }
    if (payoutFrequency.present) {
      map['payout_frequency'] = Variable<String>(payoutFrequency.value);
    }
    if (rotationMethod.present) {
      map['rotation_method'] = Variable<String>(rotationMethod.value);
    }
    if (memberLimit.present) {
      map['member_limit'] = Variable<int>(memberLimit.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (firstDueDate.present) {
      map['first_due_date'] = Variable<String>(firstDueDate.value);
    }
    if (timeZone.present) {
      map['time_zone'] = Variable<String>(timeZone.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(
        $EqubGroupsTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(
        $EqubGroupsTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EqubGroupsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('rules: $rules, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('contributionAmountMinor: $contributionAmountMinor, ')
          ..write('contributionFrequency: $contributionFrequency, ')
          ..write('customIntervalDays: $customIntervalDays, ')
          ..write('payoutFrequency: $payoutFrequency, ')
          ..write('rotationMethod: $rotationMethod, ')
          ..write('memberLimit: $memberLimit, ')
          ..write('startDate: $startDate, ')
          ..write('firstDueDate: $firstDueDate, ')
          ..write('timeZone: $timeZone, ')
          ..write('status: $status, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('version: $version, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AuditEventsTable extends AuditEvents
    with TableInfo<$AuditEventsTable, AuditEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES "groups" (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _actionTypeMeta = const VerificationMeta(
    'actionType',
  );
  @override
  late final GeneratedColumn<String> actionType = GeneratedColumn<String>(
    'action_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operationIdMeta = const VerificationMeta(
    'operationId',
  );
  @override
  late final GeneratedColumn<String> operationId = GeneratedColumn<String>(
    'operation_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> createdAt =
      GeneratedColumn<int>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($AuditEventsTable.$convertercreatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    groupId,
    actionType,
    entityType,
    entityId,
    payload,
    operationId,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<AuditEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('action_type')) {
      context.handle(
        _actionTypeMeta,
        actionType.isAcceptableOrUnknown(data['action_type']!, _actionTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_actionTypeMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('operation_id')) {
      context.handle(
        _operationIdMeta,
        operationId.isAcceptableOrUnknown(
          data['operation_id']!,
          _operationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_operationIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AuditEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_id'],
      )!,
      actionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action_type'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      operationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation_id'],
      )!,
      createdAt: $AuditEventsTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}created_at'],
        )!,
      ),
    );
  }

  @override
  $AuditEventsTable createAlias(String alias) {
    return $AuditEventsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $convertercreatedAt =
      const UtcDateTimeConverter();
}

class AuditEvent extends DataClass implements Insertable<AuditEvent> {
  final String id;
  final String groupId;
  final String actionType;
  final String entityType;
  final String entityId;
  final String payload;
  final String operationId;
  final DateTime createdAt;
  const AuditEvent({
    required this.id,
    required this.groupId,
    required this.actionType,
    required this.entityType,
    required this.entityId,
    required this.payload,
    required this.operationId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['group_id'] = Variable<String>(groupId);
    map['action_type'] = Variable<String>(actionType);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['payload'] = Variable<String>(payload);
    map['operation_id'] = Variable<String>(operationId);
    {
      map['created_at'] = Variable<int>(
        $AuditEventsTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    return map;
  }

  AuditEventsCompanion toCompanion(bool nullToAbsent) {
    return AuditEventsCompanion(
      id: Value(id),
      groupId: Value(groupId),
      actionType: Value(actionType),
      entityType: Value(entityType),
      entityId: Value(entityId),
      payload: Value(payload),
      operationId: Value(operationId),
      createdAt: Value(createdAt),
    );
  }

  factory AuditEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditEvent(
      id: serializer.fromJson<String>(json['id']),
      groupId: serializer.fromJson<String>(json['groupId']),
      actionType: serializer.fromJson<String>(json['actionType']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      payload: serializer.fromJson<String>(json['payload']),
      operationId: serializer.fromJson<String>(json['operationId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'groupId': serializer.toJson<String>(groupId),
      'actionType': serializer.toJson<String>(actionType),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'payload': serializer.toJson<String>(payload),
      'operationId': serializer.toJson<String>(operationId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  AuditEvent copyWith({
    String? id,
    String? groupId,
    String? actionType,
    String? entityType,
    String? entityId,
    String? payload,
    String? operationId,
    DateTime? createdAt,
  }) => AuditEvent(
    id: id ?? this.id,
    groupId: groupId ?? this.groupId,
    actionType: actionType ?? this.actionType,
    entityType: entityType ?? this.entityType,
    entityId: entityId ?? this.entityId,
    payload: payload ?? this.payload,
    operationId: operationId ?? this.operationId,
    createdAt: createdAt ?? this.createdAt,
  );
  AuditEvent copyWithCompanion(AuditEventsCompanion data) {
    return AuditEvent(
      id: data.id.present ? data.id.value : this.id,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      actionType: data.actionType.present
          ? data.actionType.value
          : this.actionType,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      payload: data.payload.present ? data.payload.value : this.payload,
      operationId: data.operationId.present
          ? data.operationId.value
          : this.operationId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditEvent(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('actionType: $actionType, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('payload: $payload, ')
          ..write('operationId: $operationId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    groupId,
    actionType,
    entityType,
    entityId,
    payload,
    operationId,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditEvent &&
          other.id == this.id &&
          other.groupId == this.groupId &&
          other.actionType == this.actionType &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.payload == this.payload &&
          other.operationId == this.operationId &&
          other.createdAt == this.createdAt);
}

class AuditEventsCompanion extends UpdateCompanion<AuditEvent> {
  final Value<String> id;
  final Value<String> groupId;
  final Value<String> actionType;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> payload;
  final Value<String> operationId;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const AuditEventsCompanion({
    this.id = const Value.absent(),
    this.groupId = const Value.absent(),
    this.actionType = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.payload = const Value.absent(),
    this.operationId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AuditEventsCompanion.insert({
    required String id,
    required String groupId,
    required String actionType,
    required String entityType,
    required String entityId,
    required String payload,
    required String operationId,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       groupId = Value(groupId),
       actionType = Value(actionType),
       entityType = Value(entityType),
       entityId = Value(entityId),
       payload = Value(payload),
       operationId = Value(operationId),
       createdAt = Value(createdAt);
  static Insertable<AuditEvent> custom({
    Expression<String>? id,
    Expression<String>? groupId,
    Expression<String>? actionType,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? payload,
    Expression<String>? operationId,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (groupId != null) 'group_id': groupId,
      if (actionType != null) 'action_type': actionType,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (payload != null) 'payload': payload,
      if (operationId != null) 'operation_id': operationId,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AuditEventsCompanion copyWith({
    Value<String>? id,
    Value<String>? groupId,
    Value<String>? actionType,
    Value<String>? entityType,
    Value<String>? entityId,
    Value<String>? payload,
    Value<String>? operationId,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return AuditEventsCompanion(
      id: id ?? this.id,
      groupId: groupId ?? this.groupId,
      actionType: actionType ?? this.actionType,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      payload: payload ?? this.payload,
      operationId: operationId ?? this.operationId,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (actionType.present) {
      map['action_type'] = Variable<String>(actionType.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (operationId.present) {
      map['operation_id'] = Variable<String>(operationId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(
        $AuditEventsTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditEventsCompanion(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('actionType: $actionType, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('payload: $payload, ')
          ..write('operationId: $operationId, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MembershipsTable extends Memberships
    with TableInfo<$MembershipsTable, Membership> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MembershipsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES "groups" (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fullNameMeta = const VerificationMeta(
    'fullName',
  );
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
    'full_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _joinedDateMeta = const VerificationMeta(
    'joinedDate',
  );
  @override
  late final GeneratedColumn<String> joinedDate = GeneratedColumn<String>(
    'joined_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, int> endedAt =
      GeneratedColumn<int>(
        'ended_at',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      ).withConverter<DateTime?>($MembershipsTable.$converterendedAtn);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> createdAt =
      GeneratedColumn<int>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($MembershipsTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> updatedAt =
      GeneratedColumn<int>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($MembershipsTable.$converterupdatedAt);
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    groupId,
    userId,
    fullName,
    phone,
    email,
    joinedDate,
    status,
    endedAt,
    createdAt,
    updatedAt,
    version,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'memberships';
  @override
  VerificationContext validateIntegrity(
    Insertable<Membership> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    } else if (isInserting) {
      context.missing(_phoneMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('joined_date')) {
      context.handle(
        _joinedDateMeta,
        joinedDate.isAcceptableOrUnknown(data['joined_date']!, _joinedDateMeta),
      );
    } else if (isInserting) {
      context.missing(_joinedDateMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Membership map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Membership(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      ),
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      joinedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}joined_date'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      endedAt: $MembershipsTable.$converterendedAtn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}ended_at'],
        ),
      ),
      createdAt: $MembershipsTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $MembershipsTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
    );
  }

  @override
  $MembershipsTable createAlias(String alias) {
    return $MembershipsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $converterendedAt =
      const UtcDateTimeConverter();
  static TypeConverter<DateTime?, int?> $converterendedAtn =
      NullAwareTypeConverter.wrap($converterendedAt);
  static TypeConverter<DateTime, int> $convertercreatedAt =
      const UtcDateTimeConverter();
  static TypeConverter<DateTime, int> $converterupdatedAt =
      const UtcDateTimeConverter();
}

class Membership extends DataClass implements Insertable<Membership> {
  final String id;
  final String groupId;
  final String? userId;
  final String fullName;
  final String phone;
  final String? email;
  final String joinedDate;
  final String status;
  final DateTime? endedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int version;
  const Membership({
    required this.id,
    required this.groupId,
    this.userId,
    required this.fullName,
    required this.phone,
    this.email,
    required this.joinedDate,
    required this.status,
    this.endedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.version,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['group_id'] = Variable<String>(groupId);
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    map['full_name'] = Variable<String>(fullName);
    map['phone'] = Variable<String>(phone);
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    map['joined_date'] = Variable<String>(joinedDate);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<int>(
        $MembershipsTable.$converterendedAtn.toSql(endedAt),
      );
    }
    {
      map['created_at'] = Variable<int>(
        $MembershipsTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<int>(
        $MembershipsTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    map['version'] = Variable<int>(version);
    return map;
  }

  MembershipsCompanion toCompanion(bool nullToAbsent) {
    return MembershipsCompanion(
      id: Value(id),
      groupId: Value(groupId),
      userId: userId == null && nullToAbsent
          ? const Value.absent()
          : Value(userId),
      fullName: Value(fullName),
      phone: Value(phone),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      joinedDate: Value(joinedDate),
      status: Value(status),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      version: Value(version),
    );
  }

  factory Membership.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Membership(
      id: serializer.fromJson<String>(json['id']),
      groupId: serializer.fromJson<String>(json['groupId']),
      userId: serializer.fromJson<String?>(json['userId']),
      fullName: serializer.fromJson<String>(json['fullName']),
      phone: serializer.fromJson<String>(json['phone']),
      email: serializer.fromJson<String?>(json['email']),
      joinedDate: serializer.fromJson<String>(json['joinedDate']),
      status: serializer.fromJson<String>(json['status']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      version: serializer.fromJson<int>(json['version']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'groupId': serializer.toJson<String>(groupId),
      'userId': serializer.toJson<String?>(userId),
      'fullName': serializer.toJson<String>(fullName),
      'phone': serializer.toJson<String>(phone),
      'email': serializer.toJson<String?>(email),
      'joinedDate': serializer.toJson<String>(joinedDate),
      'status': serializer.toJson<String>(status),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'version': serializer.toJson<int>(version),
    };
  }

  Membership copyWith({
    String? id,
    String? groupId,
    Value<String?> userId = const Value.absent(),
    String? fullName,
    String? phone,
    Value<String?> email = const Value.absent(),
    String? joinedDate,
    String? status,
    Value<DateTime?> endedAt = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    int? version,
  }) => Membership(
    id: id ?? this.id,
    groupId: groupId ?? this.groupId,
    userId: userId.present ? userId.value : this.userId,
    fullName: fullName ?? this.fullName,
    phone: phone ?? this.phone,
    email: email.present ? email.value : this.email,
    joinedDate: joinedDate ?? this.joinedDate,
    status: status ?? this.status,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    version: version ?? this.version,
  );
  Membership copyWithCompanion(MembershipsCompanion data) {
    return Membership(
      id: data.id.present ? data.id.value : this.id,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      userId: data.userId.present ? data.userId.value : this.userId,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      phone: data.phone.present ? data.phone.value : this.phone,
      email: data.email.present ? data.email.value : this.email,
      joinedDate: data.joinedDate.present
          ? data.joinedDate.value
          : this.joinedDate,
      status: data.status.present ? data.status.value : this.status,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      version: data.version.present ? data.version.value : this.version,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Membership(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('userId: $userId, ')
          ..write('fullName: $fullName, ')
          ..write('phone: $phone, ')
          ..write('email: $email, ')
          ..write('joinedDate: $joinedDate, ')
          ..write('status: $status, ')
          ..write('endedAt: $endedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('version: $version')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    groupId,
    userId,
    fullName,
    phone,
    email,
    joinedDate,
    status,
    endedAt,
    createdAt,
    updatedAt,
    version,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Membership &&
          other.id == this.id &&
          other.groupId == this.groupId &&
          other.userId == this.userId &&
          other.fullName == this.fullName &&
          other.phone == this.phone &&
          other.email == this.email &&
          other.joinedDate == this.joinedDate &&
          other.status == this.status &&
          other.endedAt == this.endedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.version == this.version);
}

class MembershipsCompanion extends UpdateCompanion<Membership> {
  final Value<String> id;
  final Value<String> groupId;
  final Value<String?> userId;
  final Value<String> fullName;
  final Value<String> phone;
  final Value<String?> email;
  final Value<String> joinedDate;
  final Value<String> status;
  final Value<DateTime?> endedAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> version;
  final Value<int> rowid;
  const MembershipsCompanion({
    this.id = const Value.absent(),
    this.groupId = const Value.absent(),
    this.userId = const Value.absent(),
    this.fullName = const Value.absent(),
    this.phone = const Value.absent(),
    this.email = const Value.absent(),
    this.joinedDate = const Value.absent(),
    this.status = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MembershipsCompanion.insert({
    required String id,
    required String groupId,
    this.userId = const Value.absent(),
    required String fullName,
    required String phone,
    this.email = const Value.absent(),
    required String joinedDate,
    this.status = const Value.absent(),
    this.endedAt = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.version = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       groupId = Value(groupId),
       fullName = Value(fullName),
       phone = Value(phone),
       joinedDate = Value(joinedDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Membership> custom({
    Expression<String>? id,
    Expression<String>? groupId,
    Expression<String>? userId,
    Expression<String>? fullName,
    Expression<String>? phone,
    Expression<String>? email,
    Expression<String>? joinedDate,
    Expression<String>? status,
    Expression<int>? endedAt,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? version,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (groupId != null) 'group_id': groupId,
      if (userId != null) 'user_id': userId,
      if (fullName != null) 'full_name': fullName,
      if (phone != null) 'phone': phone,
      if (email != null) 'email': email,
      if (joinedDate != null) 'joined_date': joinedDate,
      if (status != null) 'status': status,
      if (endedAt != null) 'ended_at': endedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (version != null) 'version': version,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MembershipsCompanion copyWith({
    Value<String>? id,
    Value<String>? groupId,
    Value<String?>? userId,
    Value<String>? fullName,
    Value<String>? phone,
    Value<String?>? email,
    Value<String>? joinedDate,
    Value<String>? status,
    Value<DateTime?>? endedAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? version,
    Value<int>? rowid,
  }) {
    return MembershipsCompanion(
      id: id ?? this.id,
      groupId: groupId ?? this.groupId,
      userId: userId ?? this.userId,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      joinedDate: joinedDate ?? this.joinedDate,
      status: status ?? this.status,
      endedAt: endedAt ?? this.endedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      version: version ?? this.version,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (joinedDate.present) {
      map['joined_date'] = Variable<String>(joinedDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<int>(
        $MembershipsTable.$converterendedAtn.toSql(endedAt.value),
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(
        $MembershipsTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(
        $MembershipsTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MembershipsCompanion(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('userId: $userId, ')
          ..write('fullName: $fullName, ')
          ..write('phone: $phone, ')
          ..write('email: $email, ')
          ..write('joinedDate: $joinedDate, ')
          ..write('status: $status, ')
          ..write('endedAt: $endedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('version: $version, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ContributionPeriodsTable extends ContributionPeriods
    with TableInfo<$ContributionPeriodsTable, ContributionPeriod> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContributionPeriodsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES "groups" (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _sequenceNumberMeta = const VerificationMeta(
    'sequenceNumber',
  );
  @override
  late final GeneratedColumn<int> sequenceNumber = GeneratedColumn<int>(
    'sequence_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueDateMeta = const VerificationMeta(
    'dueDate',
  );
  @override
  late final GeneratedColumn<String> dueDate = GeneratedColumn<String>(
    'due_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, groupId, sequenceNumber, dueDate];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'contribution_periods';
  @override
  VerificationContext validateIntegrity(
    Insertable<ContributionPeriod> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('sequence_number')) {
      context.handle(
        _sequenceNumberMeta,
        sequenceNumber.isAcceptableOrUnknown(
          data['sequence_number']!,
          _sequenceNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sequenceNumberMeta);
    }
    if (data.containsKey('due_date')) {
      context.handle(
        _dueDateMeta,
        dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta),
      );
    } else if (isInserting) {
      context.missing(_dueDateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {groupId, sequenceNumber},
  ];
  @override
  ContributionPeriod map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContributionPeriod(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_id'],
      )!,
      sequenceNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sequence_number'],
      )!,
      dueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}due_date'],
      )!,
    );
  }

  @override
  $ContributionPeriodsTable createAlias(String alias) {
    return $ContributionPeriodsTable(attachedDatabase, alias);
  }
}

class ContributionPeriod extends DataClass
    implements Insertable<ContributionPeriod> {
  final String id;
  final String groupId;
  final int sequenceNumber;
  final String dueDate;
  const ContributionPeriod({
    required this.id,
    required this.groupId,
    required this.sequenceNumber,
    required this.dueDate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['group_id'] = Variable<String>(groupId);
    map['sequence_number'] = Variable<int>(sequenceNumber);
    map['due_date'] = Variable<String>(dueDate);
    return map;
  }

  ContributionPeriodsCompanion toCompanion(bool nullToAbsent) {
    return ContributionPeriodsCompanion(
      id: Value(id),
      groupId: Value(groupId),
      sequenceNumber: Value(sequenceNumber),
      dueDate: Value(dueDate),
    );
  }

  factory ContributionPeriod.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContributionPeriod(
      id: serializer.fromJson<String>(json['id']),
      groupId: serializer.fromJson<String>(json['groupId']),
      sequenceNumber: serializer.fromJson<int>(json['sequenceNumber']),
      dueDate: serializer.fromJson<String>(json['dueDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'groupId': serializer.toJson<String>(groupId),
      'sequenceNumber': serializer.toJson<int>(sequenceNumber),
      'dueDate': serializer.toJson<String>(dueDate),
    };
  }

  ContributionPeriod copyWith({
    String? id,
    String? groupId,
    int? sequenceNumber,
    String? dueDate,
  }) => ContributionPeriod(
    id: id ?? this.id,
    groupId: groupId ?? this.groupId,
    sequenceNumber: sequenceNumber ?? this.sequenceNumber,
    dueDate: dueDate ?? this.dueDate,
  );
  ContributionPeriod copyWithCompanion(ContributionPeriodsCompanion data) {
    return ContributionPeriod(
      id: data.id.present ? data.id.value : this.id,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      sequenceNumber: data.sequenceNumber.present
          ? data.sequenceNumber.value
          : this.sequenceNumber,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContributionPeriod(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('sequenceNumber: $sequenceNumber, ')
          ..write('dueDate: $dueDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, groupId, sequenceNumber, dueDate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContributionPeriod &&
          other.id == this.id &&
          other.groupId == this.groupId &&
          other.sequenceNumber == this.sequenceNumber &&
          other.dueDate == this.dueDate);
}

class ContributionPeriodsCompanion extends UpdateCompanion<ContributionPeriod> {
  final Value<String> id;
  final Value<String> groupId;
  final Value<int> sequenceNumber;
  final Value<String> dueDate;
  final Value<int> rowid;
  const ContributionPeriodsCompanion({
    this.id = const Value.absent(),
    this.groupId = const Value.absent(),
    this.sequenceNumber = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ContributionPeriodsCompanion.insert({
    required String id,
    required String groupId,
    required int sequenceNumber,
    required String dueDate,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       groupId = Value(groupId),
       sequenceNumber = Value(sequenceNumber),
       dueDate = Value(dueDate);
  static Insertable<ContributionPeriod> custom({
    Expression<String>? id,
    Expression<String>? groupId,
    Expression<int>? sequenceNumber,
    Expression<String>? dueDate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (groupId != null) 'group_id': groupId,
      if (sequenceNumber != null) 'sequence_number': sequenceNumber,
      if (dueDate != null) 'due_date': dueDate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ContributionPeriodsCompanion copyWith({
    Value<String>? id,
    Value<String>? groupId,
    Value<int>? sequenceNumber,
    Value<String>? dueDate,
    Value<int>? rowid,
  }) {
    return ContributionPeriodsCompanion(
      id: id ?? this.id,
      groupId: groupId ?? this.groupId,
      sequenceNumber: sequenceNumber ?? this.sequenceNumber,
      dueDate: dueDate ?? this.dueDate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (sequenceNumber.present) {
      map['sequence_number'] = Variable<int>(sequenceNumber.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<String>(dueDate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContributionPeriodsCompanion(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('sequenceNumber: $sequenceNumber, ')
          ..write('dueDate: $dueDate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ObligationsTable extends Obligations
    with TableInfo<$ObligationsTable, Obligation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ObligationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES "groups" (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _periodIdMeta = const VerificationMeta(
    'periodId',
  );
  @override
  late final GeneratedColumn<String> periodId = GeneratedColumn<String>(
    'period_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES contribution_periods (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _memberIdMeta = const VerificationMeta(
    'memberId',
  );
  @override
  late final GeneratedColumn<String> memberId = GeneratedColumn<String>(
    'member_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES memberships (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _expectedAmountMinorMeta =
      const VerificationMeta('expectedAmountMinor');
  @override
  late final GeneratedColumn<int> expectedAmountMinor = GeneratedColumn<int>(
    'expected_amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> createdAt =
      GeneratedColumn<int>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($ObligationsTable.$convertercreatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    groupId,
    periodId,
    memberId,
    expectedAmountMinor,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'obligations';
  @override
  VerificationContext validateIntegrity(
    Insertable<Obligation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('period_id')) {
      context.handle(
        _periodIdMeta,
        periodId.isAcceptableOrUnknown(data['period_id']!, _periodIdMeta),
      );
    } else if (isInserting) {
      context.missing(_periodIdMeta);
    }
    if (data.containsKey('member_id')) {
      context.handle(
        _memberIdMeta,
        memberId.isAcceptableOrUnknown(data['member_id']!, _memberIdMeta),
      );
    } else if (isInserting) {
      context.missing(_memberIdMeta);
    }
    if (data.containsKey('expected_amount_minor')) {
      context.handle(
        _expectedAmountMinorMeta,
        expectedAmountMinor.isAcceptableOrUnknown(
          data['expected_amount_minor']!,
          _expectedAmountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expectedAmountMinorMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {periodId, memberId},
  ];
  @override
  Obligation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Obligation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_id'],
      )!,
      periodId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}period_id'],
      )!,
      memberId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}member_id'],
      )!,
      expectedAmountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}expected_amount_minor'],
      )!,
      createdAt: $ObligationsTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}created_at'],
        )!,
      ),
    );
  }

  @override
  $ObligationsTable createAlias(String alias) {
    return $ObligationsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $convertercreatedAt =
      const UtcDateTimeConverter();
}

class Obligation extends DataClass implements Insertable<Obligation> {
  final String id;
  final String groupId;
  final String periodId;
  final String memberId;
  final int expectedAmountMinor;
  final DateTime createdAt;
  const Obligation({
    required this.id,
    required this.groupId,
    required this.periodId,
    required this.memberId,
    required this.expectedAmountMinor,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['group_id'] = Variable<String>(groupId);
    map['period_id'] = Variable<String>(periodId);
    map['member_id'] = Variable<String>(memberId);
    map['expected_amount_minor'] = Variable<int>(expectedAmountMinor);
    {
      map['created_at'] = Variable<int>(
        $ObligationsTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    return map;
  }

  ObligationsCompanion toCompanion(bool nullToAbsent) {
    return ObligationsCompanion(
      id: Value(id),
      groupId: Value(groupId),
      periodId: Value(periodId),
      memberId: Value(memberId),
      expectedAmountMinor: Value(expectedAmountMinor),
      createdAt: Value(createdAt),
    );
  }

  factory Obligation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Obligation(
      id: serializer.fromJson<String>(json['id']),
      groupId: serializer.fromJson<String>(json['groupId']),
      periodId: serializer.fromJson<String>(json['periodId']),
      memberId: serializer.fromJson<String>(json['memberId']),
      expectedAmountMinor: serializer.fromJson<int>(
        json['expectedAmountMinor'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'groupId': serializer.toJson<String>(groupId),
      'periodId': serializer.toJson<String>(periodId),
      'memberId': serializer.toJson<String>(memberId),
      'expectedAmountMinor': serializer.toJson<int>(expectedAmountMinor),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Obligation copyWith({
    String? id,
    String? groupId,
    String? periodId,
    String? memberId,
    int? expectedAmountMinor,
    DateTime? createdAt,
  }) => Obligation(
    id: id ?? this.id,
    groupId: groupId ?? this.groupId,
    periodId: periodId ?? this.periodId,
    memberId: memberId ?? this.memberId,
    expectedAmountMinor: expectedAmountMinor ?? this.expectedAmountMinor,
    createdAt: createdAt ?? this.createdAt,
  );
  Obligation copyWithCompanion(ObligationsCompanion data) {
    return Obligation(
      id: data.id.present ? data.id.value : this.id,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      periodId: data.periodId.present ? data.periodId.value : this.periodId,
      memberId: data.memberId.present ? data.memberId.value : this.memberId,
      expectedAmountMinor: data.expectedAmountMinor.present
          ? data.expectedAmountMinor.value
          : this.expectedAmountMinor,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Obligation(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('periodId: $periodId, ')
          ..write('memberId: $memberId, ')
          ..write('expectedAmountMinor: $expectedAmountMinor, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    groupId,
    periodId,
    memberId,
    expectedAmountMinor,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Obligation &&
          other.id == this.id &&
          other.groupId == this.groupId &&
          other.periodId == this.periodId &&
          other.memberId == this.memberId &&
          other.expectedAmountMinor == this.expectedAmountMinor &&
          other.createdAt == this.createdAt);
}

class ObligationsCompanion extends UpdateCompanion<Obligation> {
  final Value<String> id;
  final Value<String> groupId;
  final Value<String> periodId;
  final Value<String> memberId;
  final Value<int> expectedAmountMinor;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ObligationsCompanion({
    this.id = const Value.absent(),
    this.groupId = const Value.absent(),
    this.periodId = const Value.absent(),
    this.memberId = const Value.absent(),
    this.expectedAmountMinor = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ObligationsCompanion.insert({
    required String id,
    required String groupId,
    required String periodId,
    required String memberId,
    required int expectedAmountMinor,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       groupId = Value(groupId),
       periodId = Value(periodId),
       memberId = Value(memberId),
       expectedAmountMinor = Value(expectedAmountMinor),
       createdAt = Value(createdAt);
  static Insertable<Obligation> custom({
    Expression<String>? id,
    Expression<String>? groupId,
    Expression<String>? periodId,
    Expression<String>? memberId,
    Expression<int>? expectedAmountMinor,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (groupId != null) 'group_id': groupId,
      if (periodId != null) 'period_id': periodId,
      if (memberId != null) 'member_id': memberId,
      if (expectedAmountMinor != null)
        'expected_amount_minor': expectedAmountMinor,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ObligationsCompanion copyWith({
    Value<String>? id,
    Value<String>? groupId,
    Value<String>? periodId,
    Value<String>? memberId,
    Value<int>? expectedAmountMinor,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ObligationsCompanion(
      id: id ?? this.id,
      groupId: groupId ?? this.groupId,
      periodId: periodId ?? this.periodId,
      memberId: memberId ?? this.memberId,
      expectedAmountMinor: expectedAmountMinor ?? this.expectedAmountMinor,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (periodId.present) {
      map['period_id'] = Variable<String>(periodId.value);
    }
    if (memberId.present) {
      map['member_id'] = Variable<String>(memberId.value);
    }
    if (expectedAmountMinor.present) {
      map['expected_amount_minor'] = Variable<int>(expectedAmountMinor.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(
        $ObligationsTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ObligationsCompanion(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('periodId: $periodId, ')
          ..write('memberId: $memberId, ')
          ..write('expectedAmountMinor: $expectedAmountMinor, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PaymentEntriesTable extends PaymentEntries
    with TableInfo<$PaymentEntriesTable, PaymentEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PaymentEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES "groups" (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _obligationIdMeta = const VerificationMeta(
    'obligationId',
  );
  @override
  late final GeneratedColumn<String> obligationId = GeneratedColumn<String>(
    'obligation_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES obligations (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _amountMinorMeta = const VerificationMeta(
    'amountMinor',
  );
  @override
  late final GeneratedColumn<int> amountMinor = GeneratedColumn<int>(
    'amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paymentDateMeta = const VerificationMeta(
    'paymentDate',
  );
  @override
  late final GeneratedColumn<String> paymentDate = GeneratedColumn<String>(
    'payment_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _methodMeta = const VerificationMeta('method');
  @override
  late final GeneratedColumn<String> method = GeneratedColumn<String>(
    'method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _referenceMeta = const VerificationMeta(
    'reference',
  );
  @override
  late final GeneratedColumn<String> reference = GeneratedColumn<String>(
    'reference',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _operationIdMeta = const VerificationMeta(
    'operationId',
  );
  @override
  late final GeneratedColumn<String> operationId = GeneratedColumn<String>(
    'operation_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> recordedAt =
      GeneratedColumn<int>(
        'recorded_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($PaymentEntriesTable.$converterrecordedAt);
  static const VerificationMeta _recordedByMeta = const VerificationMeta(
    'recordedBy',
  );
  @override
  late final GeneratedColumn<String> recordedBy = GeneratedColumn<String>(
    'recorded_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    groupId,
    obligationId,
    amountMinor,
    paymentDate,
    method,
    reference,
    note,
    operationId,
    recordedAt,
    recordedBy,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payment_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<PaymentEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('obligation_id')) {
      context.handle(
        _obligationIdMeta,
        obligationId.isAcceptableOrUnknown(
          data['obligation_id']!,
          _obligationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_obligationIdMeta);
    }
    if (data.containsKey('amount_minor')) {
      context.handle(
        _amountMinorMeta,
        amountMinor.isAcceptableOrUnknown(
          data['amount_minor']!,
          _amountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountMinorMeta);
    }
    if (data.containsKey('payment_date')) {
      context.handle(
        _paymentDateMeta,
        paymentDate.isAcceptableOrUnknown(
          data['payment_date']!,
          _paymentDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_paymentDateMeta);
    }
    if (data.containsKey('method')) {
      context.handle(
        _methodMeta,
        method.isAcceptableOrUnknown(data['method']!, _methodMeta),
      );
    } else if (isInserting) {
      context.missing(_methodMeta);
    }
    if (data.containsKey('reference')) {
      context.handle(
        _referenceMeta,
        reference.isAcceptableOrUnknown(data['reference']!, _referenceMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('operation_id')) {
      context.handle(
        _operationIdMeta,
        operationId.isAcceptableOrUnknown(
          data['operation_id']!,
          _operationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_operationIdMeta);
    }
    if (data.containsKey('recorded_by')) {
      context.handle(
        _recordedByMeta,
        recordedBy.isAcceptableOrUnknown(data['recorded_by']!, _recordedByMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PaymentEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PaymentEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_id'],
      )!,
      obligationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}obligation_id'],
      )!,
      amountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_minor'],
      )!,
      paymentDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_date'],
      )!,
      method: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}method'],
      )!,
      reference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      operationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation_id'],
      )!,
      recordedAt: $PaymentEntriesTable.$converterrecordedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}recorded_at'],
        )!,
      ),
      recordedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recorded_by'],
      ),
    );
  }

  @override
  $PaymentEntriesTable createAlias(String alias) {
    return $PaymentEntriesTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $converterrecordedAt =
      const UtcDateTimeConverter();
}

class PaymentEntry extends DataClass implements Insertable<PaymentEntry> {
  final String id;
  final String groupId;
  final String obligationId;
  final int amountMinor;
  final String paymentDate;
  final String method;
  final String? reference;
  final String? note;
  final String operationId;
  final DateTime recordedAt;
  final String? recordedBy;
  const PaymentEntry({
    required this.id,
    required this.groupId,
    required this.obligationId,
    required this.amountMinor,
    required this.paymentDate,
    required this.method,
    this.reference,
    this.note,
    required this.operationId,
    required this.recordedAt,
    this.recordedBy,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['group_id'] = Variable<String>(groupId);
    map['obligation_id'] = Variable<String>(obligationId);
    map['amount_minor'] = Variable<int>(amountMinor);
    map['payment_date'] = Variable<String>(paymentDate);
    map['method'] = Variable<String>(method);
    if (!nullToAbsent || reference != null) {
      map['reference'] = Variable<String>(reference);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['operation_id'] = Variable<String>(operationId);
    {
      map['recorded_at'] = Variable<int>(
        $PaymentEntriesTable.$converterrecordedAt.toSql(recordedAt),
      );
    }
    if (!nullToAbsent || recordedBy != null) {
      map['recorded_by'] = Variable<String>(recordedBy);
    }
    return map;
  }

  PaymentEntriesCompanion toCompanion(bool nullToAbsent) {
    return PaymentEntriesCompanion(
      id: Value(id),
      groupId: Value(groupId),
      obligationId: Value(obligationId),
      amountMinor: Value(amountMinor),
      paymentDate: Value(paymentDate),
      method: Value(method),
      reference: reference == null && nullToAbsent
          ? const Value.absent()
          : Value(reference),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      operationId: Value(operationId),
      recordedAt: Value(recordedAt),
      recordedBy: recordedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(recordedBy),
    );
  }

  factory PaymentEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PaymentEntry(
      id: serializer.fromJson<String>(json['id']),
      groupId: serializer.fromJson<String>(json['groupId']),
      obligationId: serializer.fromJson<String>(json['obligationId']),
      amountMinor: serializer.fromJson<int>(json['amountMinor']),
      paymentDate: serializer.fromJson<String>(json['paymentDate']),
      method: serializer.fromJson<String>(json['method']),
      reference: serializer.fromJson<String?>(json['reference']),
      note: serializer.fromJson<String?>(json['note']),
      operationId: serializer.fromJson<String>(json['operationId']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
      recordedBy: serializer.fromJson<String?>(json['recordedBy']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'groupId': serializer.toJson<String>(groupId),
      'obligationId': serializer.toJson<String>(obligationId),
      'amountMinor': serializer.toJson<int>(amountMinor),
      'paymentDate': serializer.toJson<String>(paymentDate),
      'method': serializer.toJson<String>(method),
      'reference': serializer.toJson<String?>(reference),
      'note': serializer.toJson<String?>(note),
      'operationId': serializer.toJson<String>(operationId),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
      'recordedBy': serializer.toJson<String?>(recordedBy),
    };
  }

  PaymentEntry copyWith({
    String? id,
    String? groupId,
    String? obligationId,
    int? amountMinor,
    String? paymentDate,
    String? method,
    Value<String?> reference = const Value.absent(),
    Value<String?> note = const Value.absent(),
    String? operationId,
    DateTime? recordedAt,
    Value<String?> recordedBy = const Value.absent(),
  }) => PaymentEntry(
    id: id ?? this.id,
    groupId: groupId ?? this.groupId,
    obligationId: obligationId ?? this.obligationId,
    amountMinor: amountMinor ?? this.amountMinor,
    paymentDate: paymentDate ?? this.paymentDate,
    method: method ?? this.method,
    reference: reference.present ? reference.value : this.reference,
    note: note.present ? note.value : this.note,
    operationId: operationId ?? this.operationId,
    recordedAt: recordedAt ?? this.recordedAt,
    recordedBy: recordedBy.present ? recordedBy.value : this.recordedBy,
  );
  PaymentEntry copyWithCompanion(PaymentEntriesCompanion data) {
    return PaymentEntry(
      id: data.id.present ? data.id.value : this.id,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      obligationId: data.obligationId.present
          ? data.obligationId.value
          : this.obligationId,
      amountMinor: data.amountMinor.present
          ? data.amountMinor.value
          : this.amountMinor,
      paymentDate: data.paymentDate.present
          ? data.paymentDate.value
          : this.paymentDate,
      method: data.method.present ? data.method.value : this.method,
      reference: data.reference.present ? data.reference.value : this.reference,
      note: data.note.present ? data.note.value : this.note,
      operationId: data.operationId.present
          ? data.operationId.value
          : this.operationId,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
      recordedBy: data.recordedBy.present
          ? data.recordedBy.value
          : this.recordedBy,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PaymentEntry(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('obligationId: $obligationId, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('paymentDate: $paymentDate, ')
          ..write('method: $method, ')
          ..write('reference: $reference, ')
          ..write('note: $note, ')
          ..write('operationId: $operationId, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('recordedBy: $recordedBy')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    groupId,
    obligationId,
    amountMinor,
    paymentDate,
    method,
    reference,
    note,
    operationId,
    recordedAt,
    recordedBy,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PaymentEntry &&
          other.id == this.id &&
          other.groupId == this.groupId &&
          other.obligationId == this.obligationId &&
          other.amountMinor == this.amountMinor &&
          other.paymentDate == this.paymentDate &&
          other.method == this.method &&
          other.reference == this.reference &&
          other.note == this.note &&
          other.operationId == this.operationId &&
          other.recordedAt == this.recordedAt &&
          other.recordedBy == this.recordedBy);
}

class PaymentEntriesCompanion extends UpdateCompanion<PaymentEntry> {
  final Value<String> id;
  final Value<String> groupId;
  final Value<String> obligationId;
  final Value<int> amountMinor;
  final Value<String> paymentDate;
  final Value<String> method;
  final Value<String?> reference;
  final Value<String?> note;
  final Value<String> operationId;
  final Value<DateTime> recordedAt;
  final Value<String?> recordedBy;
  final Value<int> rowid;
  const PaymentEntriesCompanion({
    this.id = const Value.absent(),
    this.groupId = const Value.absent(),
    this.obligationId = const Value.absent(),
    this.amountMinor = const Value.absent(),
    this.paymentDate = const Value.absent(),
    this.method = const Value.absent(),
    this.reference = const Value.absent(),
    this.note = const Value.absent(),
    this.operationId = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.recordedBy = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PaymentEntriesCompanion.insert({
    required String id,
    required String groupId,
    required String obligationId,
    required int amountMinor,
    required String paymentDate,
    required String method,
    this.reference = const Value.absent(),
    this.note = const Value.absent(),
    required String operationId,
    required DateTime recordedAt,
    this.recordedBy = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       groupId = Value(groupId),
       obligationId = Value(obligationId),
       amountMinor = Value(amountMinor),
       paymentDate = Value(paymentDate),
       method = Value(method),
       operationId = Value(operationId),
       recordedAt = Value(recordedAt);
  static Insertable<PaymentEntry> custom({
    Expression<String>? id,
    Expression<String>? groupId,
    Expression<String>? obligationId,
    Expression<int>? amountMinor,
    Expression<String>? paymentDate,
    Expression<String>? method,
    Expression<String>? reference,
    Expression<String>? note,
    Expression<String>? operationId,
    Expression<int>? recordedAt,
    Expression<String>? recordedBy,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (groupId != null) 'group_id': groupId,
      if (obligationId != null) 'obligation_id': obligationId,
      if (amountMinor != null) 'amount_minor': amountMinor,
      if (paymentDate != null) 'payment_date': paymentDate,
      if (method != null) 'method': method,
      if (reference != null) 'reference': reference,
      if (note != null) 'note': note,
      if (operationId != null) 'operation_id': operationId,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (recordedBy != null) 'recorded_by': recordedBy,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PaymentEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? groupId,
    Value<String>? obligationId,
    Value<int>? amountMinor,
    Value<String>? paymentDate,
    Value<String>? method,
    Value<String?>? reference,
    Value<String?>? note,
    Value<String>? operationId,
    Value<DateTime>? recordedAt,
    Value<String?>? recordedBy,
    Value<int>? rowid,
  }) {
    return PaymentEntriesCompanion(
      id: id ?? this.id,
      groupId: groupId ?? this.groupId,
      obligationId: obligationId ?? this.obligationId,
      amountMinor: amountMinor ?? this.amountMinor,
      paymentDate: paymentDate ?? this.paymentDate,
      method: method ?? this.method,
      reference: reference ?? this.reference,
      note: note ?? this.note,
      operationId: operationId ?? this.operationId,
      recordedAt: recordedAt ?? this.recordedAt,
      recordedBy: recordedBy ?? this.recordedBy,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (obligationId.present) {
      map['obligation_id'] = Variable<String>(obligationId.value);
    }
    if (amountMinor.present) {
      map['amount_minor'] = Variable<int>(amountMinor.value);
    }
    if (paymentDate.present) {
      map['payment_date'] = Variable<String>(paymentDate.value);
    }
    if (method.present) {
      map['method'] = Variable<String>(method.value);
    }
    if (reference.present) {
      map['reference'] = Variable<String>(reference.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (operationId.present) {
      map['operation_id'] = Variable<String>(operationId.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<int>(
        $PaymentEntriesTable.$converterrecordedAt.toSql(recordedAt.value),
      );
    }
    if (recordedBy.present) {
      map['recorded_by'] = Variable<String>(recordedBy.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaymentEntriesCompanion(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('obligationId: $obligationId, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('paymentDate: $paymentDate, ')
          ..write('method: $method, ')
          ..write('reference: $reference, ')
          ..write('note: $note, ')
          ..write('operationId: $operationId, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('recordedBy: $recordedBy, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PaymentReversalsTable extends PaymentReversals
    with TableInfo<$PaymentReversalsTable, PaymentReversal> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PaymentReversalsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES "groups" (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _paymentEntryIdMeta = const VerificationMeta(
    'paymentEntryId',
  );
  @override
  late final GeneratedColumn<String> paymentEntryId = GeneratedColumn<String>(
    'payment_entry_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES payment_entries (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operationIdMeta = const VerificationMeta(
    'operationId',
  );
  @override
  late final GeneratedColumn<String> operationId = GeneratedColumn<String>(
    'operation_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> recordedAt =
      GeneratedColumn<int>(
        'recorded_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($PaymentReversalsTable.$converterrecordedAt);
  static const VerificationMeta _recordedByMeta = const VerificationMeta(
    'recordedBy',
  );
  @override
  late final GeneratedColumn<String> recordedBy = GeneratedColumn<String>(
    'recorded_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    groupId,
    paymentEntryId,
    reason,
    operationId,
    recordedAt,
    recordedBy,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payment_reversals';
  @override
  VerificationContext validateIntegrity(
    Insertable<PaymentReversal> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('payment_entry_id')) {
      context.handle(
        _paymentEntryIdMeta,
        paymentEntryId.isAcceptableOrUnknown(
          data['payment_entry_id']!,
          _paymentEntryIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_paymentEntryIdMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonMeta);
    }
    if (data.containsKey('operation_id')) {
      context.handle(
        _operationIdMeta,
        operationId.isAcceptableOrUnknown(
          data['operation_id']!,
          _operationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_operationIdMeta);
    }
    if (data.containsKey('recorded_by')) {
      context.handle(
        _recordedByMeta,
        recordedBy.isAcceptableOrUnknown(data['recorded_by']!, _recordedByMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PaymentReversal map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PaymentReversal(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_id'],
      )!,
      paymentEntryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_entry_id'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      )!,
      operationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation_id'],
      )!,
      recordedAt: $PaymentReversalsTable.$converterrecordedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}recorded_at'],
        )!,
      ),
      recordedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recorded_by'],
      ),
    );
  }

  @override
  $PaymentReversalsTable createAlias(String alias) {
    return $PaymentReversalsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $converterrecordedAt =
      const UtcDateTimeConverter();
}

class PaymentReversal extends DataClass implements Insertable<PaymentReversal> {
  final String id;
  final String groupId;
  final String paymentEntryId;
  final String reason;
  final String operationId;
  final DateTime recordedAt;
  final String? recordedBy;
  const PaymentReversal({
    required this.id,
    required this.groupId,
    required this.paymentEntryId,
    required this.reason,
    required this.operationId,
    required this.recordedAt,
    this.recordedBy,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['group_id'] = Variable<String>(groupId);
    map['payment_entry_id'] = Variable<String>(paymentEntryId);
    map['reason'] = Variable<String>(reason);
    map['operation_id'] = Variable<String>(operationId);
    {
      map['recorded_at'] = Variable<int>(
        $PaymentReversalsTable.$converterrecordedAt.toSql(recordedAt),
      );
    }
    if (!nullToAbsent || recordedBy != null) {
      map['recorded_by'] = Variable<String>(recordedBy);
    }
    return map;
  }

  PaymentReversalsCompanion toCompanion(bool nullToAbsent) {
    return PaymentReversalsCompanion(
      id: Value(id),
      groupId: Value(groupId),
      paymentEntryId: Value(paymentEntryId),
      reason: Value(reason),
      operationId: Value(operationId),
      recordedAt: Value(recordedAt),
      recordedBy: recordedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(recordedBy),
    );
  }

  factory PaymentReversal.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PaymentReversal(
      id: serializer.fromJson<String>(json['id']),
      groupId: serializer.fromJson<String>(json['groupId']),
      paymentEntryId: serializer.fromJson<String>(json['paymentEntryId']),
      reason: serializer.fromJson<String>(json['reason']),
      operationId: serializer.fromJson<String>(json['operationId']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
      recordedBy: serializer.fromJson<String?>(json['recordedBy']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'groupId': serializer.toJson<String>(groupId),
      'paymentEntryId': serializer.toJson<String>(paymentEntryId),
      'reason': serializer.toJson<String>(reason),
      'operationId': serializer.toJson<String>(operationId),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
      'recordedBy': serializer.toJson<String?>(recordedBy),
    };
  }

  PaymentReversal copyWith({
    String? id,
    String? groupId,
    String? paymentEntryId,
    String? reason,
    String? operationId,
    DateTime? recordedAt,
    Value<String?> recordedBy = const Value.absent(),
  }) => PaymentReversal(
    id: id ?? this.id,
    groupId: groupId ?? this.groupId,
    paymentEntryId: paymentEntryId ?? this.paymentEntryId,
    reason: reason ?? this.reason,
    operationId: operationId ?? this.operationId,
    recordedAt: recordedAt ?? this.recordedAt,
    recordedBy: recordedBy.present ? recordedBy.value : this.recordedBy,
  );
  PaymentReversal copyWithCompanion(PaymentReversalsCompanion data) {
    return PaymentReversal(
      id: data.id.present ? data.id.value : this.id,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      paymentEntryId: data.paymentEntryId.present
          ? data.paymentEntryId.value
          : this.paymentEntryId,
      reason: data.reason.present ? data.reason.value : this.reason,
      operationId: data.operationId.present
          ? data.operationId.value
          : this.operationId,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
      recordedBy: data.recordedBy.present
          ? data.recordedBy.value
          : this.recordedBy,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PaymentReversal(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('paymentEntryId: $paymentEntryId, ')
          ..write('reason: $reason, ')
          ..write('operationId: $operationId, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('recordedBy: $recordedBy')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    groupId,
    paymentEntryId,
    reason,
    operationId,
    recordedAt,
    recordedBy,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PaymentReversal &&
          other.id == this.id &&
          other.groupId == this.groupId &&
          other.paymentEntryId == this.paymentEntryId &&
          other.reason == this.reason &&
          other.operationId == this.operationId &&
          other.recordedAt == this.recordedAt &&
          other.recordedBy == this.recordedBy);
}

class PaymentReversalsCompanion extends UpdateCompanion<PaymentReversal> {
  final Value<String> id;
  final Value<String> groupId;
  final Value<String> paymentEntryId;
  final Value<String> reason;
  final Value<String> operationId;
  final Value<DateTime> recordedAt;
  final Value<String?> recordedBy;
  final Value<int> rowid;
  const PaymentReversalsCompanion({
    this.id = const Value.absent(),
    this.groupId = const Value.absent(),
    this.paymentEntryId = const Value.absent(),
    this.reason = const Value.absent(),
    this.operationId = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.recordedBy = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PaymentReversalsCompanion.insert({
    required String id,
    required String groupId,
    required String paymentEntryId,
    required String reason,
    required String operationId,
    required DateTime recordedAt,
    this.recordedBy = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       groupId = Value(groupId),
       paymentEntryId = Value(paymentEntryId),
       reason = Value(reason),
       operationId = Value(operationId),
       recordedAt = Value(recordedAt);
  static Insertable<PaymentReversal> custom({
    Expression<String>? id,
    Expression<String>? groupId,
    Expression<String>? paymentEntryId,
    Expression<String>? reason,
    Expression<String>? operationId,
    Expression<int>? recordedAt,
    Expression<String>? recordedBy,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (groupId != null) 'group_id': groupId,
      if (paymentEntryId != null) 'payment_entry_id': paymentEntryId,
      if (reason != null) 'reason': reason,
      if (operationId != null) 'operation_id': operationId,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (recordedBy != null) 'recorded_by': recordedBy,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PaymentReversalsCompanion copyWith({
    Value<String>? id,
    Value<String>? groupId,
    Value<String>? paymentEntryId,
    Value<String>? reason,
    Value<String>? operationId,
    Value<DateTime>? recordedAt,
    Value<String?>? recordedBy,
    Value<int>? rowid,
  }) {
    return PaymentReversalsCompanion(
      id: id ?? this.id,
      groupId: groupId ?? this.groupId,
      paymentEntryId: paymentEntryId ?? this.paymentEntryId,
      reason: reason ?? this.reason,
      operationId: operationId ?? this.operationId,
      recordedAt: recordedAt ?? this.recordedAt,
      recordedBy: recordedBy ?? this.recordedBy,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (paymentEntryId.present) {
      map['payment_entry_id'] = Variable<String>(paymentEntryId.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (operationId.present) {
      map['operation_id'] = Variable<String>(operationId.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<int>(
        $PaymentReversalsTable.$converterrecordedAt.toSql(recordedAt.value),
      );
    }
    if (recordedBy.present) {
      map['recorded_by'] = Variable<String>(recordedBy.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaymentReversalsCompanion(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('paymentEntryId: $paymentEntryId, ')
          ..write('reason: $reason, ')
          ..write('operationId: $operationId, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('recordedBy: $recordedBy, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PayoutAssignmentsTable extends PayoutAssignments
    with TableInfo<$PayoutAssignmentsTable, PayoutAssignment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PayoutAssignmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES "groups" (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _periodIdMeta = const VerificationMeta(
    'periodId',
  );
  @override
  late final GeneratedColumn<String> periodId = GeneratedColumn<String>(
    'period_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES contribution_periods (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _memberIdMeta = const VerificationMeta(
    'memberId',
  );
  @override
  late final GeneratedColumn<String> memberId = GeneratedColumn<String>(
    'member_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES memberships (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _sequenceNumberMeta = const VerificationMeta(
    'sequenceNumber',
  );
  @override
  late final GeneratedColumn<int> sequenceNumber = GeneratedColumn<int>(
    'sequence_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> confirmedAt =
      GeneratedColumn<int>(
        'confirmed_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($PayoutAssignmentsTable.$converterconfirmedAt);
  @override
  List<GeneratedColumn> get $columns => [
    groupId,
    periodId,
    memberId,
    sequenceNumber,
    confirmedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payout_assignments';
  @override
  VerificationContext validateIntegrity(
    Insertable<PayoutAssignment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('period_id')) {
      context.handle(
        _periodIdMeta,
        periodId.isAcceptableOrUnknown(data['period_id']!, _periodIdMeta),
      );
    } else if (isInserting) {
      context.missing(_periodIdMeta);
    }
    if (data.containsKey('member_id')) {
      context.handle(
        _memberIdMeta,
        memberId.isAcceptableOrUnknown(data['member_id']!, _memberIdMeta),
      );
    } else if (isInserting) {
      context.missing(_memberIdMeta);
    }
    if (data.containsKey('sequence_number')) {
      context.handle(
        _sequenceNumberMeta,
        sequenceNumber.isAcceptableOrUnknown(
          data['sequence_number']!,
          _sequenceNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sequenceNumberMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {groupId, periodId};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {groupId, memberId},
    {groupId, sequenceNumber},
  ];
  @override
  PayoutAssignment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PayoutAssignment(
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_id'],
      )!,
      periodId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}period_id'],
      )!,
      memberId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}member_id'],
      )!,
      sequenceNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sequence_number'],
      )!,
      confirmedAt: $PayoutAssignmentsTable.$converterconfirmedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}confirmed_at'],
        )!,
      ),
    );
  }

  @override
  $PayoutAssignmentsTable createAlias(String alias) {
    return $PayoutAssignmentsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $converterconfirmedAt =
      const UtcDateTimeConverter();
}

class PayoutAssignment extends DataClass
    implements Insertable<PayoutAssignment> {
  final String groupId;
  final String periodId;
  final String memberId;
  final int sequenceNumber;
  final DateTime confirmedAt;
  const PayoutAssignment({
    required this.groupId,
    required this.periodId,
    required this.memberId,
    required this.sequenceNumber,
    required this.confirmedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['group_id'] = Variable<String>(groupId);
    map['period_id'] = Variable<String>(periodId);
    map['member_id'] = Variable<String>(memberId);
    map['sequence_number'] = Variable<int>(sequenceNumber);
    {
      map['confirmed_at'] = Variable<int>(
        $PayoutAssignmentsTable.$converterconfirmedAt.toSql(confirmedAt),
      );
    }
    return map;
  }

  PayoutAssignmentsCompanion toCompanion(bool nullToAbsent) {
    return PayoutAssignmentsCompanion(
      groupId: Value(groupId),
      periodId: Value(periodId),
      memberId: Value(memberId),
      sequenceNumber: Value(sequenceNumber),
      confirmedAt: Value(confirmedAt),
    );
  }

  factory PayoutAssignment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PayoutAssignment(
      groupId: serializer.fromJson<String>(json['groupId']),
      periodId: serializer.fromJson<String>(json['periodId']),
      memberId: serializer.fromJson<String>(json['memberId']),
      sequenceNumber: serializer.fromJson<int>(json['sequenceNumber']),
      confirmedAt: serializer.fromJson<DateTime>(json['confirmedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'groupId': serializer.toJson<String>(groupId),
      'periodId': serializer.toJson<String>(periodId),
      'memberId': serializer.toJson<String>(memberId),
      'sequenceNumber': serializer.toJson<int>(sequenceNumber),
      'confirmedAt': serializer.toJson<DateTime>(confirmedAt),
    };
  }

  PayoutAssignment copyWith({
    String? groupId,
    String? periodId,
    String? memberId,
    int? sequenceNumber,
    DateTime? confirmedAt,
  }) => PayoutAssignment(
    groupId: groupId ?? this.groupId,
    periodId: periodId ?? this.periodId,
    memberId: memberId ?? this.memberId,
    sequenceNumber: sequenceNumber ?? this.sequenceNumber,
    confirmedAt: confirmedAt ?? this.confirmedAt,
  );
  PayoutAssignment copyWithCompanion(PayoutAssignmentsCompanion data) {
    return PayoutAssignment(
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      periodId: data.periodId.present ? data.periodId.value : this.periodId,
      memberId: data.memberId.present ? data.memberId.value : this.memberId,
      sequenceNumber: data.sequenceNumber.present
          ? data.sequenceNumber.value
          : this.sequenceNumber,
      confirmedAt: data.confirmedAt.present
          ? data.confirmedAt.value
          : this.confirmedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PayoutAssignment(')
          ..write('groupId: $groupId, ')
          ..write('periodId: $periodId, ')
          ..write('memberId: $memberId, ')
          ..write('sequenceNumber: $sequenceNumber, ')
          ..write('confirmedAt: $confirmedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(groupId, periodId, memberId, sequenceNumber, confirmedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PayoutAssignment &&
          other.groupId == this.groupId &&
          other.periodId == this.periodId &&
          other.memberId == this.memberId &&
          other.sequenceNumber == this.sequenceNumber &&
          other.confirmedAt == this.confirmedAt);
}

class PayoutAssignmentsCompanion extends UpdateCompanion<PayoutAssignment> {
  final Value<String> groupId;
  final Value<String> periodId;
  final Value<String> memberId;
  final Value<int> sequenceNumber;
  final Value<DateTime> confirmedAt;
  final Value<int> rowid;
  const PayoutAssignmentsCompanion({
    this.groupId = const Value.absent(),
    this.periodId = const Value.absent(),
    this.memberId = const Value.absent(),
    this.sequenceNumber = const Value.absent(),
    this.confirmedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PayoutAssignmentsCompanion.insert({
    required String groupId,
    required String periodId,
    required String memberId,
    required int sequenceNumber,
    required DateTime confirmedAt,
    this.rowid = const Value.absent(),
  }) : groupId = Value(groupId),
       periodId = Value(periodId),
       memberId = Value(memberId),
       sequenceNumber = Value(sequenceNumber),
       confirmedAt = Value(confirmedAt);
  static Insertable<PayoutAssignment> custom({
    Expression<String>? groupId,
    Expression<String>? periodId,
    Expression<String>? memberId,
    Expression<int>? sequenceNumber,
    Expression<int>? confirmedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (groupId != null) 'group_id': groupId,
      if (periodId != null) 'period_id': periodId,
      if (memberId != null) 'member_id': memberId,
      if (sequenceNumber != null) 'sequence_number': sequenceNumber,
      if (confirmedAt != null) 'confirmed_at': confirmedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PayoutAssignmentsCompanion copyWith({
    Value<String>? groupId,
    Value<String>? periodId,
    Value<String>? memberId,
    Value<int>? sequenceNumber,
    Value<DateTime>? confirmedAt,
    Value<int>? rowid,
  }) {
    return PayoutAssignmentsCompanion(
      groupId: groupId ?? this.groupId,
      periodId: periodId ?? this.periodId,
      memberId: memberId ?? this.memberId,
      sequenceNumber: sequenceNumber ?? this.sequenceNumber,
      confirmedAt: confirmedAt ?? this.confirmedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (periodId.present) {
      map['period_id'] = Variable<String>(periodId.value);
    }
    if (memberId.present) {
      map['member_id'] = Variable<String>(memberId.value);
    }
    if (sequenceNumber.present) {
      map['sequence_number'] = Variable<int>(sequenceNumber.value);
    }
    if (confirmedAt.present) {
      map['confirmed_at'] = Variable<int>(
        $PayoutAssignmentsTable.$converterconfirmedAt.toSql(confirmedAt.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PayoutAssignmentsCompanion(')
          ..write('groupId: $groupId, ')
          ..write('periodId: $periodId, ')
          ..write('memberId: $memberId, ')
          ..write('sequenceNumber: $sequenceNumber, ')
          ..write('confirmedAt: $confirmedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PayoutsTable extends Payouts with TableInfo<$PayoutsTable, Payout> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PayoutsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES "groups" (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _periodIdMeta = const VerificationMeta(
    'periodId',
  );
  @override
  late final GeneratedColumn<String> periodId = GeneratedColumn<String>(
    'period_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES contribution_periods (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _memberIdMeta = const VerificationMeta(
    'memberId',
  );
  @override
  late final GeneratedColumn<String> memberId = GeneratedColumn<String>(
    'member_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES memberships (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _amountMinorMeta = const VerificationMeta(
    'amountMinor',
  );
  @override
  late final GeneratedColumn<int> amountMinor = GeneratedColumn<int>(
    'amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payoutDateMeta = const VerificationMeta(
    'payoutDate',
  );
  @override
  late final GeneratedColumn<String> payoutDate = GeneratedColumn<String>(
    'payout_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _methodMeta = const VerificationMeta('method');
  @override
  late final GeneratedColumn<String> method = GeneratedColumn<String>(
    'method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _referenceMeta = const VerificationMeta(
    'reference',
  );
  @override
  late final GeneratedColumn<String> reference = GeneratedColumn<String>(
    'reference',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _operationIdMeta = const VerificationMeta(
    'operationId',
  );
  @override
  late final GeneratedColumn<String> operationId = GeneratedColumn<String>(
    'operation_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> recordedAt =
      GeneratedColumn<int>(
        'recorded_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($PayoutsTable.$converterrecordedAt);
  static const VerificationMeta _recordedByMeta = const VerificationMeta(
    'recordedBy',
  );
  @override
  late final GeneratedColumn<String> recordedBy = GeneratedColumn<String>(
    'recorded_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    groupId,
    periodId,
    memberId,
    amountMinor,
    payoutDate,
    method,
    reference,
    note,
    operationId,
    recordedAt,
    recordedBy,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payouts';
  @override
  VerificationContext validateIntegrity(
    Insertable<Payout> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('period_id')) {
      context.handle(
        _periodIdMeta,
        periodId.isAcceptableOrUnknown(data['period_id']!, _periodIdMeta),
      );
    } else if (isInserting) {
      context.missing(_periodIdMeta);
    }
    if (data.containsKey('member_id')) {
      context.handle(
        _memberIdMeta,
        memberId.isAcceptableOrUnknown(data['member_id']!, _memberIdMeta),
      );
    } else if (isInserting) {
      context.missing(_memberIdMeta);
    }
    if (data.containsKey('amount_minor')) {
      context.handle(
        _amountMinorMeta,
        amountMinor.isAcceptableOrUnknown(
          data['amount_minor']!,
          _amountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountMinorMeta);
    }
    if (data.containsKey('payout_date')) {
      context.handle(
        _payoutDateMeta,
        payoutDate.isAcceptableOrUnknown(data['payout_date']!, _payoutDateMeta),
      );
    } else if (isInserting) {
      context.missing(_payoutDateMeta);
    }
    if (data.containsKey('method')) {
      context.handle(
        _methodMeta,
        method.isAcceptableOrUnknown(data['method']!, _methodMeta),
      );
    } else if (isInserting) {
      context.missing(_methodMeta);
    }
    if (data.containsKey('reference')) {
      context.handle(
        _referenceMeta,
        reference.isAcceptableOrUnknown(data['reference']!, _referenceMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('operation_id')) {
      context.handle(
        _operationIdMeta,
        operationId.isAcceptableOrUnknown(
          data['operation_id']!,
          _operationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_operationIdMeta);
    }
    if (data.containsKey('recorded_by')) {
      context.handle(
        _recordedByMeta,
        recordedBy.isAcceptableOrUnknown(data['recorded_by']!, _recordedByMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {groupId, periodId},
    {groupId, memberId},
  ];
  @override
  Payout map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Payout(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_id'],
      )!,
      periodId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}period_id'],
      )!,
      memberId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}member_id'],
      )!,
      amountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_minor'],
      )!,
      payoutDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payout_date'],
      )!,
      method: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}method'],
      )!,
      reference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      operationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation_id'],
      )!,
      recordedAt: $PayoutsTable.$converterrecordedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}recorded_at'],
        )!,
      ),
      recordedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recorded_by'],
      ),
    );
  }

  @override
  $PayoutsTable createAlias(String alias) {
    return $PayoutsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $converterrecordedAt =
      const UtcDateTimeConverter();
}

class Payout extends DataClass implements Insertable<Payout> {
  final String id;
  final String groupId;
  final String periodId;
  final String memberId;
  final int amountMinor;
  final String payoutDate;
  final String method;
  final String? reference;
  final String? note;
  final String operationId;
  final DateTime recordedAt;
  final String? recordedBy;
  const Payout({
    required this.id,
    required this.groupId,
    required this.periodId,
    required this.memberId,
    required this.amountMinor,
    required this.payoutDate,
    required this.method,
    this.reference,
    this.note,
    required this.operationId,
    required this.recordedAt,
    this.recordedBy,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['group_id'] = Variable<String>(groupId);
    map['period_id'] = Variable<String>(periodId);
    map['member_id'] = Variable<String>(memberId);
    map['amount_minor'] = Variable<int>(amountMinor);
    map['payout_date'] = Variable<String>(payoutDate);
    map['method'] = Variable<String>(method);
    if (!nullToAbsent || reference != null) {
      map['reference'] = Variable<String>(reference);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['operation_id'] = Variable<String>(operationId);
    {
      map['recorded_at'] = Variable<int>(
        $PayoutsTable.$converterrecordedAt.toSql(recordedAt),
      );
    }
    if (!nullToAbsent || recordedBy != null) {
      map['recorded_by'] = Variable<String>(recordedBy);
    }
    return map;
  }

  PayoutsCompanion toCompanion(bool nullToAbsent) {
    return PayoutsCompanion(
      id: Value(id),
      groupId: Value(groupId),
      periodId: Value(periodId),
      memberId: Value(memberId),
      amountMinor: Value(amountMinor),
      payoutDate: Value(payoutDate),
      method: Value(method),
      reference: reference == null && nullToAbsent
          ? const Value.absent()
          : Value(reference),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      operationId: Value(operationId),
      recordedAt: Value(recordedAt),
      recordedBy: recordedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(recordedBy),
    );
  }

  factory Payout.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Payout(
      id: serializer.fromJson<String>(json['id']),
      groupId: serializer.fromJson<String>(json['groupId']),
      periodId: serializer.fromJson<String>(json['periodId']),
      memberId: serializer.fromJson<String>(json['memberId']),
      amountMinor: serializer.fromJson<int>(json['amountMinor']),
      payoutDate: serializer.fromJson<String>(json['payoutDate']),
      method: serializer.fromJson<String>(json['method']),
      reference: serializer.fromJson<String?>(json['reference']),
      note: serializer.fromJson<String?>(json['note']),
      operationId: serializer.fromJson<String>(json['operationId']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
      recordedBy: serializer.fromJson<String?>(json['recordedBy']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'groupId': serializer.toJson<String>(groupId),
      'periodId': serializer.toJson<String>(periodId),
      'memberId': serializer.toJson<String>(memberId),
      'amountMinor': serializer.toJson<int>(amountMinor),
      'payoutDate': serializer.toJson<String>(payoutDate),
      'method': serializer.toJson<String>(method),
      'reference': serializer.toJson<String?>(reference),
      'note': serializer.toJson<String?>(note),
      'operationId': serializer.toJson<String>(operationId),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
      'recordedBy': serializer.toJson<String?>(recordedBy),
    };
  }

  Payout copyWith({
    String? id,
    String? groupId,
    String? periodId,
    String? memberId,
    int? amountMinor,
    String? payoutDate,
    String? method,
    Value<String?> reference = const Value.absent(),
    Value<String?> note = const Value.absent(),
    String? operationId,
    DateTime? recordedAt,
    Value<String?> recordedBy = const Value.absent(),
  }) => Payout(
    id: id ?? this.id,
    groupId: groupId ?? this.groupId,
    periodId: periodId ?? this.periodId,
    memberId: memberId ?? this.memberId,
    amountMinor: amountMinor ?? this.amountMinor,
    payoutDate: payoutDate ?? this.payoutDate,
    method: method ?? this.method,
    reference: reference.present ? reference.value : this.reference,
    note: note.present ? note.value : this.note,
    operationId: operationId ?? this.operationId,
    recordedAt: recordedAt ?? this.recordedAt,
    recordedBy: recordedBy.present ? recordedBy.value : this.recordedBy,
  );
  Payout copyWithCompanion(PayoutsCompanion data) {
    return Payout(
      id: data.id.present ? data.id.value : this.id,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      periodId: data.periodId.present ? data.periodId.value : this.periodId,
      memberId: data.memberId.present ? data.memberId.value : this.memberId,
      amountMinor: data.amountMinor.present
          ? data.amountMinor.value
          : this.amountMinor,
      payoutDate: data.payoutDate.present
          ? data.payoutDate.value
          : this.payoutDate,
      method: data.method.present ? data.method.value : this.method,
      reference: data.reference.present ? data.reference.value : this.reference,
      note: data.note.present ? data.note.value : this.note,
      operationId: data.operationId.present
          ? data.operationId.value
          : this.operationId,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
      recordedBy: data.recordedBy.present
          ? data.recordedBy.value
          : this.recordedBy,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Payout(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('periodId: $periodId, ')
          ..write('memberId: $memberId, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('payoutDate: $payoutDate, ')
          ..write('method: $method, ')
          ..write('reference: $reference, ')
          ..write('note: $note, ')
          ..write('operationId: $operationId, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('recordedBy: $recordedBy')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    groupId,
    periodId,
    memberId,
    amountMinor,
    payoutDate,
    method,
    reference,
    note,
    operationId,
    recordedAt,
    recordedBy,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Payout &&
          other.id == this.id &&
          other.groupId == this.groupId &&
          other.periodId == this.periodId &&
          other.memberId == this.memberId &&
          other.amountMinor == this.amountMinor &&
          other.payoutDate == this.payoutDate &&
          other.method == this.method &&
          other.reference == this.reference &&
          other.note == this.note &&
          other.operationId == this.operationId &&
          other.recordedAt == this.recordedAt &&
          other.recordedBy == this.recordedBy);
}

class PayoutsCompanion extends UpdateCompanion<Payout> {
  final Value<String> id;
  final Value<String> groupId;
  final Value<String> periodId;
  final Value<String> memberId;
  final Value<int> amountMinor;
  final Value<String> payoutDate;
  final Value<String> method;
  final Value<String?> reference;
  final Value<String?> note;
  final Value<String> operationId;
  final Value<DateTime> recordedAt;
  final Value<String?> recordedBy;
  final Value<int> rowid;
  const PayoutsCompanion({
    this.id = const Value.absent(),
    this.groupId = const Value.absent(),
    this.periodId = const Value.absent(),
    this.memberId = const Value.absent(),
    this.amountMinor = const Value.absent(),
    this.payoutDate = const Value.absent(),
    this.method = const Value.absent(),
    this.reference = const Value.absent(),
    this.note = const Value.absent(),
    this.operationId = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.recordedBy = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PayoutsCompanion.insert({
    required String id,
    required String groupId,
    required String periodId,
    required String memberId,
    required int amountMinor,
    required String payoutDate,
    required String method,
    this.reference = const Value.absent(),
    this.note = const Value.absent(),
    required String operationId,
    required DateTime recordedAt,
    this.recordedBy = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       groupId = Value(groupId),
       periodId = Value(periodId),
       memberId = Value(memberId),
       amountMinor = Value(amountMinor),
       payoutDate = Value(payoutDate),
       method = Value(method),
       operationId = Value(operationId),
       recordedAt = Value(recordedAt);
  static Insertable<Payout> custom({
    Expression<String>? id,
    Expression<String>? groupId,
    Expression<String>? periodId,
    Expression<String>? memberId,
    Expression<int>? amountMinor,
    Expression<String>? payoutDate,
    Expression<String>? method,
    Expression<String>? reference,
    Expression<String>? note,
    Expression<String>? operationId,
    Expression<int>? recordedAt,
    Expression<String>? recordedBy,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (groupId != null) 'group_id': groupId,
      if (periodId != null) 'period_id': periodId,
      if (memberId != null) 'member_id': memberId,
      if (amountMinor != null) 'amount_minor': amountMinor,
      if (payoutDate != null) 'payout_date': payoutDate,
      if (method != null) 'method': method,
      if (reference != null) 'reference': reference,
      if (note != null) 'note': note,
      if (operationId != null) 'operation_id': operationId,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (recordedBy != null) 'recorded_by': recordedBy,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PayoutsCompanion copyWith({
    Value<String>? id,
    Value<String>? groupId,
    Value<String>? periodId,
    Value<String>? memberId,
    Value<int>? amountMinor,
    Value<String>? payoutDate,
    Value<String>? method,
    Value<String?>? reference,
    Value<String?>? note,
    Value<String>? operationId,
    Value<DateTime>? recordedAt,
    Value<String?>? recordedBy,
    Value<int>? rowid,
  }) {
    return PayoutsCompanion(
      id: id ?? this.id,
      groupId: groupId ?? this.groupId,
      periodId: periodId ?? this.periodId,
      memberId: memberId ?? this.memberId,
      amountMinor: amountMinor ?? this.amountMinor,
      payoutDate: payoutDate ?? this.payoutDate,
      method: method ?? this.method,
      reference: reference ?? this.reference,
      note: note ?? this.note,
      operationId: operationId ?? this.operationId,
      recordedAt: recordedAt ?? this.recordedAt,
      recordedBy: recordedBy ?? this.recordedBy,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (periodId.present) {
      map['period_id'] = Variable<String>(periodId.value);
    }
    if (memberId.present) {
      map['member_id'] = Variable<String>(memberId.value);
    }
    if (amountMinor.present) {
      map['amount_minor'] = Variable<int>(amountMinor.value);
    }
    if (payoutDate.present) {
      map['payout_date'] = Variable<String>(payoutDate.value);
    }
    if (method.present) {
      map['method'] = Variable<String>(method.value);
    }
    if (reference.present) {
      map['reference'] = Variable<String>(reference.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (operationId.present) {
      map['operation_id'] = Variable<String>(operationId.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<int>(
        $PayoutsTable.$converterrecordedAt.toSql(recordedAt.value),
      );
    }
    if (recordedBy.present) {
      map['recorded_by'] = Variable<String>(recordedBy.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PayoutsCompanion(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('periodId: $periodId, ')
          ..write('memberId: $memberId, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('payoutDate: $payoutDate, ')
          ..write('method: $method, ')
          ..write('reference: $reference, ')
          ..write('note: $note, ')
          ..write('operationId: $operationId, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('recordedBy: $recordedBy, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $EqubGroupsTable equbGroups = $EqubGroupsTable(this);
  late final $AuditEventsTable auditEvents = $AuditEventsTable(this);
  late final $MembershipsTable memberships = $MembershipsTable(this);
  late final $ContributionPeriodsTable contributionPeriods =
      $ContributionPeriodsTable(this);
  late final $ObligationsTable obligations = $ObligationsTable(this);
  late final $PaymentEntriesTable paymentEntries = $PaymentEntriesTable(this);
  late final $PaymentReversalsTable paymentReversals = $PaymentReversalsTable(
    this,
  );
  late final $PayoutAssignmentsTable payoutAssignments =
      $PayoutAssignmentsTable(this);
  late final $PayoutsTable payouts = $PayoutsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    equbGroups,
    auditEvents,
    memberships,
    contributionPeriods,
    obligations,
    paymentEntries,
    paymentReversals,
    payoutAssignments,
    payouts,
  ];
}

typedef $$EqubGroupsTableCreateCompanionBuilder =
    EqubGroupsCompanion Function({
      required String id,
      required String name,
      Value<String?> description,
      Value<String?> rules,
      Value<String> currencyCode,
      required int contributionAmountMinor,
      required String contributionFrequency,
      Value<int?> customIntervalDays,
      required String payoutFrequency,
      required String rotationMethod,
      required int memberLimit,
      required String startDate,
      required String firstDueDate,
      Value<String> timeZone,
      Value<String> status,
      Value<String?> createdBy,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> version,
      Value<int> rowid,
    });
typedef $$EqubGroupsTableUpdateCompanionBuilder =
    EqubGroupsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String?> description,
      Value<String?> rules,
      Value<String> currencyCode,
      Value<int> contributionAmountMinor,
      Value<String> contributionFrequency,
      Value<int?> customIntervalDays,
      Value<String> payoutFrequency,
      Value<String> rotationMethod,
      Value<int> memberLimit,
      Value<String> startDate,
      Value<String> firstDueDate,
      Value<String> timeZone,
      Value<String> status,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> version,
      Value<int> rowid,
    });

final class $$EqubGroupsTableReferences
    extends BaseReferences<_$AppDatabase, $EqubGroupsTable, EqubGroup> {
  $$EqubGroupsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$AuditEventsTable, List<AuditEvent>>
  _auditEventsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.auditEvents,
    aliasName: $_aliasNameGenerator(db.equbGroups.id, db.auditEvents.groupId),
  );

  $$AuditEventsTableProcessedTableManager get auditEventsRefs {
    final manager = $$AuditEventsTableTableManager(
      $_db,
      $_db.auditEvents,
    ).filter((f) => f.groupId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_auditEventsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MembershipsTable, List<Membership>>
  _membershipsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.memberships,
    aliasName: $_aliasNameGenerator(db.equbGroups.id, db.memberships.groupId),
  );

  $$MembershipsTableProcessedTableManager get membershipsRefs {
    final manager = $$MembershipsTableTableManager(
      $_db,
      $_db.memberships,
    ).filter((f) => f.groupId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_membershipsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ContributionPeriodsTable,
    List<ContributionPeriod>
  >
  _contributionPeriodsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.contributionPeriods,
        aliasName: $_aliasNameGenerator(
          db.equbGroups.id,
          db.contributionPeriods.groupId,
        ),
      );

  $$ContributionPeriodsTableProcessedTableManager get contributionPeriodsRefs {
    final manager = $$ContributionPeriodsTableTableManager(
      $_db,
      $_db.contributionPeriods,
    ).filter((f) => f.groupId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _contributionPeriodsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ObligationsTable, List<Obligation>>
  _obligationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.obligations,
    aliasName: $_aliasNameGenerator(db.equbGroups.id, db.obligations.groupId),
  );

  $$ObligationsTableProcessedTableManager get obligationsRefs {
    final manager = $$ObligationsTableTableManager(
      $_db,
      $_db.obligations,
    ).filter((f) => f.groupId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_obligationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PaymentEntriesTable, List<PaymentEntry>>
  _paymentEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.paymentEntries,
    aliasName: $_aliasNameGenerator(
      db.equbGroups.id,
      db.paymentEntries.groupId,
    ),
  );

  $$PaymentEntriesTableProcessedTableManager get paymentEntriesRefs {
    final manager = $$PaymentEntriesTableTableManager(
      $_db,
      $_db.paymentEntries,
    ).filter((f) => f.groupId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_paymentEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PaymentReversalsTable, List<PaymentReversal>>
  _paymentReversalsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.paymentReversals,
    aliasName: $_aliasNameGenerator(
      db.equbGroups.id,
      db.paymentReversals.groupId,
    ),
  );

  $$PaymentReversalsTableProcessedTableManager get paymentReversalsRefs {
    final manager = $$PaymentReversalsTableTableManager(
      $_db,
      $_db.paymentReversals,
    ).filter((f) => f.groupId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _paymentReversalsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PayoutAssignmentsTable, List<PayoutAssignment>>
  _payoutAssignmentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.payoutAssignments,
        aliasName: $_aliasNameGenerator(
          db.equbGroups.id,
          db.payoutAssignments.groupId,
        ),
      );

  $$PayoutAssignmentsTableProcessedTableManager get payoutAssignmentsRefs {
    final manager = $$PayoutAssignmentsTableTableManager(
      $_db,
      $_db.payoutAssignments,
    ).filter((f) => f.groupId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _payoutAssignmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PayoutsTable, List<Payout>> _payoutsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.payouts,
    aliasName: $_aliasNameGenerator(db.equbGroups.id, db.payouts.groupId),
  );

  $$PayoutsTableProcessedTableManager get payoutsRefs {
    final manager = $$PayoutsTableTableManager(
      $_db,
      $_db.payouts,
    ).filter((f) => f.groupId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_payoutsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$EqubGroupsTableFilterComposer
    extends Composer<_$AppDatabase, $EqubGroupsTable> {
  $$EqubGroupsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rules => $composableBuilder(
    column: $table.rules,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contributionAmountMinor => $composableBuilder(
    column: $table.contributionAmountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contributionFrequency => $composableBuilder(
    column: $table.contributionFrequency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get customIntervalDays => $composableBuilder(
    column: $table.customIntervalDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payoutFrequency => $composableBuilder(
    column: $table.payoutFrequency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rotationMethod => $composableBuilder(
    column: $table.rotationMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get memberLimit => $composableBuilder(
    column: $table.memberLimit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get firstDueDate => $composableBuilder(
    column: $table.firstDueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timeZone => $composableBuilder(
    column: $table.timeZone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> auditEventsRefs(
    Expression<bool> Function($$AuditEventsTableFilterComposer f) f,
  ) {
    final $$AuditEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.auditEvents,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AuditEventsTableFilterComposer(
            $db: $db,
            $table: $db.auditEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> membershipsRefs(
    Expression<bool> Function($$MembershipsTableFilterComposer f) f,
  ) {
    final $$MembershipsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.memberships,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MembershipsTableFilterComposer(
            $db: $db,
            $table: $db.memberships,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> contributionPeriodsRefs(
    Expression<bool> Function($$ContributionPeriodsTableFilterComposer f) f,
  ) {
    final $$ContributionPeriodsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contributionPeriods,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContributionPeriodsTableFilterComposer(
            $db: $db,
            $table: $db.contributionPeriods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> obligationsRefs(
    Expression<bool> Function($$ObligationsTableFilterComposer f) f,
  ) {
    final $$ObligationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.obligations,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ObligationsTableFilterComposer(
            $db: $db,
            $table: $db.obligations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> paymentEntriesRefs(
    Expression<bool> Function($$PaymentEntriesTableFilterComposer f) f,
  ) {
    final $$PaymentEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.paymentEntries,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentEntriesTableFilterComposer(
            $db: $db,
            $table: $db.paymentEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> paymentReversalsRefs(
    Expression<bool> Function($$PaymentReversalsTableFilterComposer f) f,
  ) {
    final $$PaymentReversalsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.paymentReversals,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentReversalsTableFilterComposer(
            $db: $db,
            $table: $db.paymentReversals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> payoutAssignmentsRefs(
    Expression<bool> Function($$PayoutAssignmentsTableFilterComposer f) f,
  ) {
    final $$PayoutAssignmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payoutAssignments,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayoutAssignmentsTableFilterComposer(
            $db: $db,
            $table: $db.payoutAssignments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> payoutsRefs(
    Expression<bool> Function($$PayoutsTableFilterComposer f) f,
  ) {
    final $$PayoutsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payouts,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayoutsTableFilterComposer(
            $db: $db,
            $table: $db.payouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EqubGroupsTableOrderingComposer
    extends Composer<_$AppDatabase, $EqubGroupsTable> {
  $$EqubGroupsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rules => $composableBuilder(
    column: $table.rules,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contributionAmountMinor => $composableBuilder(
    column: $table.contributionAmountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contributionFrequency => $composableBuilder(
    column: $table.contributionFrequency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get customIntervalDays => $composableBuilder(
    column: $table.customIntervalDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payoutFrequency => $composableBuilder(
    column: $table.payoutFrequency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rotationMethod => $composableBuilder(
    column: $table.rotationMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get memberLimit => $composableBuilder(
    column: $table.memberLimit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get firstDueDate => $composableBuilder(
    column: $table.firstDueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timeZone => $composableBuilder(
    column: $table.timeZone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EqubGroupsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EqubGroupsTable> {
  $$EqubGroupsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rules =>
      $composableBuilder(column: $table.rules, builder: (column) => column);

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get contributionAmountMinor => $composableBuilder(
    column: $table.contributionAmountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contributionFrequency => $composableBuilder(
    column: $table.contributionFrequency,
    builder: (column) => column,
  );

  GeneratedColumn<int> get customIntervalDays => $composableBuilder(
    column: $table.customIntervalDays,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payoutFrequency => $composableBuilder(
    column: $table.payoutFrequency,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rotationMethod => $composableBuilder(
    column: $table.rotationMethod,
    builder: (column) => column,
  );

  GeneratedColumn<int> get memberLimit => $composableBuilder(
    column: $table.memberLimit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get firstDueDate => $composableBuilder(
    column: $table.firstDueDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get timeZone =>
      $composableBuilder(column: $table.timeZone, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  Expression<T> auditEventsRefs<T extends Object>(
    Expression<T> Function($$AuditEventsTableAnnotationComposer a) f,
  ) {
    final $$AuditEventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.auditEvents,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AuditEventsTableAnnotationComposer(
            $db: $db,
            $table: $db.auditEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> membershipsRefs<T extends Object>(
    Expression<T> Function($$MembershipsTableAnnotationComposer a) f,
  ) {
    final $$MembershipsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.memberships,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MembershipsTableAnnotationComposer(
            $db: $db,
            $table: $db.memberships,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> contributionPeriodsRefs<T extends Object>(
    Expression<T> Function($$ContributionPeriodsTableAnnotationComposer a) f,
  ) {
    final $$ContributionPeriodsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.contributionPeriods,
          getReferencedColumn: (t) => t.groupId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ContributionPeriodsTableAnnotationComposer(
                $db: $db,
                $table: $db.contributionPeriods,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> obligationsRefs<T extends Object>(
    Expression<T> Function($$ObligationsTableAnnotationComposer a) f,
  ) {
    final $$ObligationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.obligations,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ObligationsTableAnnotationComposer(
            $db: $db,
            $table: $db.obligations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> paymentEntriesRefs<T extends Object>(
    Expression<T> Function($$PaymentEntriesTableAnnotationComposer a) f,
  ) {
    final $$PaymentEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.paymentEntries,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.paymentEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> paymentReversalsRefs<T extends Object>(
    Expression<T> Function($$PaymentReversalsTableAnnotationComposer a) f,
  ) {
    final $$PaymentReversalsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.paymentReversals,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentReversalsTableAnnotationComposer(
            $db: $db,
            $table: $db.paymentReversals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> payoutAssignmentsRefs<T extends Object>(
    Expression<T> Function($$PayoutAssignmentsTableAnnotationComposer a) f,
  ) {
    final $$PayoutAssignmentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.payoutAssignments,
          getReferencedColumn: (t) => t.groupId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PayoutAssignmentsTableAnnotationComposer(
                $db: $db,
                $table: $db.payoutAssignments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> payoutsRefs<T extends Object>(
    Expression<T> Function($$PayoutsTableAnnotationComposer a) f,
  ) {
    final $$PayoutsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payouts,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayoutsTableAnnotationComposer(
            $db: $db,
            $table: $db.payouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EqubGroupsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EqubGroupsTable,
          EqubGroup,
          $$EqubGroupsTableFilterComposer,
          $$EqubGroupsTableOrderingComposer,
          $$EqubGroupsTableAnnotationComposer,
          $$EqubGroupsTableCreateCompanionBuilder,
          $$EqubGroupsTableUpdateCompanionBuilder,
          (EqubGroup, $$EqubGroupsTableReferences),
          EqubGroup,
          PrefetchHooks Function({
            bool auditEventsRefs,
            bool membershipsRefs,
            bool contributionPeriodsRefs,
            bool obligationsRefs,
            bool paymentEntriesRefs,
            bool paymentReversalsRefs,
            bool payoutAssignmentsRefs,
            bool payoutsRefs,
          })
        > {
  $$EqubGroupsTableTableManager(_$AppDatabase db, $EqubGroupsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EqubGroupsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EqubGroupsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EqubGroupsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> rules = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<int> contributionAmountMinor = const Value.absent(),
                Value<String> contributionFrequency = const Value.absent(),
                Value<int?> customIntervalDays = const Value.absent(),
                Value<String> payoutFrequency = const Value.absent(),
                Value<String> rotationMethod = const Value.absent(),
                Value<int> memberLimit = const Value.absent(),
                Value<String> startDate = const Value.absent(),
                Value<String> firstDueDate = const Value.absent(),
                Value<String> timeZone = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EqubGroupsCompanion(
                id: id,
                name: name,
                description: description,
                rules: rules,
                currencyCode: currencyCode,
                contributionAmountMinor: contributionAmountMinor,
                contributionFrequency: contributionFrequency,
                customIntervalDays: customIntervalDays,
                payoutFrequency: payoutFrequency,
                rotationMethod: rotationMethod,
                memberLimit: memberLimit,
                startDate: startDate,
                firstDueDate: firstDueDate,
                timeZone: timeZone,
                status: status,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                version: version,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String?> description = const Value.absent(),
                Value<String?> rules = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                required int contributionAmountMinor,
                required String contributionFrequency,
                Value<int?> customIntervalDays = const Value.absent(),
                required String payoutFrequency,
                required String rotationMethod,
                required int memberLimit,
                required String startDate,
                required String firstDueDate,
                Value<String> timeZone = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> version = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EqubGroupsCompanion.insert(
                id: id,
                name: name,
                description: description,
                rules: rules,
                currencyCode: currencyCode,
                contributionAmountMinor: contributionAmountMinor,
                contributionFrequency: contributionFrequency,
                customIntervalDays: customIntervalDays,
                payoutFrequency: payoutFrequency,
                rotationMethod: rotationMethod,
                memberLimit: memberLimit,
                startDate: startDate,
                firstDueDate: firstDueDate,
                timeZone: timeZone,
                status: status,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                version: version,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$EqubGroupsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                auditEventsRefs = false,
                membershipsRefs = false,
                contributionPeriodsRefs = false,
                obligationsRefs = false,
                paymentEntriesRefs = false,
                paymentReversalsRefs = false,
                payoutAssignmentsRefs = false,
                payoutsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (auditEventsRefs) db.auditEvents,
                    if (membershipsRefs) db.memberships,
                    if (contributionPeriodsRefs) db.contributionPeriods,
                    if (obligationsRefs) db.obligations,
                    if (paymentEntriesRefs) db.paymentEntries,
                    if (paymentReversalsRefs) db.paymentReversals,
                    if (payoutAssignmentsRefs) db.payoutAssignments,
                    if (payoutsRefs) db.payouts,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (auditEventsRefs)
                        await $_getPrefetchedData<
                          EqubGroup,
                          $EqubGroupsTable,
                          AuditEvent
                        >(
                          currentTable: table,
                          referencedTable: $$EqubGroupsTableReferences
                              ._auditEventsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EqubGroupsTableReferences(
                                db,
                                table,
                                p0,
                              ).auditEventsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.groupId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (membershipsRefs)
                        await $_getPrefetchedData<
                          EqubGroup,
                          $EqubGroupsTable,
                          Membership
                        >(
                          currentTable: table,
                          referencedTable: $$EqubGroupsTableReferences
                              ._membershipsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EqubGroupsTableReferences(
                                db,
                                table,
                                p0,
                              ).membershipsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.groupId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (contributionPeriodsRefs)
                        await $_getPrefetchedData<
                          EqubGroup,
                          $EqubGroupsTable,
                          ContributionPeriod
                        >(
                          currentTable: table,
                          referencedTable: $$EqubGroupsTableReferences
                              ._contributionPeriodsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EqubGroupsTableReferences(
                                db,
                                table,
                                p0,
                              ).contributionPeriodsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.groupId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (obligationsRefs)
                        await $_getPrefetchedData<
                          EqubGroup,
                          $EqubGroupsTable,
                          Obligation
                        >(
                          currentTable: table,
                          referencedTable: $$EqubGroupsTableReferences
                              ._obligationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EqubGroupsTableReferences(
                                db,
                                table,
                                p0,
                              ).obligationsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.groupId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (paymentEntriesRefs)
                        await $_getPrefetchedData<
                          EqubGroup,
                          $EqubGroupsTable,
                          PaymentEntry
                        >(
                          currentTable: table,
                          referencedTable: $$EqubGroupsTableReferences
                              ._paymentEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EqubGroupsTableReferences(
                                db,
                                table,
                                p0,
                              ).paymentEntriesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.groupId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (paymentReversalsRefs)
                        await $_getPrefetchedData<
                          EqubGroup,
                          $EqubGroupsTable,
                          PaymentReversal
                        >(
                          currentTable: table,
                          referencedTable: $$EqubGroupsTableReferences
                              ._paymentReversalsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EqubGroupsTableReferences(
                                db,
                                table,
                                p0,
                              ).paymentReversalsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.groupId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (payoutAssignmentsRefs)
                        await $_getPrefetchedData<
                          EqubGroup,
                          $EqubGroupsTable,
                          PayoutAssignment
                        >(
                          currentTable: table,
                          referencedTable: $$EqubGroupsTableReferences
                              ._payoutAssignmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EqubGroupsTableReferences(
                                db,
                                table,
                                p0,
                              ).payoutAssignmentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.groupId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (payoutsRefs)
                        await $_getPrefetchedData<
                          EqubGroup,
                          $EqubGroupsTable,
                          Payout
                        >(
                          currentTable: table,
                          referencedTable: $$EqubGroupsTableReferences
                              ._payoutsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EqubGroupsTableReferences(
                                db,
                                table,
                                p0,
                              ).payoutsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.groupId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$EqubGroupsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EqubGroupsTable,
      EqubGroup,
      $$EqubGroupsTableFilterComposer,
      $$EqubGroupsTableOrderingComposer,
      $$EqubGroupsTableAnnotationComposer,
      $$EqubGroupsTableCreateCompanionBuilder,
      $$EqubGroupsTableUpdateCompanionBuilder,
      (EqubGroup, $$EqubGroupsTableReferences),
      EqubGroup,
      PrefetchHooks Function({
        bool auditEventsRefs,
        bool membershipsRefs,
        bool contributionPeriodsRefs,
        bool obligationsRefs,
        bool paymentEntriesRefs,
        bool paymentReversalsRefs,
        bool payoutAssignmentsRefs,
        bool payoutsRefs,
      })
    >;
typedef $$AuditEventsTableCreateCompanionBuilder =
    AuditEventsCompanion Function({
      required String id,
      required String groupId,
      required String actionType,
      required String entityType,
      required String entityId,
      required String payload,
      required String operationId,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$AuditEventsTableUpdateCompanionBuilder =
    AuditEventsCompanion Function({
      Value<String> id,
      Value<String> groupId,
      Value<String> actionType,
      Value<String> entityType,
      Value<String> entityId,
      Value<String> payload,
      Value<String> operationId,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$AuditEventsTableReferences
    extends BaseReferences<_$AppDatabase, $AuditEventsTable, AuditEvent> {
  $$AuditEventsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $EqubGroupsTable _groupIdTable(_$AppDatabase db) =>
      db.equbGroups.createAlias(
        $_aliasNameGenerator(db.auditEvents.groupId, db.equbGroups.id),
      );

  $$EqubGroupsTableProcessedTableManager get groupId {
    final $_column = $_itemColumn<String>('group_id')!;

    final manager = $$EqubGroupsTableTableManager(
      $_db,
      $_db.equbGroups,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_groupIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AuditEventsTableFilterComposer
    extends Composer<_$AppDatabase, $AuditEventsTable> {
  $$AuditEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actionType => $composableBuilder(
    column: $table.actionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operationId => $composableBuilder(
    column: $table.operationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$EqubGroupsTableFilterComposer get groupId {
    final $$EqubGroupsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.equbGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EqubGroupsTableFilterComposer(
            $db: $db,
            $table: $db.equbGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AuditEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $AuditEventsTable> {
  $$AuditEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actionType => $composableBuilder(
    column: $table.actionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operationId => $composableBuilder(
    column: $table.operationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$EqubGroupsTableOrderingComposer get groupId {
    final $$EqubGroupsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.equbGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EqubGroupsTableOrderingComposer(
            $db: $db,
            $table: $db.equbGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AuditEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AuditEventsTable> {
  $$AuditEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get actionType => $composableBuilder(
    column: $table.actionType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<String> get operationId => $composableBuilder(
    column: $table.operationId,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$EqubGroupsTableAnnotationComposer get groupId {
    final $$EqubGroupsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.equbGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EqubGroupsTableAnnotationComposer(
            $db: $db,
            $table: $db.equbGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AuditEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AuditEventsTable,
          AuditEvent,
          $$AuditEventsTableFilterComposer,
          $$AuditEventsTableOrderingComposer,
          $$AuditEventsTableAnnotationComposer,
          $$AuditEventsTableCreateCompanionBuilder,
          $$AuditEventsTableUpdateCompanionBuilder,
          (AuditEvent, $$AuditEventsTableReferences),
          AuditEvent,
          PrefetchHooks Function({bool groupId})
        > {
  $$AuditEventsTableTableManager(_$AppDatabase db, $AuditEventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuditEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuditEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuditEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> groupId = const Value.absent(),
                Value<String> actionType = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<String> operationId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AuditEventsCompanion(
                id: id,
                groupId: groupId,
                actionType: actionType,
                entityType: entityType,
                entityId: entityId,
                payload: payload,
                operationId: operationId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String groupId,
                required String actionType,
                required String entityType,
                required String entityId,
                required String payload,
                required String operationId,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => AuditEventsCompanion.insert(
                id: id,
                groupId: groupId,
                actionType: actionType,
                entityType: entityType,
                entityId: entityId,
                payload: payload,
                operationId: operationId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AuditEventsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({groupId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (groupId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.groupId,
                                referencedTable: $$AuditEventsTableReferences
                                    ._groupIdTable(db),
                                referencedColumn: $$AuditEventsTableReferences
                                    ._groupIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AuditEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AuditEventsTable,
      AuditEvent,
      $$AuditEventsTableFilterComposer,
      $$AuditEventsTableOrderingComposer,
      $$AuditEventsTableAnnotationComposer,
      $$AuditEventsTableCreateCompanionBuilder,
      $$AuditEventsTableUpdateCompanionBuilder,
      (AuditEvent, $$AuditEventsTableReferences),
      AuditEvent,
      PrefetchHooks Function({bool groupId})
    >;
typedef $$MembershipsTableCreateCompanionBuilder =
    MembershipsCompanion Function({
      required String id,
      required String groupId,
      Value<String?> userId,
      required String fullName,
      required String phone,
      Value<String?> email,
      required String joinedDate,
      Value<String> status,
      Value<DateTime?> endedAt,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> version,
      Value<int> rowid,
    });
typedef $$MembershipsTableUpdateCompanionBuilder =
    MembershipsCompanion Function({
      Value<String> id,
      Value<String> groupId,
      Value<String?> userId,
      Value<String> fullName,
      Value<String> phone,
      Value<String?> email,
      Value<String> joinedDate,
      Value<String> status,
      Value<DateTime?> endedAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> version,
      Value<int> rowid,
    });

final class $$MembershipsTableReferences
    extends BaseReferences<_$AppDatabase, $MembershipsTable, Membership> {
  $$MembershipsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $EqubGroupsTable _groupIdTable(_$AppDatabase db) =>
      db.equbGroups.createAlias(
        $_aliasNameGenerator(db.memberships.groupId, db.equbGroups.id),
      );

  $$EqubGroupsTableProcessedTableManager get groupId {
    final $_column = $_itemColumn<String>('group_id')!;

    final manager = $$EqubGroupsTableTableManager(
      $_db,
      $_db.equbGroups,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_groupIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ObligationsTable, List<Obligation>>
  _obligationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.obligations,
    aliasName: $_aliasNameGenerator(db.memberships.id, db.obligations.memberId),
  );

  $$ObligationsTableProcessedTableManager get obligationsRefs {
    final manager = $$ObligationsTableTableManager(
      $_db,
      $_db.obligations,
    ).filter((f) => f.memberId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_obligationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PayoutAssignmentsTable, List<PayoutAssignment>>
  _payoutAssignmentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.payoutAssignments,
        aliasName: $_aliasNameGenerator(
          db.memberships.id,
          db.payoutAssignments.memberId,
        ),
      );

  $$PayoutAssignmentsTableProcessedTableManager get payoutAssignmentsRefs {
    final manager = $$PayoutAssignmentsTableTableManager(
      $_db,
      $_db.payoutAssignments,
    ).filter((f) => f.memberId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _payoutAssignmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PayoutsTable, List<Payout>> _payoutsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.payouts,
    aliasName: $_aliasNameGenerator(db.memberships.id, db.payouts.memberId),
  );

  $$PayoutsTableProcessedTableManager get payoutsRefs {
    final manager = $$PayoutsTableTableManager(
      $_db,
      $_db.payouts,
    ).filter((f) => f.memberId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_payoutsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MembershipsTableFilterComposer
    extends Composer<_$AppDatabase, $MembershipsTable> {
  $$MembershipsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get joinedDate => $composableBuilder(
    column: $table.joinedDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, int> get endedAt =>
      $composableBuilder(
        column: $table.endedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  $$EqubGroupsTableFilterComposer get groupId {
    final $$EqubGroupsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.equbGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EqubGroupsTableFilterComposer(
            $db: $db,
            $table: $db.equbGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> obligationsRefs(
    Expression<bool> Function($$ObligationsTableFilterComposer f) f,
  ) {
    final $$ObligationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.obligations,
      getReferencedColumn: (t) => t.memberId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ObligationsTableFilterComposer(
            $db: $db,
            $table: $db.obligations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> payoutAssignmentsRefs(
    Expression<bool> Function($$PayoutAssignmentsTableFilterComposer f) f,
  ) {
    final $$PayoutAssignmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payoutAssignments,
      getReferencedColumn: (t) => t.memberId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayoutAssignmentsTableFilterComposer(
            $db: $db,
            $table: $db.payoutAssignments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> payoutsRefs(
    Expression<bool> Function($$PayoutsTableFilterComposer f) f,
  ) {
    final $$PayoutsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payouts,
      getReferencedColumn: (t) => t.memberId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayoutsTableFilterComposer(
            $db: $db,
            $table: $db.payouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MembershipsTableOrderingComposer
    extends Composer<_$AppDatabase, $MembershipsTable> {
  $$MembershipsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get joinedDate => $composableBuilder(
    column: $table.joinedDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  $$EqubGroupsTableOrderingComposer get groupId {
    final $$EqubGroupsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.equbGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EqubGroupsTableOrderingComposer(
            $db: $db,
            $table: $db.equbGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MembershipsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MembershipsTable> {
  $$MembershipsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get joinedDate => $composableBuilder(
    column: $table.joinedDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime?, int> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  $$EqubGroupsTableAnnotationComposer get groupId {
    final $$EqubGroupsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.equbGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EqubGroupsTableAnnotationComposer(
            $db: $db,
            $table: $db.equbGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> obligationsRefs<T extends Object>(
    Expression<T> Function($$ObligationsTableAnnotationComposer a) f,
  ) {
    final $$ObligationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.obligations,
      getReferencedColumn: (t) => t.memberId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ObligationsTableAnnotationComposer(
            $db: $db,
            $table: $db.obligations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> payoutAssignmentsRefs<T extends Object>(
    Expression<T> Function($$PayoutAssignmentsTableAnnotationComposer a) f,
  ) {
    final $$PayoutAssignmentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.payoutAssignments,
          getReferencedColumn: (t) => t.memberId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PayoutAssignmentsTableAnnotationComposer(
                $db: $db,
                $table: $db.payoutAssignments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> payoutsRefs<T extends Object>(
    Expression<T> Function($$PayoutsTableAnnotationComposer a) f,
  ) {
    final $$PayoutsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payouts,
      getReferencedColumn: (t) => t.memberId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayoutsTableAnnotationComposer(
            $db: $db,
            $table: $db.payouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MembershipsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MembershipsTable,
          Membership,
          $$MembershipsTableFilterComposer,
          $$MembershipsTableOrderingComposer,
          $$MembershipsTableAnnotationComposer,
          $$MembershipsTableCreateCompanionBuilder,
          $$MembershipsTableUpdateCompanionBuilder,
          (Membership, $$MembershipsTableReferences),
          Membership,
          PrefetchHooks Function({
            bool groupId,
            bool obligationsRefs,
            bool payoutAssignmentsRefs,
            bool payoutsRefs,
          })
        > {
  $$MembershipsTableTableManager(_$AppDatabase db, $MembershipsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MembershipsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MembershipsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MembershipsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> groupId = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<String> fullName = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String> joinedDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MembershipsCompanion(
                id: id,
                groupId: groupId,
                userId: userId,
                fullName: fullName,
                phone: phone,
                email: email,
                joinedDate: joinedDate,
                status: status,
                endedAt: endedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                version: version,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String groupId,
                Value<String?> userId = const Value.absent(),
                required String fullName,
                required String phone,
                Value<String?> email = const Value.absent(),
                required String joinedDate,
                Value<String> status = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> version = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MembershipsCompanion.insert(
                id: id,
                groupId: groupId,
                userId: userId,
                fullName: fullName,
                phone: phone,
                email: email,
                joinedDate: joinedDate,
                status: status,
                endedAt: endedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                version: version,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MembershipsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                groupId = false,
                obligationsRefs = false,
                payoutAssignmentsRefs = false,
                payoutsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (obligationsRefs) db.obligations,
                    if (payoutAssignmentsRefs) db.payoutAssignments,
                    if (payoutsRefs) db.payouts,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (groupId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.groupId,
                                    referencedTable:
                                        $$MembershipsTableReferences
                                            ._groupIdTable(db),
                                    referencedColumn:
                                        $$MembershipsTableReferences
                                            ._groupIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (obligationsRefs)
                        await $_getPrefetchedData<
                          Membership,
                          $MembershipsTable,
                          Obligation
                        >(
                          currentTable: table,
                          referencedTable: $$MembershipsTableReferences
                              ._obligationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MembershipsTableReferences(
                                db,
                                table,
                                p0,
                              ).obligationsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.memberId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (payoutAssignmentsRefs)
                        await $_getPrefetchedData<
                          Membership,
                          $MembershipsTable,
                          PayoutAssignment
                        >(
                          currentTable: table,
                          referencedTable: $$MembershipsTableReferences
                              ._payoutAssignmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MembershipsTableReferences(
                                db,
                                table,
                                p0,
                              ).payoutAssignmentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.memberId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (payoutsRefs)
                        await $_getPrefetchedData<
                          Membership,
                          $MembershipsTable,
                          Payout
                        >(
                          currentTable: table,
                          referencedTable: $$MembershipsTableReferences
                              ._payoutsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MembershipsTableReferences(
                                db,
                                table,
                                p0,
                              ).payoutsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.memberId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MembershipsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MembershipsTable,
      Membership,
      $$MembershipsTableFilterComposer,
      $$MembershipsTableOrderingComposer,
      $$MembershipsTableAnnotationComposer,
      $$MembershipsTableCreateCompanionBuilder,
      $$MembershipsTableUpdateCompanionBuilder,
      (Membership, $$MembershipsTableReferences),
      Membership,
      PrefetchHooks Function({
        bool groupId,
        bool obligationsRefs,
        bool payoutAssignmentsRefs,
        bool payoutsRefs,
      })
    >;
typedef $$ContributionPeriodsTableCreateCompanionBuilder =
    ContributionPeriodsCompanion Function({
      required String id,
      required String groupId,
      required int sequenceNumber,
      required String dueDate,
      Value<int> rowid,
    });
typedef $$ContributionPeriodsTableUpdateCompanionBuilder =
    ContributionPeriodsCompanion Function({
      Value<String> id,
      Value<String> groupId,
      Value<int> sequenceNumber,
      Value<String> dueDate,
      Value<int> rowid,
    });

final class $$ContributionPeriodsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ContributionPeriodsTable,
          ContributionPeriod
        > {
  $$ContributionPeriodsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EqubGroupsTable _groupIdTable(_$AppDatabase db) =>
      db.equbGroups.createAlias(
        $_aliasNameGenerator(db.contributionPeriods.groupId, db.equbGroups.id),
      );

  $$EqubGroupsTableProcessedTableManager get groupId {
    final $_column = $_itemColumn<String>('group_id')!;

    final manager = $$EqubGroupsTableTableManager(
      $_db,
      $_db.equbGroups,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_groupIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ObligationsTable, List<Obligation>>
  _obligationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.obligations,
    aliasName: $_aliasNameGenerator(
      db.contributionPeriods.id,
      db.obligations.periodId,
    ),
  );

  $$ObligationsTableProcessedTableManager get obligationsRefs {
    final manager = $$ObligationsTableTableManager(
      $_db,
      $_db.obligations,
    ).filter((f) => f.periodId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_obligationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PayoutAssignmentsTable, List<PayoutAssignment>>
  _payoutAssignmentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.payoutAssignments,
        aliasName: $_aliasNameGenerator(
          db.contributionPeriods.id,
          db.payoutAssignments.periodId,
        ),
      );

  $$PayoutAssignmentsTableProcessedTableManager get payoutAssignmentsRefs {
    final manager = $$PayoutAssignmentsTableTableManager(
      $_db,
      $_db.payoutAssignments,
    ).filter((f) => f.periodId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _payoutAssignmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PayoutsTable, List<Payout>> _payoutsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.payouts,
    aliasName: $_aliasNameGenerator(
      db.contributionPeriods.id,
      db.payouts.periodId,
    ),
  );

  $$PayoutsTableProcessedTableManager get payoutsRefs {
    final manager = $$PayoutsTableTableManager(
      $_db,
      $_db.payouts,
    ).filter((f) => f.periodId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_payoutsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ContributionPeriodsTableFilterComposer
    extends Composer<_$AppDatabase, $ContributionPeriodsTable> {
  $$ContributionPeriodsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sequenceNumber => $composableBuilder(
    column: $table.sequenceNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnFilters(column),
  );

  $$EqubGroupsTableFilterComposer get groupId {
    final $$EqubGroupsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.equbGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EqubGroupsTableFilterComposer(
            $db: $db,
            $table: $db.equbGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> obligationsRefs(
    Expression<bool> Function($$ObligationsTableFilterComposer f) f,
  ) {
    final $$ObligationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.obligations,
      getReferencedColumn: (t) => t.periodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ObligationsTableFilterComposer(
            $db: $db,
            $table: $db.obligations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> payoutAssignmentsRefs(
    Expression<bool> Function($$PayoutAssignmentsTableFilterComposer f) f,
  ) {
    final $$PayoutAssignmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payoutAssignments,
      getReferencedColumn: (t) => t.periodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayoutAssignmentsTableFilterComposer(
            $db: $db,
            $table: $db.payoutAssignments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> payoutsRefs(
    Expression<bool> Function($$PayoutsTableFilterComposer f) f,
  ) {
    final $$PayoutsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payouts,
      getReferencedColumn: (t) => t.periodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayoutsTableFilterComposer(
            $db: $db,
            $table: $db.payouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ContributionPeriodsTableOrderingComposer
    extends Composer<_$AppDatabase, $ContributionPeriodsTable> {
  $$ContributionPeriodsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sequenceNumber => $composableBuilder(
    column: $table.sequenceNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnOrderings(column),
  );

  $$EqubGroupsTableOrderingComposer get groupId {
    final $$EqubGroupsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.equbGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EqubGroupsTableOrderingComposer(
            $db: $db,
            $table: $db.equbGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ContributionPeriodsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContributionPeriodsTable> {
  $$ContributionPeriodsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get sequenceNumber => $composableBuilder(
    column: $table.sequenceNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  $$EqubGroupsTableAnnotationComposer get groupId {
    final $$EqubGroupsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.equbGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EqubGroupsTableAnnotationComposer(
            $db: $db,
            $table: $db.equbGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> obligationsRefs<T extends Object>(
    Expression<T> Function($$ObligationsTableAnnotationComposer a) f,
  ) {
    final $$ObligationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.obligations,
      getReferencedColumn: (t) => t.periodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ObligationsTableAnnotationComposer(
            $db: $db,
            $table: $db.obligations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> payoutAssignmentsRefs<T extends Object>(
    Expression<T> Function($$PayoutAssignmentsTableAnnotationComposer a) f,
  ) {
    final $$PayoutAssignmentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.payoutAssignments,
          getReferencedColumn: (t) => t.periodId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PayoutAssignmentsTableAnnotationComposer(
                $db: $db,
                $table: $db.payoutAssignments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> payoutsRefs<T extends Object>(
    Expression<T> Function($$PayoutsTableAnnotationComposer a) f,
  ) {
    final $$PayoutsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payouts,
      getReferencedColumn: (t) => t.periodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayoutsTableAnnotationComposer(
            $db: $db,
            $table: $db.payouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ContributionPeriodsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ContributionPeriodsTable,
          ContributionPeriod,
          $$ContributionPeriodsTableFilterComposer,
          $$ContributionPeriodsTableOrderingComposer,
          $$ContributionPeriodsTableAnnotationComposer,
          $$ContributionPeriodsTableCreateCompanionBuilder,
          $$ContributionPeriodsTableUpdateCompanionBuilder,
          (ContributionPeriod, $$ContributionPeriodsTableReferences),
          ContributionPeriod,
          PrefetchHooks Function({
            bool groupId,
            bool obligationsRefs,
            bool payoutAssignmentsRefs,
            bool payoutsRefs,
          })
        > {
  $$ContributionPeriodsTableTableManager(
    _$AppDatabase db,
    $ContributionPeriodsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContributionPeriodsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContributionPeriodsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ContributionPeriodsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> groupId = const Value.absent(),
                Value<int> sequenceNumber = const Value.absent(),
                Value<String> dueDate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ContributionPeriodsCompanion(
                id: id,
                groupId: groupId,
                sequenceNumber: sequenceNumber,
                dueDate: dueDate,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String groupId,
                required int sequenceNumber,
                required String dueDate,
                Value<int> rowid = const Value.absent(),
              }) => ContributionPeriodsCompanion.insert(
                id: id,
                groupId: groupId,
                sequenceNumber: sequenceNumber,
                dueDate: dueDate,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ContributionPeriodsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                groupId = false,
                obligationsRefs = false,
                payoutAssignmentsRefs = false,
                payoutsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (obligationsRefs) db.obligations,
                    if (payoutAssignmentsRefs) db.payoutAssignments,
                    if (payoutsRefs) db.payouts,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (groupId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.groupId,
                                    referencedTable:
                                        $$ContributionPeriodsTableReferences
                                            ._groupIdTable(db),
                                    referencedColumn:
                                        $$ContributionPeriodsTableReferences
                                            ._groupIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (obligationsRefs)
                        await $_getPrefetchedData<
                          ContributionPeriod,
                          $ContributionPeriodsTable,
                          Obligation
                        >(
                          currentTable: table,
                          referencedTable: $$ContributionPeriodsTableReferences
                              ._obligationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ContributionPeriodsTableReferences(
                                db,
                                table,
                                p0,
                              ).obligationsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.periodId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (payoutAssignmentsRefs)
                        await $_getPrefetchedData<
                          ContributionPeriod,
                          $ContributionPeriodsTable,
                          PayoutAssignment
                        >(
                          currentTable: table,
                          referencedTable: $$ContributionPeriodsTableReferences
                              ._payoutAssignmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ContributionPeriodsTableReferences(
                                db,
                                table,
                                p0,
                              ).payoutAssignmentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.periodId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (payoutsRefs)
                        await $_getPrefetchedData<
                          ContributionPeriod,
                          $ContributionPeriodsTable,
                          Payout
                        >(
                          currentTable: table,
                          referencedTable: $$ContributionPeriodsTableReferences
                              ._payoutsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ContributionPeriodsTableReferences(
                                db,
                                table,
                                p0,
                              ).payoutsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.periodId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ContributionPeriodsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ContributionPeriodsTable,
      ContributionPeriod,
      $$ContributionPeriodsTableFilterComposer,
      $$ContributionPeriodsTableOrderingComposer,
      $$ContributionPeriodsTableAnnotationComposer,
      $$ContributionPeriodsTableCreateCompanionBuilder,
      $$ContributionPeriodsTableUpdateCompanionBuilder,
      (ContributionPeriod, $$ContributionPeriodsTableReferences),
      ContributionPeriod,
      PrefetchHooks Function({
        bool groupId,
        bool obligationsRefs,
        bool payoutAssignmentsRefs,
        bool payoutsRefs,
      })
    >;
typedef $$ObligationsTableCreateCompanionBuilder =
    ObligationsCompanion Function({
      required String id,
      required String groupId,
      required String periodId,
      required String memberId,
      required int expectedAmountMinor,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$ObligationsTableUpdateCompanionBuilder =
    ObligationsCompanion Function({
      Value<String> id,
      Value<String> groupId,
      Value<String> periodId,
      Value<String> memberId,
      Value<int> expectedAmountMinor,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$ObligationsTableReferences
    extends BaseReferences<_$AppDatabase, $ObligationsTable, Obligation> {
  $$ObligationsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $EqubGroupsTable _groupIdTable(_$AppDatabase db) =>
      db.equbGroups.createAlias(
        $_aliasNameGenerator(db.obligations.groupId, db.equbGroups.id),
      );

  $$EqubGroupsTableProcessedTableManager get groupId {
    final $_column = $_itemColumn<String>('group_id')!;

    final manager = $$EqubGroupsTableTableManager(
      $_db,
      $_db.equbGroups,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_groupIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ContributionPeriodsTable _periodIdTable(_$AppDatabase db) =>
      db.contributionPeriods.createAlias(
        $_aliasNameGenerator(
          db.obligations.periodId,
          db.contributionPeriods.id,
        ),
      );

  $$ContributionPeriodsTableProcessedTableManager get periodId {
    final $_column = $_itemColumn<String>('period_id')!;

    final manager = $$ContributionPeriodsTableTableManager(
      $_db,
      $_db.contributionPeriods,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_periodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MembershipsTable _memberIdTable(_$AppDatabase db) =>
      db.memberships.createAlias(
        $_aliasNameGenerator(db.obligations.memberId, db.memberships.id),
      );

  $$MembershipsTableProcessedTableManager get memberId {
    final $_column = $_itemColumn<String>('member_id')!;

    final manager = $$MembershipsTableTableManager(
      $_db,
      $_db.memberships,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_memberIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PaymentEntriesTable, List<PaymentEntry>>
  _paymentEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.paymentEntries,
    aliasName: $_aliasNameGenerator(
      db.obligations.id,
      db.paymentEntries.obligationId,
    ),
  );

  $$PaymentEntriesTableProcessedTableManager get paymentEntriesRefs {
    final manager = $$PaymentEntriesTableTableManager(
      $_db,
      $_db.paymentEntries,
    ).filter((f) => f.obligationId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_paymentEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ObligationsTableFilterComposer
    extends Composer<_$AppDatabase, $ObligationsTable> {
  $$ObligationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expectedAmountMinor => $composableBuilder(
    column: $table.expectedAmountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$EqubGroupsTableFilterComposer get groupId {
    final $$EqubGroupsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.equbGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EqubGroupsTableFilterComposer(
            $db: $db,
            $table: $db.equbGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ContributionPeriodsTableFilterComposer get periodId {
    final $$ContributionPeriodsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.periodId,
      referencedTable: $db.contributionPeriods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContributionPeriodsTableFilterComposer(
            $db: $db,
            $table: $db.contributionPeriods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MembershipsTableFilterComposer get memberId {
    final $$MembershipsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.memberId,
      referencedTable: $db.memberships,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MembershipsTableFilterComposer(
            $db: $db,
            $table: $db.memberships,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> paymentEntriesRefs(
    Expression<bool> Function($$PaymentEntriesTableFilterComposer f) f,
  ) {
    final $$PaymentEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.paymentEntries,
      getReferencedColumn: (t) => t.obligationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentEntriesTableFilterComposer(
            $db: $db,
            $table: $db.paymentEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ObligationsTableOrderingComposer
    extends Composer<_$AppDatabase, $ObligationsTable> {
  $$ObligationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expectedAmountMinor => $composableBuilder(
    column: $table.expectedAmountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$EqubGroupsTableOrderingComposer get groupId {
    final $$EqubGroupsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.equbGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EqubGroupsTableOrderingComposer(
            $db: $db,
            $table: $db.equbGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ContributionPeriodsTableOrderingComposer get periodId {
    final $$ContributionPeriodsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.periodId,
          referencedTable: $db.contributionPeriods,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ContributionPeriodsTableOrderingComposer(
                $db: $db,
                $table: $db.contributionPeriods,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$MembershipsTableOrderingComposer get memberId {
    final $$MembershipsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.memberId,
      referencedTable: $db.memberships,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MembershipsTableOrderingComposer(
            $db: $db,
            $table: $db.memberships,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ObligationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ObligationsTable> {
  $$ObligationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get expectedAmountMinor => $composableBuilder(
    column: $table.expectedAmountMinor,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$EqubGroupsTableAnnotationComposer get groupId {
    final $$EqubGroupsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.equbGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EqubGroupsTableAnnotationComposer(
            $db: $db,
            $table: $db.equbGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ContributionPeriodsTableAnnotationComposer get periodId {
    final $$ContributionPeriodsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.periodId,
          referencedTable: $db.contributionPeriods,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ContributionPeriodsTableAnnotationComposer(
                $db: $db,
                $table: $db.contributionPeriods,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$MembershipsTableAnnotationComposer get memberId {
    final $$MembershipsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.memberId,
      referencedTable: $db.memberships,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MembershipsTableAnnotationComposer(
            $db: $db,
            $table: $db.memberships,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> paymentEntriesRefs<T extends Object>(
    Expression<T> Function($$PaymentEntriesTableAnnotationComposer a) f,
  ) {
    final $$PaymentEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.paymentEntries,
      getReferencedColumn: (t) => t.obligationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.paymentEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ObligationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ObligationsTable,
          Obligation,
          $$ObligationsTableFilterComposer,
          $$ObligationsTableOrderingComposer,
          $$ObligationsTableAnnotationComposer,
          $$ObligationsTableCreateCompanionBuilder,
          $$ObligationsTableUpdateCompanionBuilder,
          (Obligation, $$ObligationsTableReferences),
          Obligation,
          PrefetchHooks Function({
            bool groupId,
            bool periodId,
            bool memberId,
            bool paymentEntriesRefs,
          })
        > {
  $$ObligationsTableTableManager(_$AppDatabase db, $ObligationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ObligationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ObligationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ObligationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> groupId = const Value.absent(),
                Value<String> periodId = const Value.absent(),
                Value<String> memberId = const Value.absent(),
                Value<int> expectedAmountMinor = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ObligationsCompanion(
                id: id,
                groupId: groupId,
                periodId: periodId,
                memberId: memberId,
                expectedAmountMinor: expectedAmountMinor,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String groupId,
                required String periodId,
                required String memberId,
                required int expectedAmountMinor,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => ObligationsCompanion.insert(
                id: id,
                groupId: groupId,
                periodId: periodId,
                memberId: memberId,
                expectedAmountMinor: expectedAmountMinor,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ObligationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                groupId = false,
                periodId = false,
                memberId = false,
                paymentEntriesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (paymentEntriesRefs) db.paymentEntries,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (groupId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.groupId,
                                    referencedTable:
                                        $$ObligationsTableReferences
                                            ._groupIdTable(db),
                                    referencedColumn:
                                        $$ObligationsTableReferences
                                            ._groupIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (periodId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.periodId,
                                    referencedTable:
                                        $$ObligationsTableReferences
                                            ._periodIdTable(db),
                                    referencedColumn:
                                        $$ObligationsTableReferences
                                            ._periodIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (memberId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.memberId,
                                    referencedTable:
                                        $$ObligationsTableReferences
                                            ._memberIdTable(db),
                                    referencedColumn:
                                        $$ObligationsTableReferences
                                            ._memberIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (paymentEntriesRefs)
                        await $_getPrefetchedData<
                          Obligation,
                          $ObligationsTable,
                          PaymentEntry
                        >(
                          currentTable: table,
                          referencedTable: $$ObligationsTableReferences
                              ._paymentEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ObligationsTableReferences(
                                db,
                                table,
                                p0,
                              ).paymentEntriesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.obligationId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ObligationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ObligationsTable,
      Obligation,
      $$ObligationsTableFilterComposer,
      $$ObligationsTableOrderingComposer,
      $$ObligationsTableAnnotationComposer,
      $$ObligationsTableCreateCompanionBuilder,
      $$ObligationsTableUpdateCompanionBuilder,
      (Obligation, $$ObligationsTableReferences),
      Obligation,
      PrefetchHooks Function({
        bool groupId,
        bool periodId,
        bool memberId,
        bool paymentEntriesRefs,
      })
    >;
typedef $$PaymentEntriesTableCreateCompanionBuilder =
    PaymentEntriesCompanion Function({
      required String id,
      required String groupId,
      required String obligationId,
      required int amountMinor,
      required String paymentDate,
      required String method,
      Value<String?> reference,
      Value<String?> note,
      required String operationId,
      required DateTime recordedAt,
      Value<String?> recordedBy,
      Value<int> rowid,
    });
typedef $$PaymentEntriesTableUpdateCompanionBuilder =
    PaymentEntriesCompanion Function({
      Value<String> id,
      Value<String> groupId,
      Value<String> obligationId,
      Value<int> amountMinor,
      Value<String> paymentDate,
      Value<String> method,
      Value<String?> reference,
      Value<String?> note,
      Value<String> operationId,
      Value<DateTime> recordedAt,
      Value<String?> recordedBy,
      Value<int> rowid,
    });

final class $$PaymentEntriesTableReferences
    extends BaseReferences<_$AppDatabase, $PaymentEntriesTable, PaymentEntry> {
  $$PaymentEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EqubGroupsTable _groupIdTable(_$AppDatabase db) =>
      db.equbGroups.createAlias(
        $_aliasNameGenerator(db.paymentEntries.groupId, db.equbGroups.id),
      );

  $$EqubGroupsTableProcessedTableManager get groupId {
    final $_column = $_itemColumn<String>('group_id')!;

    final manager = $$EqubGroupsTableTableManager(
      $_db,
      $_db.equbGroups,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_groupIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ObligationsTable _obligationIdTable(_$AppDatabase db) =>
      db.obligations.createAlias(
        $_aliasNameGenerator(db.paymentEntries.obligationId, db.obligations.id),
      );

  $$ObligationsTableProcessedTableManager get obligationId {
    final $_column = $_itemColumn<String>('obligation_id')!;

    final manager = $$ObligationsTableTableManager(
      $_db,
      $_db.obligations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_obligationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PaymentReversalsTable, List<PaymentReversal>>
  _paymentReversalsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.paymentReversals,
    aliasName: $_aliasNameGenerator(
      db.paymentEntries.id,
      db.paymentReversals.paymentEntryId,
    ),
  );

  $$PaymentReversalsTableProcessedTableManager get paymentReversalsRefs {
    final manager = $$PaymentReversalsTableTableManager(
      $_db,
      $_db.paymentReversals,
    ).filter((f) => f.paymentEntryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _paymentReversalsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PaymentEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $PaymentEntriesTable> {
  $$PaymentEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentDate => $composableBuilder(
    column: $table.paymentDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operationId => $composableBuilder(
    column: $table.operationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get recordedAt =>
      $composableBuilder(
        column: $table.recordedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get recordedBy => $composableBuilder(
    column: $table.recordedBy,
    builder: (column) => ColumnFilters(column),
  );

  $$EqubGroupsTableFilterComposer get groupId {
    final $$EqubGroupsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.equbGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EqubGroupsTableFilterComposer(
            $db: $db,
            $table: $db.equbGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ObligationsTableFilterComposer get obligationId {
    final $$ObligationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.obligationId,
      referencedTable: $db.obligations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ObligationsTableFilterComposer(
            $db: $db,
            $table: $db.obligations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> paymentReversalsRefs(
    Expression<bool> Function($$PaymentReversalsTableFilterComposer f) f,
  ) {
    final $$PaymentReversalsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.paymentReversals,
      getReferencedColumn: (t) => t.paymentEntryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentReversalsTableFilterComposer(
            $db: $db,
            $table: $db.paymentReversals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PaymentEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $PaymentEntriesTable> {
  $$PaymentEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentDate => $composableBuilder(
    column: $table.paymentDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operationId => $composableBuilder(
    column: $table.operationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordedBy => $composableBuilder(
    column: $table.recordedBy,
    builder: (column) => ColumnOrderings(column),
  );

  $$EqubGroupsTableOrderingComposer get groupId {
    final $$EqubGroupsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.equbGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EqubGroupsTableOrderingComposer(
            $db: $db,
            $table: $db.equbGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ObligationsTableOrderingComposer get obligationId {
    final $$ObligationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.obligationId,
      referencedTable: $db.obligations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ObligationsTableOrderingComposer(
            $db: $db,
            $table: $db.obligations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PaymentEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PaymentEntriesTable> {
  $$PaymentEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paymentDate => $composableBuilder(
    column: $table.paymentDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get method =>
      $composableBuilder(column: $table.method, builder: (column) => column);

  GeneratedColumn<String> get reference =>
      $composableBuilder(column: $table.reference, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get operationId => $composableBuilder(
    column: $table.operationId,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, int> get recordedAt =>
      $composableBuilder(
        column: $table.recordedAt,
        builder: (column) => column,
      );

  GeneratedColumn<String> get recordedBy => $composableBuilder(
    column: $table.recordedBy,
    builder: (column) => column,
  );

  $$EqubGroupsTableAnnotationComposer get groupId {
    final $$EqubGroupsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.equbGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EqubGroupsTableAnnotationComposer(
            $db: $db,
            $table: $db.equbGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ObligationsTableAnnotationComposer get obligationId {
    final $$ObligationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.obligationId,
      referencedTable: $db.obligations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ObligationsTableAnnotationComposer(
            $db: $db,
            $table: $db.obligations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> paymentReversalsRefs<T extends Object>(
    Expression<T> Function($$PaymentReversalsTableAnnotationComposer a) f,
  ) {
    final $$PaymentReversalsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.paymentReversals,
      getReferencedColumn: (t) => t.paymentEntryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentReversalsTableAnnotationComposer(
            $db: $db,
            $table: $db.paymentReversals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PaymentEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PaymentEntriesTable,
          PaymentEntry,
          $$PaymentEntriesTableFilterComposer,
          $$PaymentEntriesTableOrderingComposer,
          $$PaymentEntriesTableAnnotationComposer,
          $$PaymentEntriesTableCreateCompanionBuilder,
          $$PaymentEntriesTableUpdateCompanionBuilder,
          (PaymentEntry, $$PaymentEntriesTableReferences),
          PaymentEntry,
          PrefetchHooks Function({
            bool groupId,
            bool obligationId,
            bool paymentReversalsRefs,
          })
        > {
  $$PaymentEntriesTableTableManager(
    _$AppDatabase db,
    $PaymentEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PaymentEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PaymentEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PaymentEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> groupId = const Value.absent(),
                Value<String> obligationId = const Value.absent(),
                Value<int> amountMinor = const Value.absent(),
                Value<String> paymentDate = const Value.absent(),
                Value<String> method = const Value.absent(),
                Value<String?> reference = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<String> operationId = const Value.absent(),
                Value<DateTime> recordedAt = const Value.absent(),
                Value<String?> recordedBy = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PaymentEntriesCompanion(
                id: id,
                groupId: groupId,
                obligationId: obligationId,
                amountMinor: amountMinor,
                paymentDate: paymentDate,
                method: method,
                reference: reference,
                note: note,
                operationId: operationId,
                recordedAt: recordedAt,
                recordedBy: recordedBy,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String groupId,
                required String obligationId,
                required int amountMinor,
                required String paymentDate,
                required String method,
                Value<String?> reference = const Value.absent(),
                Value<String?> note = const Value.absent(),
                required String operationId,
                required DateTime recordedAt,
                Value<String?> recordedBy = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PaymentEntriesCompanion.insert(
                id: id,
                groupId: groupId,
                obligationId: obligationId,
                amountMinor: amountMinor,
                paymentDate: paymentDate,
                method: method,
                reference: reference,
                note: note,
                operationId: operationId,
                recordedAt: recordedAt,
                recordedBy: recordedBy,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PaymentEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                groupId = false,
                obligationId = false,
                paymentReversalsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (paymentReversalsRefs) db.paymentReversals,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (groupId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.groupId,
                                    referencedTable:
                                        $$PaymentEntriesTableReferences
                                            ._groupIdTable(db),
                                    referencedColumn:
                                        $$PaymentEntriesTableReferences
                                            ._groupIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (obligationId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.obligationId,
                                    referencedTable:
                                        $$PaymentEntriesTableReferences
                                            ._obligationIdTable(db),
                                    referencedColumn:
                                        $$PaymentEntriesTableReferences
                                            ._obligationIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (paymentReversalsRefs)
                        await $_getPrefetchedData<
                          PaymentEntry,
                          $PaymentEntriesTable,
                          PaymentReversal
                        >(
                          currentTable: table,
                          referencedTable: $$PaymentEntriesTableReferences
                              ._paymentReversalsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PaymentEntriesTableReferences(
                                db,
                                table,
                                p0,
                              ).paymentReversalsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.paymentEntryId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PaymentEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PaymentEntriesTable,
      PaymentEntry,
      $$PaymentEntriesTableFilterComposer,
      $$PaymentEntriesTableOrderingComposer,
      $$PaymentEntriesTableAnnotationComposer,
      $$PaymentEntriesTableCreateCompanionBuilder,
      $$PaymentEntriesTableUpdateCompanionBuilder,
      (PaymentEntry, $$PaymentEntriesTableReferences),
      PaymentEntry,
      PrefetchHooks Function({
        bool groupId,
        bool obligationId,
        bool paymentReversalsRefs,
      })
    >;
typedef $$PaymentReversalsTableCreateCompanionBuilder =
    PaymentReversalsCompanion Function({
      required String id,
      required String groupId,
      required String paymentEntryId,
      required String reason,
      required String operationId,
      required DateTime recordedAt,
      Value<String?> recordedBy,
      Value<int> rowid,
    });
typedef $$PaymentReversalsTableUpdateCompanionBuilder =
    PaymentReversalsCompanion Function({
      Value<String> id,
      Value<String> groupId,
      Value<String> paymentEntryId,
      Value<String> reason,
      Value<String> operationId,
      Value<DateTime> recordedAt,
      Value<String?> recordedBy,
      Value<int> rowid,
    });

final class $$PaymentReversalsTableReferences
    extends
        BaseReferences<_$AppDatabase, $PaymentReversalsTable, PaymentReversal> {
  $$PaymentReversalsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EqubGroupsTable _groupIdTable(_$AppDatabase db) =>
      db.equbGroups.createAlias(
        $_aliasNameGenerator(db.paymentReversals.groupId, db.equbGroups.id),
      );

  $$EqubGroupsTableProcessedTableManager get groupId {
    final $_column = $_itemColumn<String>('group_id')!;

    final manager = $$EqubGroupsTableTableManager(
      $_db,
      $_db.equbGroups,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_groupIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PaymentEntriesTable _paymentEntryIdTable(_$AppDatabase db) =>
      db.paymentEntries.createAlias(
        $_aliasNameGenerator(
          db.paymentReversals.paymentEntryId,
          db.paymentEntries.id,
        ),
      );

  $$PaymentEntriesTableProcessedTableManager get paymentEntryId {
    final $_column = $_itemColumn<String>('payment_entry_id')!;

    final manager = $$PaymentEntriesTableTableManager(
      $_db,
      $_db.paymentEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_paymentEntryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PaymentReversalsTableFilterComposer
    extends Composer<_$AppDatabase, $PaymentReversalsTable> {
  $$PaymentReversalsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operationId => $composableBuilder(
    column: $table.operationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get recordedAt =>
      $composableBuilder(
        column: $table.recordedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get recordedBy => $composableBuilder(
    column: $table.recordedBy,
    builder: (column) => ColumnFilters(column),
  );

  $$EqubGroupsTableFilterComposer get groupId {
    final $$EqubGroupsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.equbGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EqubGroupsTableFilterComposer(
            $db: $db,
            $table: $db.equbGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PaymentEntriesTableFilterComposer get paymentEntryId {
    final $$PaymentEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.paymentEntryId,
      referencedTable: $db.paymentEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentEntriesTableFilterComposer(
            $db: $db,
            $table: $db.paymentEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PaymentReversalsTableOrderingComposer
    extends Composer<_$AppDatabase, $PaymentReversalsTable> {
  $$PaymentReversalsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operationId => $composableBuilder(
    column: $table.operationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordedBy => $composableBuilder(
    column: $table.recordedBy,
    builder: (column) => ColumnOrderings(column),
  );

  $$EqubGroupsTableOrderingComposer get groupId {
    final $$EqubGroupsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.equbGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EqubGroupsTableOrderingComposer(
            $db: $db,
            $table: $db.equbGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PaymentEntriesTableOrderingComposer get paymentEntryId {
    final $$PaymentEntriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.paymentEntryId,
      referencedTable: $db.paymentEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentEntriesTableOrderingComposer(
            $db: $db,
            $table: $db.paymentEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PaymentReversalsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PaymentReversalsTable> {
  $$PaymentReversalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<String> get operationId => $composableBuilder(
    column: $table.operationId,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, int> get recordedAt =>
      $composableBuilder(
        column: $table.recordedAt,
        builder: (column) => column,
      );

  GeneratedColumn<String> get recordedBy => $composableBuilder(
    column: $table.recordedBy,
    builder: (column) => column,
  );

  $$EqubGroupsTableAnnotationComposer get groupId {
    final $$EqubGroupsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.equbGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EqubGroupsTableAnnotationComposer(
            $db: $db,
            $table: $db.equbGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PaymentEntriesTableAnnotationComposer get paymentEntryId {
    final $$PaymentEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.paymentEntryId,
      referencedTable: $db.paymentEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.paymentEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PaymentReversalsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PaymentReversalsTable,
          PaymentReversal,
          $$PaymentReversalsTableFilterComposer,
          $$PaymentReversalsTableOrderingComposer,
          $$PaymentReversalsTableAnnotationComposer,
          $$PaymentReversalsTableCreateCompanionBuilder,
          $$PaymentReversalsTableUpdateCompanionBuilder,
          (PaymentReversal, $$PaymentReversalsTableReferences),
          PaymentReversal,
          PrefetchHooks Function({bool groupId, bool paymentEntryId})
        > {
  $$PaymentReversalsTableTableManager(
    _$AppDatabase db,
    $PaymentReversalsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PaymentReversalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PaymentReversalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PaymentReversalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> groupId = const Value.absent(),
                Value<String> paymentEntryId = const Value.absent(),
                Value<String> reason = const Value.absent(),
                Value<String> operationId = const Value.absent(),
                Value<DateTime> recordedAt = const Value.absent(),
                Value<String?> recordedBy = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PaymentReversalsCompanion(
                id: id,
                groupId: groupId,
                paymentEntryId: paymentEntryId,
                reason: reason,
                operationId: operationId,
                recordedAt: recordedAt,
                recordedBy: recordedBy,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String groupId,
                required String paymentEntryId,
                required String reason,
                required String operationId,
                required DateTime recordedAt,
                Value<String?> recordedBy = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PaymentReversalsCompanion.insert(
                id: id,
                groupId: groupId,
                paymentEntryId: paymentEntryId,
                reason: reason,
                operationId: operationId,
                recordedAt: recordedAt,
                recordedBy: recordedBy,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PaymentReversalsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({groupId = false, paymentEntryId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (groupId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.groupId,
                                referencedTable:
                                    $$PaymentReversalsTableReferences
                                        ._groupIdTable(db),
                                referencedColumn:
                                    $$PaymentReversalsTableReferences
                                        ._groupIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (paymentEntryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.paymentEntryId,
                                referencedTable:
                                    $$PaymentReversalsTableReferences
                                        ._paymentEntryIdTable(db),
                                referencedColumn:
                                    $$PaymentReversalsTableReferences
                                        ._paymentEntryIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PaymentReversalsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PaymentReversalsTable,
      PaymentReversal,
      $$PaymentReversalsTableFilterComposer,
      $$PaymentReversalsTableOrderingComposer,
      $$PaymentReversalsTableAnnotationComposer,
      $$PaymentReversalsTableCreateCompanionBuilder,
      $$PaymentReversalsTableUpdateCompanionBuilder,
      (PaymentReversal, $$PaymentReversalsTableReferences),
      PaymentReversal,
      PrefetchHooks Function({bool groupId, bool paymentEntryId})
    >;
typedef $$PayoutAssignmentsTableCreateCompanionBuilder =
    PayoutAssignmentsCompanion Function({
      required String groupId,
      required String periodId,
      required String memberId,
      required int sequenceNumber,
      required DateTime confirmedAt,
      Value<int> rowid,
    });
typedef $$PayoutAssignmentsTableUpdateCompanionBuilder =
    PayoutAssignmentsCompanion Function({
      Value<String> groupId,
      Value<String> periodId,
      Value<String> memberId,
      Value<int> sequenceNumber,
      Value<DateTime> confirmedAt,
      Value<int> rowid,
    });

final class $$PayoutAssignmentsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PayoutAssignmentsTable,
          PayoutAssignment
        > {
  $$PayoutAssignmentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EqubGroupsTable _groupIdTable(_$AppDatabase db) =>
      db.equbGroups.createAlias(
        $_aliasNameGenerator(db.payoutAssignments.groupId, db.equbGroups.id),
      );

  $$EqubGroupsTableProcessedTableManager get groupId {
    final $_column = $_itemColumn<String>('group_id')!;

    final manager = $$EqubGroupsTableTableManager(
      $_db,
      $_db.equbGroups,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_groupIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ContributionPeriodsTable _periodIdTable(_$AppDatabase db) =>
      db.contributionPeriods.createAlias(
        $_aliasNameGenerator(
          db.payoutAssignments.periodId,
          db.contributionPeriods.id,
        ),
      );

  $$ContributionPeriodsTableProcessedTableManager get periodId {
    final $_column = $_itemColumn<String>('period_id')!;

    final manager = $$ContributionPeriodsTableTableManager(
      $_db,
      $_db.contributionPeriods,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_periodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MembershipsTable _memberIdTable(_$AppDatabase db) =>
      db.memberships.createAlias(
        $_aliasNameGenerator(db.payoutAssignments.memberId, db.memberships.id),
      );

  $$MembershipsTableProcessedTableManager get memberId {
    final $_column = $_itemColumn<String>('member_id')!;

    final manager = $$MembershipsTableTableManager(
      $_db,
      $_db.memberships,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_memberIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PayoutAssignmentsTableFilterComposer
    extends Composer<_$AppDatabase, $PayoutAssignmentsTable> {
  $$PayoutAssignmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get sequenceNumber => $composableBuilder(
    column: $table.sequenceNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get confirmedAt =>
      $composableBuilder(
        column: $table.confirmedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$EqubGroupsTableFilterComposer get groupId {
    final $$EqubGroupsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.equbGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EqubGroupsTableFilterComposer(
            $db: $db,
            $table: $db.equbGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ContributionPeriodsTableFilterComposer get periodId {
    final $$ContributionPeriodsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.periodId,
      referencedTable: $db.contributionPeriods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContributionPeriodsTableFilterComposer(
            $db: $db,
            $table: $db.contributionPeriods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MembershipsTableFilterComposer get memberId {
    final $$MembershipsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.memberId,
      referencedTable: $db.memberships,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MembershipsTableFilterComposer(
            $db: $db,
            $table: $db.memberships,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PayoutAssignmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $PayoutAssignmentsTable> {
  $$PayoutAssignmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get sequenceNumber => $composableBuilder(
    column: $table.sequenceNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get confirmedAt => $composableBuilder(
    column: $table.confirmedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$EqubGroupsTableOrderingComposer get groupId {
    final $$EqubGroupsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.equbGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EqubGroupsTableOrderingComposer(
            $db: $db,
            $table: $db.equbGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ContributionPeriodsTableOrderingComposer get periodId {
    final $$ContributionPeriodsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.periodId,
          referencedTable: $db.contributionPeriods,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ContributionPeriodsTableOrderingComposer(
                $db: $db,
                $table: $db.contributionPeriods,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$MembershipsTableOrderingComposer get memberId {
    final $$MembershipsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.memberId,
      referencedTable: $db.memberships,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MembershipsTableOrderingComposer(
            $db: $db,
            $table: $db.memberships,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PayoutAssignmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PayoutAssignmentsTable> {
  $$PayoutAssignmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get sequenceNumber => $composableBuilder(
    column: $table.sequenceNumber,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, int> get confirmedAt =>
      $composableBuilder(
        column: $table.confirmedAt,
        builder: (column) => column,
      );

  $$EqubGroupsTableAnnotationComposer get groupId {
    final $$EqubGroupsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.equbGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EqubGroupsTableAnnotationComposer(
            $db: $db,
            $table: $db.equbGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ContributionPeriodsTableAnnotationComposer get periodId {
    final $$ContributionPeriodsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.periodId,
          referencedTable: $db.contributionPeriods,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ContributionPeriodsTableAnnotationComposer(
                $db: $db,
                $table: $db.contributionPeriods,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$MembershipsTableAnnotationComposer get memberId {
    final $$MembershipsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.memberId,
      referencedTable: $db.memberships,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MembershipsTableAnnotationComposer(
            $db: $db,
            $table: $db.memberships,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PayoutAssignmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PayoutAssignmentsTable,
          PayoutAssignment,
          $$PayoutAssignmentsTableFilterComposer,
          $$PayoutAssignmentsTableOrderingComposer,
          $$PayoutAssignmentsTableAnnotationComposer,
          $$PayoutAssignmentsTableCreateCompanionBuilder,
          $$PayoutAssignmentsTableUpdateCompanionBuilder,
          (PayoutAssignment, $$PayoutAssignmentsTableReferences),
          PayoutAssignment,
          PrefetchHooks Function({bool groupId, bool periodId, bool memberId})
        > {
  $$PayoutAssignmentsTableTableManager(
    _$AppDatabase db,
    $PayoutAssignmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PayoutAssignmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PayoutAssignmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PayoutAssignmentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> groupId = const Value.absent(),
                Value<String> periodId = const Value.absent(),
                Value<String> memberId = const Value.absent(),
                Value<int> sequenceNumber = const Value.absent(),
                Value<DateTime> confirmedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PayoutAssignmentsCompanion(
                groupId: groupId,
                periodId: periodId,
                memberId: memberId,
                sequenceNumber: sequenceNumber,
                confirmedAt: confirmedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String groupId,
                required String periodId,
                required String memberId,
                required int sequenceNumber,
                required DateTime confirmedAt,
                Value<int> rowid = const Value.absent(),
              }) => PayoutAssignmentsCompanion.insert(
                groupId: groupId,
                periodId: periodId,
                memberId: memberId,
                sequenceNumber: sequenceNumber,
                confirmedAt: confirmedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PayoutAssignmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({groupId = false, periodId = false, memberId = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (groupId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.groupId,
                                    referencedTable:
                                        $$PayoutAssignmentsTableReferences
                                            ._groupIdTable(db),
                                    referencedColumn:
                                        $$PayoutAssignmentsTableReferences
                                            ._groupIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (periodId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.periodId,
                                    referencedTable:
                                        $$PayoutAssignmentsTableReferences
                                            ._periodIdTable(db),
                                    referencedColumn:
                                        $$PayoutAssignmentsTableReferences
                                            ._periodIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (memberId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.memberId,
                                    referencedTable:
                                        $$PayoutAssignmentsTableReferences
                                            ._memberIdTable(db),
                                    referencedColumn:
                                        $$PayoutAssignmentsTableReferences
                                            ._memberIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$PayoutAssignmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PayoutAssignmentsTable,
      PayoutAssignment,
      $$PayoutAssignmentsTableFilterComposer,
      $$PayoutAssignmentsTableOrderingComposer,
      $$PayoutAssignmentsTableAnnotationComposer,
      $$PayoutAssignmentsTableCreateCompanionBuilder,
      $$PayoutAssignmentsTableUpdateCompanionBuilder,
      (PayoutAssignment, $$PayoutAssignmentsTableReferences),
      PayoutAssignment,
      PrefetchHooks Function({bool groupId, bool periodId, bool memberId})
    >;
typedef $$PayoutsTableCreateCompanionBuilder =
    PayoutsCompanion Function({
      required String id,
      required String groupId,
      required String periodId,
      required String memberId,
      required int amountMinor,
      required String payoutDate,
      required String method,
      Value<String?> reference,
      Value<String?> note,
      required String operationId,
      required DateTime recordedAt,
      Value<String?> recordedBy,
      Value<int> rowid,
    });
typedef $$PayoutsTableUpdateCompanionBuilder =
    PayoutsCompanion Function({
      Value<String> id,
      Value<String> groupId,
      Value<String> periodId,
      Value<String> memberId,
      Value<int> amountMinor,
      Value<String> payoutDate,
      Value<String> method,
      Value<String?> reference,
      Value<String?> note,
      Value<String> operationId,
      Value<DateTime> recordedAt,
      Value<String?> recordedBy,
      Value<int> rowid,
    });

final class $$PayoutsTableReferences
    extends BaseReferences<_$AppDatabase, $PayoutsTable, Payout> {
  $$PayoutsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $EqubGroupsTable _groupIdTable(_$AppDatabase db) => db.equbGroups
      .createAlias($_aliasNameGenerator(db.payouts.groupId, db.equbGroups.id));

  $$EqubGroupsTableProcessedTableManager get groupId {
    final $_column = $_itemColumn<String>('group_id')!;

    final manager = $$EqubGroupsTableTableManager(
      $_db,
      $_db.equbGroups,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_groupIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ContributionPeriodsTable _periodIdTable(_$AppDatabase db) =>
      db.contributionPeriods.createAlias(
        $_aliasNameGenerator(db.payouts.periodId, db.contributionPeriods.id),
      );

  $$ContributionPeriodsTableProcessedTableManager get periodId {
    final $_column = $_itemColumn<String>('period_id')!;

    final manager = $$ContributionPeriodsTableTableManager(
      $_db,
      $_db.contributionPeriods,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_periodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MembershipsTable _memberIdTable(_$AppDatabase db) =>
      db.memberships.createAlias(
        $_aliasNameGenerator(db.payouts.memberId, db.memberships.id),
      );

  $$MembershipsTableProcessedTableManager get memberId {
    final $_column = $_itemColumn<String>('member_id')!;

    final manager = $$MembershipsTableTableManager(
      $_db,
      $_db.memberships,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_memberIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PayoutsTableFilterComposer
    extends Composer<_$AppDatabase, $PayoutsTable> {
  $$PayoutsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payoutDate => $composableBuilder(
    column: $table.payoutDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operationId => $composableBuilder(
    column: $table.operationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get recordedAt =>
      $composableBuilder(
        column: $table.recordedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get recordedBy => $composableBuilder(
    column: $table.recordedBy,
    builder: (column) => ColumnFilters(column),
  );

  $$EqubGroupsTableFilterComposer get groupId {
    final $$EqubGroupsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.equbGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EqubGroupsTableFilterComposer(
            $db: $db,
            $table: $db.equbGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ContributionPeriodsTableFilterComposer get periodId {
    final $$ContributionPeriodsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.periodId,
      referencedTable: $db.contributionPeriods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContributionPeriodsTableFilterComposer(
            $db: $db,
            $table: $db.contributionPeriods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MembershipsTableFilterComposer get memberId {
    final $$MembershipsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.memberId,
      referencedTable: $db.memberships,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MembershipsTableFilterComposer(
            $db: $db,
            $table: $db.memberships,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PayoutsTableOrderingComposer
    extends Composer<_$AppDatabase, $PayoutsTable> {
  $$PayoutsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payoutDate => $composableBuilder(
    column: $table.payoutDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operationId => $composableBuilder(
    column: $table.operationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordedBy => $composableBuilder(
    column: $table.recordedBy,
    builder: (column) => ColumnOrderings(column),
  );

  $$EqubGroupsTableOrderingComposer get groupId {
    final $$EqubGroupsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.equbGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EqubGroupsTableOrderingComposer(
            $db: $db,
            $table: $db.equbGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ContributionPeriodsTableOrderingComposer get periodId {
    final $$ContributionPeriodsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.periodId,
          referencedTable: $db.contributionPeriods,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ContributionPeriodsTableOrderingComposer(
                $db: $db,
                $table: $db.contributionPeriods,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$MembershipsTableOrderingComposer get memberId {
    final $$MembershipsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.memberId,
      referencedTable: $db.memberships,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MembershipsTableOrderingComposer(
            $db: $db,
            $table: $db.memberships,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PayoutsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PayoutsTable> {
  $$PayoutsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payoutDate => $composableBuilder(
    column: $table.payoutDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get method =>
      $composableBuilder(column: $table.method, builder: (column) => column);

  GeneratedColumn<String> get reference =>
      $composableBuilder(column: $table.reference, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get operationId => $composableBuilder(
    column: $table.operationId,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, int> get recordedAt =>
      $composableBuilder(
        column: $table.recordedAt,
        builder: (column) => column,
      );

  GeneratedColumn<String> get recordedBy => $composableBuilder(
    column: $table.recordedBy,
    builder: (column) => column,
  );

  $$EqubGroupsTableAnnotationComposer get groupId {
    final $$EqubGroupsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.equbGroups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EqubGroupsTableAnnotationComposer(
            $db: $db,
            $table: $db.equbGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ContributionPeriodsTableAnnotationComposer get periodId {
    final $$ContributionPeriodsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.periodId,
          referencedTable: $db.contributionPeriods,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ContributionPeriodsTableAnnotationComposer(
                $db: $db,
                $table: $db.contributionPeriods,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$MembershipsTableAnnotationComposer get memberId {
    final $$MembershipsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.memberId,
      referencedTable: $db.memberships,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MembershipsTableAnnotationComposer(
            $db: $db,
            $table: $db.memberships,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PayoutsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PayoutsTable,
          Payout,
          $$PayoutsTableFilterComposer,
          $$PayoutsTableOrderingComposer,
          $$PayoutsTableAnnotationComposer,
          $$PayoutsTableCreateCompanionBuilder,
          $$PayoutsTableUpdateCompanionBuilder,
          (Payout, $$PayoutsTableReferences),
          Payout,
          PrefetchHooks Function({bool groupId, bool periodId, bool memberId})
        > {
  $$PayoutsTableTableManager(_$AppDatabase db, $PayoutsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PayoutsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PayoutsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PayoutsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> groupId = const Value.absent(),
                Value<String> periodId = const Value.absent(),
                Value<String> memberId = const Value.absent(),
                Value<int> amountMinor = const Value.absent(),
                Value<String> payoutDate = const Value.absent(),
                Value<String> method = const Value.absent(),
                Value<String?> reference = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<String> operationId = const Value.absent(),
                Value<DateTime> recordedAt = const Value.absent(),
                Value<String?> recordedBy = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PayoutsCompanion(
                id: id,
                groupId: groupId,
                periodId: periodId,
                memberId: memberId,
                amountMinor: amountMinor,
                payoutDate: payoutDate,
                method: method,
                reference: reference,
                note: note,
                operationId: operationId,
                recordedAt: recordedAt,
                recordedBy: recordedBy,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String groupId,
                required String periodId,
                required String memberId,
                required int amountMinor,
                required String payoutDate,
                required String method,
                Value<String?> reference = const Value.absent(),
                Value<String?> note = const Value.absent(),
                required String operationId,
                required DateTime recordedAt,
                Value<String?> recordedBy = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PayoutsCompanion.insert(
                id: id,
                groupId: groupId,
                periodId: periodId,
                memberId: memberId,
                amountMinor: amountMinor,
                payoutDate: payoutDate,
                method: method,
                reference: reference,
                note: note,
                operationId: operationId,
                recordedAt: recordedAt,
                recordedBy: recordedBy,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PayoutsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({groupId = false, periodId = false, memberId = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (groupId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.groupId,
                                    referencedTable: $$PayoutsTableReferences
                                        ._groupIdTable(db),
                                    referencedColumn: $$PayoutsTableReferences
                                        ._groupIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (periodId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.periodId,
                                    referencedTable: $$PayoutsTableReferences
                                        ._periodIdTable(db),
                                    referencedColumn: $$PayoutsTableReferences
                                        ._periodIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (memberId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.memberId,
                                    referencedTable: $$PayoutsTableReferences
                                        ._memberIdTable(db),
                                    referencedColumn: $$PayoutsTableReferences
                                        ._memberIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$PayoutsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PayoutsTable,
      Payout,
      $$PayoutsTableFilterComposer,
      $$PayoutsTableOrderingComposer,
      $$PayoutsTableAnnotationComposer,
      $$PayoutsTableCreateCompanionBuilder,
      $$PayoutsTableUpdateCompanionBuilder,
      (Payout, $$PayoutsTableReferences),
      Payout,
      PrefetchHooks Function({bool groupId, bool periodId, bool memberId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$EqubGroupsTableTableManager get equbGroups =>
      $$EqubGroupsTableTableManager(_db, _db.equbGroups);
  $$AuditEventsTableTableManager get auditEvents =>
      $$AuditEventsTableTableManager(_db, _db.auditEvents);
  $$MembershipsTableTableManager get memberships =>
      $$MembershipsTableTableManager(_db, _db.memberships);
  $$ContributionPeriodsTableTableManager get contributionPeriods =>
      $$ContributionPeriodsTableTableManager(_db, _db.contributionPeriods);
  $$ObligationsTableTableManager get obligations =>
      $$ObligationsTableTableManager(_db, _db.obligations);
  $$PaymentEntriesTableTableManager get paymentEntries =>
      $$PaymentEntriesTableTableManager(_db, _db.paymentEntries);
  $$PaymentReversalsTableTableManager get paymentReversals =>
      $$PaymentReversalsTableTableManager(_db, _db.paymentReversals);
  $$PayoutAssignmentsTableTableManager get payoutAssignments =>
      $$PayoutAssignmentsTableTableManager(_db, _db.payoutAssignments);
  $$PayoutsTableTableManager get payouts =>
      $$PayoutsTableTableManager(_db, _db.payouts);
}
