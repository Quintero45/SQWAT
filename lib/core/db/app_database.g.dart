// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UserProfileTableTable extends UserProfileTable
    with TableInfo<$UserProfileTableTable, UserProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfileTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('me'),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _goalMeta = const VerificationMeta('goal');
  @override
  late final GeneratedColumn<String> goal = GeneratedColumn<String>(
    'goal',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('constancia'),
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<String> level = GeneratedColumn<String>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('principiante'),
  );
  static const VerificationMeta _daysPerWeekMeta = const VerificationMeta(
    'daysPerWeek',
  );
  @override
  late final GeneratedColumn<int> daysPerWeek = GeneratedColumn<int>(
    'days_per_week',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _unitsMeta = const VerificationMeta('units');
  @override
  late final GeneratedColumn<String> units = GeneratedColumn<String>(
    'units',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('kg'),
  );
  static const VerificationMeta _bodyweightKgMeta = const VerificationMeta(
    'bodyweightKg',
  );
  @override
  late final GeneratedColumn<double> bodyweightKg = GeneratedColumn<double>(
    'bodyweight_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ageYearsMeta = const VerificationMeta(
    'ageYears',
  );
  @override
  late final GeneratedColumn<int> ageYears = GeneratedColumn<int>(
    'age_years',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
    'gender',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heightCmMeta = const VerificationMeta(
    'heightCm',
  );
  @override
  late final GeneratedColumn<double> heightCm = GeneratedColumn<double>(
    'height_cm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tutorialDoneMeta = const VerificationMeta(
    'tutorialDone',
  );
  @override
  late final GeneratedColumn<bool> tutorialDone = GeneratedColumn<bool>(
    'tutorial_done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("tutorial_done" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _onboardingDoneMeta = const VerificationMeta(
    'onboardingDone',
  );
  @override
  late final GeneratedColumn<bool> onboardingDone = GeneratedColumn<bool>(
    'onboarding_done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("onboarding_done" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    goal,
    level,
    daysPerWeek,
    units,
    bodyweightKg,
    ageYears,
    gender,
    heightCm,
    tutorialDone,
    onboardingDone,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profile';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('goal')) {
      context.handle(
        _goalMeta,
        goal.isAcceptableOrUnknown(data['goal']!, _goalMeta),
      );
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    }
    if (data.containsKey('days_per_week')) {
      context.handle(
        _daysPerWeekMeta,
        daysPerWeek.isAcceptableOrUnknown(
          data['days_per_week']!,
          _daysPerWeekMeta,
        ),
      );
    }
    if (data.containsKey('units')) {
      context.handle(
        _unitsMeta,
        units.isAcceptableOrUnknown(data['units']!, _unitsMeta),
      );
    }
    if (data.containsKey('bodyweight_kg')) {
      context.handle(
        _bodyweightKgMeta,
        bodyweightKg.isAcceptableOrUnknown(
          data['bodyweight_kg']!,
          _bodyweightKgMeta,
        ),
      );
    }
    if (data.containsKey('age_years')) {
      context.handle(
        _ageYearsMeta,
        ageYears.isAcceptableOrUnknown(data['age_years']!, _ageYearsMeta),
      );
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
      );
    }
    if (data.containsKey('height_cm')) {
      context.handle(
        _heightCmMeta,
        heightCm.isAcceptableOrUnknown(data['height_cm']!, _heightCmMeta),
      );
    }
    if (data.containsKey('tutorial_done')) {
      context.handle(
        _tutorialDoneMeta,
        tutorialDone.isAcceptableOrUnknown(
          data['tutorial_done']!,
          _tutorialDoneMeta,
        ),
      );
    }
    if (data.containsKey('onboarding_done')) {
      context.handle(
        _onboardingDoneMeta,
        onboardingDone.isAcceptableOrUnknown(
          data['onboarding_done']!,
          _onboardingDoneMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      ),
      goal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}goal'],
      )!,
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}level'],
      )!,
      daysPerWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}days_per_week'],
      )!,
      units: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}units'],
      )!,
      bodyweightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bodyweight_kg'],
      ),
      ageYears: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}age_years'],
      ),
      gender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gender'],
      ),
      heightCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}height_cm'],
      ),
      tutorialDone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}tutorial_done'],
      )!,
      onboardingDone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}onboarding_done'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $UserProfileTableTable createAlias(String alias) {
    return $UserProfileTableTable(attachedDatabase, alias);
  }
}

class UserProfile extends DataClass implements Insertable<UserProfile> {
  final String id;
  final String? name;

  /// fuerza · musculo · constancia · grasa
  final String goal;

  /// principiante · intermedio · avanzado
  final String level;
  final int daysPerWeek;

  /// kg · lb (se GUARDA siempre en kg; esto es solo cómo se muestra).
  final String units;
  final double? bodyweightKg;

  /// v7: perfil rápido F18-01. Todo opcional (null = "prefiero no decir").
  final int? ageYears;

  /// hombre · mujer · otro · nd
  final String? gender;
  final double? heightCm;

  /// v7: el tutorial F19 ya se vio (se puede repetir desde Ajustes).
  final bool tutorialDone;
  final bool onboardingDone;
  final DateTime createdAt;
  final DateTime updatedAt;
  const UserProfile({
    required this.id,
    this.name,
    required this.goal,
    required this.level,
    required this.daysPerWeek,
    required this.units,
    this.bodyweightKg,
    this.ageYears,
    this.gender,
    this.heightCm,
    required this.tutorialDone,
    required this.onboardingDone,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    map['goal'] = Variable<String>(goal);
    map['level'] = Variable<String>(level);
    map['days_per_week'] = Variable<int>(daysPerWeek);
    map['units'] = Variable<String>(units);
    if (!nullToAbsent || bodyweightKg != null) {
      map['bodyweight_kg'] = Variable<double>(bodyweightKg);
    }
    if (!nullToAbsent || ageYears != null) {
      map['age_years'] = Variable<int>(ageYears);
    }
    if (!nullToAbsent || gender != null) {
      map['gender'] = Variable<String>(gender);
    }
    if (!nullToAbsent || heightCm != null) {
      map['height_cm'] = Variable<double>(heightCm);
    }
    map['tutorial_done'] = Variable<bool>(tutorialDone);
    map['onboarding_done'] = Variable<bool>(onboardingDone);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UserProfileTableCompanion toCompanion(bool nullToAbsent) {
    return UserProfileTableCompanion(
      id: Value(id),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      goal: Value(goal),
      level: Value(level),
      daysPerWeek: Value(daysPerWeek),
      units: Value(units),
      bodyweightKg: bodyweightKg == null && nullToAbsent
          ? const Value.absent()
          : Value(bodyweightKg),
      ageYears: ageYears == null && nullToAbsent
          ? const Value.absent()
          : Value(ageYears),
      gender: gender == null && nullToAbsent
          ? const Value.absent()
          : Value(gender),
      heightCm: heightCm == null && nullToAbsent
          ? const Value.absent()
          : Value(heightCm),
      tutorialDone: Value(tutorialDone),
      onboardingDone: Value(onboardingDone),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfile(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String?>(json['name']),
      goal: serializer.fromJson<String>(json['goal']),
      level: serializer.fromJson<String>(json['level']),
      daysPerWeek: serializer.fromJson<int>(json['daysPerWeek']),
      units: serializer.fromJson<String>(json['units']),
      bodyweightKg: serializer.fromJson<double?>(json['bodyweightKg']),
      ageYears: serializer.fromJson<int?>(json['ageYears']),
      gender: serializer.fromJson<String?>(json['gender']),
      heightCm: serializer.fromJson<double?>(json['heightCm']),
      tutorialDone: serializer.fromJson<bool>(json['tutorialDone']),
      onboardingDone: serializer.fromJson<bool>(json['onboardingDone']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String?>(name),
      'goal': serializer.toJson<String>(goal),
      'level': serializer.toJson<String>(level),
      'daysPerWeek': serializer.toJson<int>(daysPerWeek),
      'units': serializer.toJson<String>(units),
      'bodyweightKg': serializer.toJson<double?>(bodyweightKg),
      'ageYears': serializer.toJson<int?>(ageYears),
      'gender': serializer.toJson<String?>(gender),
      'heightCm': serializer.toJson<double?>(heightCm),
      'tutorialDone': serializer.toJson<bool>(tutorialDone),
      'onboardingDone': serializer.toJson<bool>(onboardingDone),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  UserProfile copyWith({
    String? id,
    Value<String?> name = const Value.absent(),
    String? goal,
    String? level,
    int? daysPerWeek,
    String? units,
    Value<double?> bodyweightKg = const Value.absent(),
    Value<int?> ageYears = const Value.absent(),
    Value<String?> gender = const Value.absent(),
    Value<double?> heightCm = const Value.absent(),
    bool? tutorialDone,
    bool? onboardingDone,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => UserProfile(
    id: id ?? this.id,
    name: name.present ? name.value : this.name,
    goal: goal ?? this.goal,
    level: level ?? this.level,
    daysPerWeek: daysPerWeek ?? this.daysPerWeek,
    units: units ?? this.units,
    bodyweightKg: bodyweightKg.present ? bodyweightKg.value : this.bodyweightKg,
    ageYears: ageYears.present ? ageYears.value : this.ageYears,
    gender: gender.present ? gender.value : this.gender,
    heightCm: heightCm.present ? heightCm.value : this.heightCm,
    tutorialDone: tutorialDone ?? this.tutorialDone,
    onboardingDone: onboardingDone ?? this.onboardingDone,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserProfile copyWithCompanion(UserProfileTableCompanion data) {
    return UserProfile(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      goal: data.goal.present ? data.goal.value : this.goal,
      level: data.level.present ? data.level.value : this.level,
      daysPerWeek: data.daysPerWeek.present
          ? data.daysPerWeek.value
          : this.daysPerWeek,
      units: data.units.present ? data.units.value : this.units,
      bodyweightKg: data.bodyweightKg.present
          ? data.bodyweightKg.value
          : this.bodyweightKg,
      ageYears: data.ageYears.present ? data.ageYears.value : this.ageYears,
      gender: data.gender.present ? data.gender.value : this.gender,
      heightCm: data.heightCm.present ? data.heightCm.value : this.heightCm,
      tutorialDone: data.tutorialDone.present
          ? data.tutorialDone.value
          : this.tutorialDone,
      onboardingDone: data.onboardingDone.present
          ? data.onboardingDone.value
          : this.onboardingDone,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfile(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('goal: $goal, ')
          ..write('level: $level, ')
          ..write('daysPerWeek: $daysPerWeek, ')
          ..write('units: $units, ')
          ..write('bodyweightKg: $bodyweightKg, ')
          ..write('ageYears: $ageYears, ')
          ..write('gender: $gender, ')
          ..write('heightCm: $heightCm, ')
          ..write('tutorialDone: $tutorialDone, ')
          ..write('onboardingDone: $onboardingDone, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    goal,
    level,
    daysPerWeek,
    units,
    bodyweightKg,
    ageYears,
    gender,
    heightCm,
    tutorialDone,
    onboardingDone,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfile &&
          other.id == this.id &&
          other.name == this.name &&
          other.goal == this.goal &&
          other.level == this.level &&
          other.daysPerWeek == this.daysPerWeek &&
          other.units == this.units &&
          other.bodyweightKg == this.bodyweightKg &&
          other.ageYears == this.ageYears &&
          other.gender == this.gender &&
          other.heightCm == this.heightCm &&
          other.tutorialDone == this.tutorialDone &&
          other.onboardingDone == this.onboardingDone &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class UserProfileTableCompanion extends UpdateCompanion<UserProfile> {
  final Value<String> id;
  final Value<String?> name;
  final Value<String> goal;
  final Value<String> level;
  final Value<int> daysPerWeek;
  final Value<String> units;
  final Value<double?> bodyweightKg;
  final Value<int?> ageYears;
  final Value<String?> gender;
  final Value<double?> heightCm;
  final Value<bool> tutorialDone;
  final Value<bool> onboardingDone;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const UserProfileTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.goal = const Value.absent(),
    this.level = const Value.absent(),
    this.daysPerWeek = const Value.absent(),
    this.units = const Value.absent(),
    this.bodyweightKg = const Value.absent(),
    this.ageYears = const Value.absent(),
    this.gender = const Value.absent(),
    this.heightCm = const Value.absent(),
    this.tutorialDone = const Value.absent(),
    this.onboardingDone = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserProfileTableCompanion.insert({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.goal = const Value.absent(),
    this.level = const Value.absent(),
    this.daysPerWeek = const Value.absent(),
    this.units = const Value.absent(),
    this.bodyweightKg = const Value.absent(),
    this.ageYears = const Value.absent(),
    this.gender = const Value.absent(),
    this.heightCm = const Value.absent(),
    this.tutorialDone = const Value.absent(),
    this.onboardingDone = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  static Insertable<UserProfile> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? goal,
    Expression<String>? level,
    Expression<int>? daysPerWeek,
    Expression<String>? units,
    Expression<double>? bodyweightKg,
    Expression<int>? ageYears,
    Expression<String>? gender,
    Expression<double>? heightCm,
    Expression<bool>? tutorialDone,
    Expression<bool>? onboardingDone,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (goal != null) 'goal': goal,
      if (level != null) 'level': level,
      if (daysPerWeek != null) 'days_per_week': daysPerWeek,
      if (units != null) 'units': units,
      if (bodyweightKg != null) 'bodyweight_kg': bodyweightKg,
      if (ageYears != null) 'age_years': ageYears,
      if (gender != null) 'gender': gender,
      if (heightCm != null) 'height_cm': heightCm,
      if (tutorialDone != null) 'tutorial_done': tutorialDone,
      if (onboardingDone != null) 'onboarding_done': onboardingDone,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserProfileTableCompanion copyWith({
    Value<String>? id,
    Value<String?>? name,
    Value<String>? goal,
    Value<String>? level,
    Value<int>? daysPerWeek,
    Value<String>? units,
    Value<double?>? bodyweightKg,
    Value<int?>? ageYears,
    Value<String?>? gender,
    Value<double?>? heightCm,
    Value<bool>? tutorialDone,
    Value<bool>? onboardingDone,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return UserProfileTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      goal: goal ?? this.goal,
      level: level ?? this.level,
      daysPerWeek: daysPerWeek ?? this.daysPerWeek,
      units: units ?? this.units,
      bodyweightKg: bodyweightKg ?? this.bodyweightKg,
      ageYears: ageYears ?? this.ageYears,
      gender: gender ?? this.gender,
      heightCm: heightCm ?? this.heightCm,
      tutorialDone: tutorialDone ?? this.tutorialDone,
      onboardingDone: onboardingDone ?? this.onboardingDone,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (goal.present) {
      map['goal'] = Variable<String>(goal.value);
    }
    if (level.present) {
      map['level'] = Variable<String>(level.value);
    }
    if (daysPerWeek.present) {
      map['days_per_week'] = Variable<int>(daysPerWeek.value);
    }
    if (units.present) {
      map['units'] = Variable<String>(units.value);
    }
    if (bodyweightKg.present) {
      map['bodyweight_kg'] = Variable<double>(bodyweightKg.value);
    }
    if (ageYears.present) {
      map['age_years'] = Variable<int>(ageYears.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (heightCm.present) {
      map['height_cm'] = Variable<double>(heightCm.value);
    }
    if (tutorialDone.present) {
      map['tutorial_done'] = Variable<bool>(tutorialDone.value);
    }
    if (onboardingDone.present) {
      map['onboarding_done'] = Variable<bool>(onboardingDone.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfileTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('goal: $goal, ')
          ..write('level: $level, ')
          ..write('daysPerWeek: $daysPerWeek, ')
          ..write('units: $units, ')
          ..write('bodyweightKg: $bodyweightKg, ')
          ..write('ageYears: $ageYears, ')
          ..write('gender: $gender, ')
          ..write('heightCm: $heightCm, ')
          ..write('tutorialDone: $tutorialDone, ')
          ..write('onboardingDone: $onboardingDone, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SettingsTableTable extends SettingsTable
    with TableInfo<$SettingsTableTable, AppSettings> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('me'),
  );
  static const VerificationMeta _defaultSetsMeta = const VerificationMeta(
    'defaultSets',
  );
  @override
  late final GeneratedColumn<int> defaultSets = GeneratedColumn<int>(
    'default_sets',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _defaultRepsMeta = const VerificationMeta(
    'defaultReps',
  );
  @override
  late final GeneratedColumn<int> defaultReps = GeneratedColumn<int>(
    'default_reps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(10),
  );
  static const VerificationMeta _defaultRestSecMeta = const VerificationMeta(
    'defaultRestSec',
  );
  @override
  late final GeneratedColumn<int> defaultRestSec = GeneratedColumn<int>(
    'default_rest_sec',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(90),
  );
  static const VerificationMeta _barKgMeta = const VerificationMeta('barKg');
  @override
  late final GeneratedColumn<double> barKg = GeneratedColumn<double>(
    'bar_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(20),
  );
  static const VerificationMeta _platesJsonMeta = const VerificationMeta(
    'platesJson',
  );
  @override
  late final GeneratedColumn<String> platesJson = GeneratedColumn<String>(
    'plates_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(
      '[{"kg":25,"count":2},{"kg":20,"count":2},{"kg":15,"count":2},'
      '{"kg":10,"count":2},{"kg":5,"count":2},{"kg":2.5,"count":2},{"kg":1.25,"count":2}]',
    ),
  );
  static const VerificationMeta _themeMeta = const VerificationMeta('theme');
  @override
  late final GeneratedColumn<String> theme = GeneratedColumn<String>(
    'theme',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('dark'),
  );
  static const VerificationMeta _localeMeta = const VerificationMeta('locale');
  @override
  late final GeneratedColumn<String> locale = GeneratedColumn<String>(
    'locale',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _streakFreezesMonthMeta =
      const VerificationMeta('streakFreezesMonth');
  @override
  late final GeneratedColumn<int> streakFreezesMonth = GeneratedColumn<int>(
    'streak_freezes_month',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _showRirMeta = const VerificationMeta(
    'showRir',
  );
  @override
  late final GeneratedColumn<bool> showRir = GeneratedColumn<bool>(
    'show_rir',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("show_rir" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _suggestProgressionMeta =
      const VerificationMeta('suggestProgression');
  @override
  late final GeneratedColumn<bool> suggestProgression = GeneratedColumn<bool>(
    'suggest_progression',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("suggest_progression" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _accentMeta = const VerificationMeta('accent');
  @override
  late final GeneratedColumn<String> accent = GeneratedColumn<String>(
    'accent',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('volt'),
  );
  static const VerificationMeta _followSystemThemeMeta = const VerificationMeta(
    'followSystemTheme',
  );
  @override
  late final GeneratedColumn<bool> followSystemTheme = GeneratedColumn<bool>(
    'follow_system_theme',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("follow_system_theme" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _autoBackupMeta = const VerificationMeta(
    'autoBackup',
  );
  @override
  late final GeneratedColumn<bool> autoBackup = GeneratedColumn<bool>(
    'auto_backup',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("auto_backup" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _lastBackupAtMeta = const VerificationMeta(
    'lastBackupAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastBackupAt = GeneratedColumn<DateTime>(
    'last_backup_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastBackupNameMeta = const VerificationMeta(
    'lastBackupName',
  );
  @override
  late final GeneratedColumn<String> lastBackupName = GeneratedColumn<String>(
    'last_backup_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastBackupBytesMeta = const VerificationMeta(
    'lastBackupBytes',
  );
  @override
  late final GeneratedColumn<int> lastBackupBytes = GeneratedColumn<int>(
    'last_backup_bytes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _progressionRuleMeta = const VerificationMeta(
    'progressionRule',
  );
  @override
  late final GeneratedColumn<String> progressionRule = GeneratedColumn<String>(
    'progression_rule',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('all_reps'),
  );
  static const VerificationMeta _incUpperKgMeta = const VerificationMeta(
    'incUpperKg',
  );
  @override
  late final GeneratedColumn<double> incUpperKg = GeneratedColumn<double>(
    'inc_upper_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(2.5),
  );
  static const VerificationMeta _incLowerKgMeta = const VerificationMeta(
    'incLowerKg',
  );
  @override
  late final GeneratedColumn<double> incLowerKg = GeneratedColumn<double>(
    'inc_lower_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(5),
  );
  static const VerificationMeta _incDumbbellKgMeta = const VerificationMeta(
    'incDumbbellKg',
  );
  @override
  late final GeneratedColumn<double> incDumbbellKg = GeneratedColumn<double>(
    'inc_dumbbell_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(2),
  );
  static const VerificationMeta _deloadAfterFailsMeta = const VerificationMeta(
    'deloadAfterFails',
  );
  @override
  late final GeneratedColumn<bool> deloadAfterFails = GeneratedColumn<bool>(
    'deload_after_fails',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deload_after_fails" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    defaultSets,
    defaultReps,
    defaultRestSec,
    barKg,
    platesJson,
    theme,
    locale,
    streakFreezesMonth,
    showRir,
    suggestProgression,
    accent,
    followSystemTheme,
    autoBackup,
    lastBackupAt,
    lastBackupName,
    lastBackupBytes,
    progressionRule,
    incUpperKg,
    incLowerKg,
    incDumbbellKg,
    deloadAfterFails,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSettings> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('default_sets')) {
      context.handle(
        _defaultSetsMeta,
        defaultSets.isAcceptableOrUnknown(
          data['default_sets']!,
          _defaultSetsMeta,
        ),
      );
    }
    if (data.containsKey('default_reps')) {
      context.handle(
        _defaultRepsMeta,
        defaultReps.isAcceptableOrUnknown(
          data['default_reps']!,
          _defaultRepsMeta,
        ),
      );
    }
    if (data.containsKey('default_rest_sec')) {
      context.handle(
        _defaultRestSecMeta,
        defaultRestSec.isAcceptableOrUnknown(
          data['default_rest_sec']!,
          _defaultRestSecMeta,
        ),
      );
    }
    if (data.containsKey('bar_kg')) {
      context.handle(
        _barKgMeta,
        barKg.isAcceptableOrUnknown(data['bar_kg']!, _barKgMeta),
      );
    }
    if (data.containsKey('plates_json')) {
      context.handle(
        _platesJsonMeta,
        platesJson.isAcceptableOrUnknown(data['plates_json']!, _platesJsonMeta),
      );
    }
    if (data.containsKey('theme')) {
      context.handle(
        _themeMeta,
        theme.isAcceptableOrUnknown(data['theme']!, _themeMeta),
      );
    }
    if (data.containsKey('locale')) {
      context.handle(
        _localeMeta,
        locale.isAcceptableOrUnknown(data['locale']!, _localeMeta),
      );
    }
    if (data.containsKey('streak_freezes_month')) {
      context.handle(
        _streakFreezesMonthMeta,
        streakFreezesMonth.isAcceptableOrUnknown(
          data['streak_freezes_month']!,
          _streakFreezesMonthMeta,
        ),
      );
    }
    if (data.containsKey('show_rir')) {
      context.handle(
        _showRirMeta,
        showRir.isAcceptableOrUnknown(data['show_rir']!, _showRirMeta),
      );
    }
    if (data.containsKey('suggest_progression')) {
      context.handle(
        _suggestProgressionMeta,
        suggestProgression.isAcceptableOrUnknown(
          data['suggest_progression']!,
          _suggestProgressionMeta,
        ),
      );
    }
    if (data.containsKey('accent')) {
      context.handle(
        _accentMeta,
        accent.isAcceptableOrUnknown(data['accent']!, _accentMeta),
      );
    }
    if (data.containsKey('follow_system_theme')) {
      context.handle(
        _followSystemThemeMeta,
        followSystemTheme.isAcceptableOrUnknown(
          data['follow_system_theme']!,
          _followSystemThemeMeta,
        ),
      );
    }
    if (data.containsKey('auto_backup')) {
      context.handle(
        _autoBackupMeta,
        autoBackup.isAcceptableOrUnknown(data['auto_backup']!, _autoBackupMeta),
      );
    }
    if (data.containsKey('last_backup_at')) {
      context.handle(
        _lastBackupAtMeta,
        lastBackupAt.isAcceptableOrUnknown(
          data['last_backup_at']!,
          _lastBackupAtMeta,
        ),
      );
    }
    if (data.containsKey('last_backup_name')) {
      context.handle(
        _lastBackupNameMeta,
        lastBackupName.isAcceptableOrUnknown(
          data['last_backup_name']!,
          _lastBackupNameMeta,
        ),
      );
    }
    if (data.containsKey('last_backup_bytes')) {
      context.handle(
        _lastBackupBytesMeta,
        lastBackupBytes.isAcceptableOrUnknown(
          data['last_backup_bytes']!,
          _lastBackupBytesMeta,
        ),
      );
    }
    if (data.containsKey('progression_rule')) {
      context.handle(
        _progressionRuleMeta,
        progressionRule.isAcceptableOrUnknown(
          data['progression_rule']!,
          _progressionRuleMeta,
        ),
      );
    }
    if (data.containsKey('inc_upper_kg')) {
      context.handle(
        _incUpperKgMeta,
        incUpperKg.isAcceptableOrUnknown(
          data['inc_upper_kg']!,
          _incUpperKgMeta,
        ),
      );
    }
    if (data.containsKey('inc_lower_kg')) {
      context.handle(
        _incLowerKgMeta,
        incLowerKg.isAcceptableOrUnknown(
          data['inc_lower_kg']!,
          _incLowerKgMeta,
        ),
      );
    }
    if (data.containsKey('inc_dumbbell_kg')) {
      context.handle(
        _incDumbbellKgMeta,
        incDumbbellKg.isAcceptableOrUnknown(
          data['inc_dumbbell_kg']!,
          _incDumbbellKgMeta,
        ),
      );
    }
    if (data.containsKey('deload_after_fails')) {
      context.handle(
        _deloadAfterFailsMeta,
        deloadAfterFails.isAcceptableOrUnknown(
          data['deload_after_fails']!,
          _deloadAfterFailsMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSettings map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettings(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      defaultSets: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_sets'],
      )!,
      defaultReps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_reps'],
      )!,
      defaultRestSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_rest_sec'],
      )!,
      barKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bar_kg'],
      )!,
      platesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plates_json'],
      )!,
      theme: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme'],
      )!,
      locale: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}locale'],
      ),
      streakFreezesMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}streak_freezes_month'],
      )!,
      showRir: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}show_rir'],
      )!,
      suggestProgression: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}suggest_progression'],
      )!,
      accent: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}accent'],
      )!,
      followSystemTheme: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}follow_system_theme'],
      )!,
      autoBackup: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}auto_backup'],
      )!,
      lastBackupAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_backup_at'],
      ),
      lastBackupName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_backup_name'],
      ),
      lastBackupBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_backup_bytes'],
      ),
      progressionRule: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}progression_rule'],
      )!,
      incUpperKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}inc_upper_kg'],
      )!,
      incLowerKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}inc_lower_kg'],
      )!,
      incDumbbellKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}inc_dumbbell_kg'],
      )!,
      deloadAfterFails: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deload_after_fails'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SettingsTableTable createAlias(String alias) {
    return $SettingsTableTable(attachedDatabase, alias);
  }
}

class AppSettings extends DataClass implements Insertable<AppSettings> {
  final String id;
  final int defaultSets;
  final int defaultReps;
  final int defaultRestSec;
  final double barKg;
  final String platesJson;
  final String theme;
  final String? locale;
  final int streakFreezesMonth;

  /// v2: mostrar chips de RIR en el logger (opcional, nunca obligatorio).
  final bool showRir;

  /// v2: prellenar la serie con la mejora sugerida (+2,5 kg o +1 rep).
  final bool suggestProgression;

  /// v4: color de acento (volt · lime · cyan · coral) y seguir el tema del sistema.
  final String accent;
  final bool followSystemTheme;

  /// v4: copia automática semanal (domingos 22:00) y datos de la última copia.
  final bool autoBackup;
  final DateTime? lastBackupAt;
  final String? lastBackupName;
  final int? lastBackupBytes;

  /// v5: progresión automática fuera de planes (F17-12). Regla: all_reps · rir2.
  final String progressionRule;
  final double incUpperKg;
  final double incLowerKg;
  final double incDumbbellKg;
  final bool deloadAfterFails;
  final DateTime updatedAt;
  const AppSettings({
    required this.id,
    required this.defaultSets,
    required this.defaultReps,
    required this.defaultRestSec,
    required this.barKg,
    required this.platesJson,
    required this.theme,
    this.locale,
    required this.streakFreezesMonth,
    required this.showRir,
    required this.suggestProgression,
    required this.accent,
    required this.followSystemTheme,
    required this.autoBackup,
    this.lastBackupAt,
    this.lastBackupName,
    this.lastBackupBytes,
    required this.progressionRule,
    required this.incUpperKg,
    required this.incLowerKg,
    required this.incDumbbellKg,
    required this.deloadAfterFails,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['default_sets'] = Variable<int>(defaultSets);
    map['default_reps'] = Variable<int>(defaultReps);
    map['default_rest_sec'] = Variable<int>(defaultRestSec);
    map['bar_kg'] = Variable<double>(barKg);
    map['plates_json'] = Variable<String>(platesJson);
    map['theme'] = Variable<String>(theme);
    if (!nullToAbsent || locale != null) {
      map['locale'] = Variable<String>(locale);
    }
    map['streak_freezes_month'] = Variable<int>(streakFreezesMonth);
    map['show_rir'] = Variable<bool>(showRir);
    map['suggest_progression'] = Variable<bool>(suggestProgression);
    map['accent'] = Variable<String>(accent);
    map['follow_system_theme'] = Variable<bool>(followSystemTheme);
    map['auto_backup'] = Variable<bool>(autoBackup);
    if (!nullToAbsent || lastBackupAt != null) {
      map['last_backup_at'] = Variable<DateTime>(lastBackupAt);
    }
    if (!nullToAbsent || lastBackupName != null) {
      map['last_backup_name'] = Variable<String>(lastBackupName);
    }
    if (!nullToAbsent || lastBackupBytes != null) {
      map['last_backup_bytes'] = Variable<int>(lastBackupBytes);
    }
    map['progression_rule'] = Variable<String>(progressionRule);
    map['inc_upper_kg'] = Variable<double>(incUpperKg);
    map['inc_lower_kg'] = Variable<double>(incLowerKg);
    map['inc_dumbbell_kg'] = Variable<double>(incDumbbellKg);
    map['deload_after_fails'] = Variable<bool>(deloadAfterFails);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SettingsTableCompanion toCompanion(bool nullToAbsent) {
    return SettingsTableCompanion(
      id: Value(id),
      defaultSets: Value(defaultSets),
      defaultReps: Value(defaultReps),
      defaultRestSec: Value(defaultRestSec),
      barKg: Value(barKg),
      platesJson: Value(platesJson),
      theme: Value(theme),
      locale: locale == null && nullToAbsent
          ? const Value.absent()
          : Value(locale),
      streakFreezesMonth: Value(streakFreezesMonth),
      showRir: Value(showRir),
      suggestProgression: Value(suggestProgression),
      accent: Value(accent),
      followSystemTheme: Value(followSystemTheme),
      autoBackup: Value(autoBackup),
      lastBackupAt: lastBackupAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastBackupAt),
      lastBackupName: lastBackupName == null && nullToAbsent
          ? const Value.absent()
          : Value(lastBackupName),
      lastBackupBytes: lastBackupBytes == null && nullToAbsent
          ? const Value.absent()
          : Value(lastBackupBytes),
      progressionRule: Value(progressionRule),
      incUpperKg: Value(incUpperKg),
      incLowerKg: Value(incLowerKg),
      incDumbbellKg: Value(incDumbbellKg),
      deloadAfterFails: Value(deloadAfterFails),
      updatedAt: Value(updatedAt),
    );
  }

  factory AppSettings.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSettings(
      id: serializer.fromJson<String>(json['id']),
      defaultSets: serializer.fromJson<int>(json['defaultSets']),
      defaultReps: serializer.fromJson<int>(json['defaultReps']),
      defaultRestSec: serializer.fromJson<int>(json['defaultRestSec']),
      barKg: serializer.fromJson<double>(json['barKg']),
      platesJson: serializer.fromJson<String>(json['platesJson']),
      theme: serializer.fromJson<String>(json['theme']),
      locale: serializer.fromJson<String?>(json['locale']),
      streakFreezesMonth: serializer.fromJson<int>(json['streakFreezesMonth']),
      showRir: serializer.fromJson<bool>(json['showRir']),
      suggestProgression: serializer.fromJson<bool>(json['suggestProgression']),
      accent: serializer.fromJson<String>(json['accent']),
      followSystemTheme: serializer.fromJson<bool>(json['followSystemTheme']),
      autoBackup: serializer.fromJson<bool>(json['autoBackup']),
      lastBackupAt: serializer.fromJson<DateTime?>(json['lastBackupAt']),
      lastBackupName: serializer.fromJson<String?>(json['lastBackupName']),
      lastBackupBytes: serializer.fromJson<int?>(json['lastBackupBytes']),
      progressionRule: serializer.fromJson<String>(json['progressionRule']),
      incUpperKg: serializer.fromJson<double>(json['incUpperKg']),
      incLowerKg: serializer.fromJson<double>(json['incLowerKg']),
      incDumbbellKg: serializer.fromJson<double>(json['incDumbbellKg']),
      deloadAfterFails: serializer.fromJson<bool>(json['deloadAfterFails']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'defaultSets': serializer.toJson<int>(defaultSets),
      'defaultReps': serializer.toJson<int>(defaultReps),
      'defaultRestSec': serializer.toJson<int>(defaultRestSec),
      'barKg': serializer.toJson<double>(barKg),
      'platesJson': serializer.toJson<String>(platesJson),
      'theme': serializer.toJson<String>(theme),
      'locale': serializer.toJson<String?>(locale),
      'streakFreezesMonth': serializer.toJson<int>(streakFreezesMonth),
      'showRir': serializer.toJson<bool>(showRir),
      'suggestProgression': serializer.toJson<bool>(suggestProgression),
      'accent': serializer.toJson<String>(accent),
      'followSystemTheme': serializer.toJson<bool>(followSystemTheme),
      'autoBackup': serializer.toJson<bool>(autoBackup),
      'lastBackupAt': serializer.toJson<DateTime?>(lastBackupAt),
      'lastBackupName': serializer.toJson<String?>(lastBackupName),
      'lastBackupBytes': serializer.toJson<int?>(lastBackupBytes),
      'progressionRule': serializer.toJson<String>(progressionRule),
      'incUpperKg': serializer.toJson<double>(incUpperKg),
      'incLowerKg': serializer.toJson<double>(incLowerKg),
      'incDumbbellKg': serializer.toJson<double>(incDumbbellKg),
      'deloadAfterFails': serializer.toJson<bool>(deloadAfterFails),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  AppSettings copyWith({
    String? id,
    int? defaultSets,
    int? defaultReps,
    int? defaultRestSec,
    double? barKg,
    String? platesJson,
    String? theme,
    Value<String?> locale = const Value.absent(),
    int? streakFreezesMonth,
    bool? showRir,
    bool? suggestProgression,
    String? accent,
    bool? followSystemTheme,
    bool? autoBackup,
    Value<DateTime?> lastBackupAt = const Value.absent(),
    Value<String?> lastBackupName = const Value.absent(),
    Value<int?> lastBackupBytes = const Value.absent(),
    String? progressionRule,
    double? incUpperKg,
    double? incLowerKg,
    double? incDumbbellKg,
    bool? deloadAfterFails,
    DateTime? updatedAt,
  }) => AppSettings(
    id: id ?? this.id,
    defaultSets: defaultSets ?? this.defaultSets,
    defaultReps: defaultReps ?? this.defaultReps,
    defaultRestSec: defaultRestSec ?? this.defaultRestSec,
    barKg: barKg ?? this.barKg,
    platesJson: platesJson ?? this.platesJson,
    theme: theme ?? this.theme,
    locale: locale.present ? locale.value : this.locale,
    streakFreezesMonth: streakFreezesMonth ?? this.streakFreezesMonth,
    showRir: showRir ?? this.showRir,
    suggestProgression: suggestProgression ?? this.suggestProgression,
    accent: accent ?? this.accent,
    followSystemTheme: followSystemTheme ?? this.followSystemTheme,
    autoBackup: autoBackup ?? this.autoBackup,
    lastBackupAt: lastBackupAt.present ? lastBackupAt.value : this.lastBackupAt,
    lastBackupName: lastBackupName.present
        ? lastBackupName.value
        : this.lastBackupName,
    lastBackupBytes: lastBackupBytes.present
        ? lastBackupBytes.value
        : this.lastBackupBytes,
    progressionRule: progressionRule ?? this.progressionRule,
    incUpperKg: incUpperKg ?? this.incUpperKg,
    incLowerKg: incLowerKg ?? this.incLowerKg,
    incDumbbellKg: incDumbbellKg ?? this.incDumbbellKg,
    deloadAfterFails: deloadAfterFails ?? this.deloadAfterFails,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AppSettings copyWithCompanion(SettingsTableCompanion data) {
    return AppSettings(
      id: data.id.present ? data.id.value : this.id,
      defaultSets: data.defaultSets.present
          ? data.defaultSets.value
          : this.defaultSets,
      defaultReps: data.defaultReps.present
          ? data.defaultReps.value
          : this.defaultReps,
      defaultRestSec: data.defaultRestSec.present
          ? data.defaultRestSec.value
          : this.defaultRestSec,
      barKg: data.barKg.present ? data.barKg.value : this.barKg,
      platesJson: data.platesJson.present
          ? data.platesJson.value
          : this.platesJson,
      theme: data.theme.present ? data.theme.value : this.theme,
      locale: data.locale.present ? data.locale.value : this.locale,
      streakFreezesMonth: data.streakFreezesMonth.present
          ? data.streakFreezesMonth.value
          : this.streakFreezesMonth,
      showRir: data.showRir.present ? data.showRir.value : this.showRir,
      suggestProgression: data.suggestProgression.present
          ? data.suggestProgression.value
          : this.suggestProgression,
      accent: data.accent.present ? data.accent.value : this.accent,
      followSystemTheme: data.followSystemTheme.present
          ? data.followSystemTheme.value
          : this.followSystemTheme,
      autoBackup: data.autoBackup.present
          ? data.autoBackup.value
          : this.autoBackup,
      lastBackupAt: data.lastBackupAt.present
          ? data.lastBackupAt.value
          : this.lastBackupAt,
      lastBackupName: data.lastBackupName.present
          ? data.lastBackupName.value
          : this.lastBackupName,
      lastBackupBytes: data.lastBackupBytes.present
          ? data.lastBackupBytes.value
          : this.lastBackupBytes,
      progressionRule: data.progressionRule.present
          ? data.progressionRule.value
          : this.progressionRule,
      incUpperKg: data.incUpperKg.present
          ? data.incUpperKg.value
          : this.incUpperKg,
      incLowerKg: data.incLowerKg.present
          ? data.incLowerKg.value
          : this.incLowerKg,
      incDumbbellKg: data.incDumbbellKg.present
          ? data.incDumbbellKg.value
          : this.incDumbbellKg,
      deloadAfterFails: data.deloadAfterFails.present
          ? data.deloadAfterFails.value
          : this.deloadAfterFails,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettings(')
          ..write('id: $id, ')
          ..write('defaultSets: $defaultSets, ')
          ..write('defaultReps: $defaultReps, ')
          ..write('defaultRestSec: $defaultRestSec, ')
          ..write('barKg: $barKg, ')
          ..write('platesJson: $platesJson, ')
          ..write('theme: $theme, ')
          ..write('locale: $locale, ')
          ..write('streakFreezesMonth: $streakFreezesMonth, ')
          ..write('showRir: $showRir, ')
          ..write('suggestProgression: $suggestProgression, ')
          ..write('accent: $accent, ')
          ..write('followSystemTheme: $followSystemTheme, ')
          ..write('autoBackup: $autoBackup, ')
          ..write('lastBackupAt: $lastBackupAt, ')
          ..write('lastBackupName: $lastBackupName, ')
          ..write('lastBackupBytes: $lastBackupBytes, ')
          ..write('progressionRule: $progressionRule, ')
          ..write('incUpperKg: $incUpperKg, ')
          ..write('incLowerKg: $incLowerKg, ')
          ..write('incDumbbellKg: $incDumbbellKg, ')
          ..write('deloadAfterFails: $deloadAfterFails, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    defaultSets,
    defaultReps,
    defaultRestSec,
    barKg,
    platesJson,
    theme,
    locale,
    streakFreezesMonth,
    showRir,
    suggestProgression,
    accent,
    followSystemTheme,
    autoBackup,
    lastBackupAt,
    lastBackupName,
    lastBackupBytes,
    progressionRule,
    incUpperKg,
    incLowerKg,
    incDumbbellKg,
    deloadAfterFails,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSettings &&
          other.id == this.id &&
          other.defaultSets == this.defaultSets &&
          other.defaultReps == this.defaultReps &&
          other.defaultRestSec == this.defaultRestSec &&
          other.barKg == this.barKg &&
          other.platesJson == this.platesJson &&
          other.theme == this.theme &&
          other.locale == this.locale &&
          other.streakFreezesMonth == this.streakFreezesMonth &&
          other.showRir == this.showRir &&
          other.suggestProgression == this.suggestProgression &&
          other.accent == this.accent &&
          other.followSystemTheme == this.followSystemTheme &&
          other.autoBackup == this.autoBackup &&
          other.lastBackupAt == this.lastBackupAt &&
          other.lastBackupName == this.lastBackupName &&
          other.lastBackupBytes == this.lastBackupBytes &&
          other.progressionRule == this.progressionRule &&
          other.incUpperKg == this.incUpperKg &&
          other.incLowerKg == this.incLowerKg &&
          other.incDumbbellKg == this.incDumbbellKg &&
          other.deloadAfterFails == this.deloadAfterFails &&
          other.updatedAt == this.updatedAt);
}

class SettingsTableCompanion extends UpdateCompanion<AppSettings> {
  final Value<String> id;
  final Value<int> defaultSets;
  final Value<int> defaultReps;
  final Value<int> defaultRestSec;
  final Value<double> barKg;
  final Value<String> platesJson;
  final Value<String> theme;
  final Value<String?> locale;
  final Value<int> streakFreezesMonth;
  final Value<bool> showRir;
  final Value<bool> suggestProgression;
  final Value<String> accent;
  final Value<bool> followSystemTheme;
  final Value<bool> autoBackup;
  final Value<DateTime?> lastBackupAt;
  final Value<String?> lastBackupName;
  final Value<int?> lastBackupBytes;
  final Value<String> progressionRule;
  final Value<double> incUpperKg;
  final Value<double> incLowerKg;
  final Value<double> incDumbbellKg;
  final Value<bool> deloadAfterFails;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const SettingsTableCompanion({
    this.id = const Value.absent(),
    this.defaultSets = const Value.absent(),
    this.defaultReps = const Value.absent(),
    this.defaultRestSec = const Value.absent(),
    this.barKg = const Value.absent(),
    this.platesJson = const Value.absent(),
    this.theme = const Value.absent(),
    this.locale = const Value.absent(),
    this.streakFreezesMonth = const Value.absent(),
    this.showRir = const Value.absent(),
    this.suggestProgression = const Value.absent(),
    this.accent = const Value.absent(),
    this.followSystemTheme = const Value.absent(),
    this.autoBackup = const Value.absent(),
    this.lastBackupAt = const Value.absent(),
    this.lastBackupName = const Value.absent(),
    this.lastBackupBytes = const Value.absent(),
    this.progressionRule = const Value.absent(),
    this.incUpperKg = const Value.absent(),
    this.incLowerKg = const Value.absent(),
    this.incDumbbellKg = const Value.absent(),
    this.deloadAfterFails = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettingsTableCompanion.insert({
    this.id = const Value.absent(),
    this.defaultSets = const Value.absent(),
    this.defaultReps = const Value.absent(),
    this.defaultRestSec = const Value.absent(),
    this.barKg = const Value.absent(),
    this.platesJson = const Value.absent(),
    this.theme = const Value.absent(),
    this.locale = const Value.absent(),
    this.streakFreezesMonth = const Value.absent(),
    this.showRir = const Value.absent(),
    this.suggestProgression = const Value.absent(),
    this.accent = const Value.absent(),
    this.followSystemTheme = const Value.absent(),
    this.autoBackup = const Value.absent(),
    this.lastBackupAt = const Value.absent(),
    this.lastBackupName = const Value.absent(),
    this.lastBackupBytes = const Value.absent(),
    this.progressionRule = const Value.absent(),
    this.incUpperKg = const Value.absent(),
    this.incLowerKg = const Value.absent(),
    this.incDumbbellKg = const Value.absent(),
    this.deloadAfterFails = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  static Insertable<AppSettings> custom({
    Expression<String>? id,
    Expression<int>? defaultSets,
    Expression<int>? defaultReps,
    Expression<int>? defaultRestSec,
    Expression<double>? barKg,
    Expression<String>? platesJson,
    Expression<String>? theme,
    Expression<String>? locale,
    Expression<int>? streakFreezesMonth,
    Expression<bool>? showRir,
    Expression<bool>? suggestProgression,
    Expression<String>? accent,
    Expression<bool>? followSystemTheme,
    Expression<bool>? autoBackup,
    Expression<DateTime>? lastBackupAt,
    Expression<String>? lastBackupName,
    Expression<int>? lastBackupBytes,
    Expression<String>? progressionRule,
    Expression<double>? incUpperKg,
    Expression<double>? incLowerKg,
    Expression<double>? incDumbbellKg,
    Expression<bool>? deloadAfterFails,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (defaultSets != null) 'default_sets': defaultSets,
      if (defaultReps != null) 'default_reps': defaultReps,
      if (defaultRestSec != null) 'default_rest_sec': defaultRestSec,
      if (barKg != null) 'bar_kg': barKg,
      if (platesJson != null) 'plates_json': platesJson,
      if (theme != null) 'theme': theme,
      if (locale != null) 'locale': locale,
      if (streakFreezesMonth != null)
        'streak_freezes_month': streakFreezesMonth,
      if (showRir != null) 'show_rir': showRir,
      if (suggestProgression != null) 'suggest_progression': suggestProgression,
      if (accent != null) 'accent': accent,
      if (followSystemTheme != null) 'follow_system_theme': followSystemTheme,
      if (autoBackup != null) 'auto_backup': autoBackup,
      if (lastBackupAt != null) 'last_backup_at': lastBackupAt,
      if (lastBackupName != null) 'last_backup_name': lastBackupName,
      if (lastBackupBytes != null) 'last_backup_bytes': lastBackupBytes,
      if (progressionRule != null) 'progression_rule': progressionRule,
      if (incUpperKg != null) 'inc_upper_kg': incUpperKg,
      if (incLowerKg != null) 'inc_lower_kg': incLowerKg,
      if (incDumbbellKg != null) 'inc_dumbbell_kg': incDumbbellKg,
      if (deloadAfterFails != null) 'deload_after_fails': deloadAfterFails,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SettingsTableCompanion copyWith({
    Value<String>? id,
    Value<int>? defaultSets,
    Value<int>? defaultReps,
    Value<int>? defaultRestSec,
    Value<double>? barKg,
    Value<String>? platesJson,
    Value<String>? theme,
    Value<String?>? locale,
    Value<int>? streakFreezesMonth,
    Value<bool>? showRir,
    Value<bool>? suggestProgression,
    Value<String>? accent,
    Value<bool>? followSystemTheme,
    Value<bool>? autoBackup,
    Value<DateTime?>? lastBackupAt,
    Value<String?>? lastBackupName,
    Value<int?>? lastBackupBytes,
    Value<String>? progressionRule,
    Value<double>? incUpperKg,
    Value<double>? incLowerKg,
    Value<double>? incDumbbellKg,
    Value<bool>? deloadAfterFails,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return SettingsTableCompanion(
      id: id ?? this.id,
      defaultSets: defaultSets ?? this.defaultSets,
      defaultReps: defaultReps ?? this.defaultReps,
      defaultRestSec: defaultRestSec ?? this.defaultRestSec,
      barKg: barKg ?? this.barKg,
      platesJson: platesJson ?? this.platesJson,
      theme: theme ?? this.theme,
      locale: locale ?? this.locale,
      streakFreezesMonth: streakFreezesMonth ?? this.streakFreezesMonth,
      showRir: showRir ?? this.showRir,
      suggestProgression: suggestProgression ?? this.suggestProgression,
      accent: accent ?? this.accent,
      followSystemTheme: followSystemTheme ?? this.followSystemTheme,
      autoBackup: autoBackup ?? this.autoBackup,
      lastBackupAt: lastBackupAt ?? this.lastBackupAt,
      lastBackupName: lastBackupName ?? this.lastBackupName,
      lastBackupBytes: lastBackupBytes ?? this.lastBackupBytes,
      progressionRule: progressionRule ?? this.progressionRule,
      incUpperKg: incUpperKg ?? this.incUpperKg,
      incLowerKg: incLowerKg ?? this.incLowerKg,
      incDumbbellKg: incDumbbellKg ?? this.incDumbbellKg,
      deloadAfterFails: deloadAfterFails ?? this.deloadAfterFails,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (defaultSets.present) {
      map['default_sets'] = Variable<int>(defaultSets.value);
    }
    if (defaultReps.present) {
      map['default_reps'] = Variable<int>(defaultReps.value);
    }
    if (defaultRestSec.present) {
      map['default_rest_sec'] = Variable<int>(defaultRestSec.value);
    }
    if (barKg.present) {
      map['bar_kg'] = Variable<double>(barKg.value);
    }
    if (platesJson.present) {
      map['plates_json'] = Variable<String>(platesJson.value);
    }
    if (theme.present) {
      map['theme'] = Variable<String>(theme.value);
    }
    if (locale.present) {
      map['locale'] = Variable<String>(locale.value);
    }
    if (streakFreezesMonth.present) {
      map['streak_freezes_month'] = Variable<int>(streakFreezesMonth.value);
    }
    if (showRir.present) {
      map['show_rir'] = Variable<bool>(showRir.value);
    }
    if (suggestProgression.present) {
      map['suggest_progression'] = Variable<bool>(suggestProgression.value);
    }
    if (accent.present) {
      map['accent'] = Variable<String>(accent.value);
    }
    if (followSystemTheme.present) {
      map['follow_system_theme'] = Variable<bool>(followSystemTheme.value);
    }
    if (autoBackup.present) {
      map['auto_backup'] = Variable<bool>(autoBackup.value);
    }
    if (lastBackupAt.present) {
      map['last_backup_at'] = Variable<DateTime>(lastBackupAt.value);
    }
    if (lastBackupName.present) {
      map['last_backup_name'] = Variable<String>(lastBackupName.value);
    }
    if (lastBackupBytes.present) {
      map['last_backup_bytes'] = Variable<int>(lastBackupBytes.value);
    }
    if (progressionRule.present) {
      map['progression_rule'] = Variable<String>(progressionRule.value);
    }
    if (incUpperKg.present) {
      map['inc_upper_kg'] = Variable<double>(incUpperKg.value);
    }
    if (incLowerKg.present) {
      map['inc_lower_kg'] = Variable<double>(incLowerKg.value);
    }
    if (incDumbbellKg.present) {
      map['inc_dumbbell_kg'] = Variable<double>(incDumbbellKg.value);
    }
    if (deloadAfterFails.present) {
      map['deload_after_fails'] = Variable<bool>(deloadAfterFails.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsTableCompanion(')
          ..write('id: $id, ')
          ..write('defaultSets: $defaultSets, ')
          ..write('defaultReps: $defaultReps, ')
          ..write('defaultRestSec: $defaultRestSec, ')
          ..write('barKg: $barKg, ')
          ..write('platesJson: $platesJson, ')
          ..write('theme: $theme, ')
          ..write('locale: $locale, ')
          ..write('streakFreezesMonth: $streakFreezesMonth, ')
          ..write('showRir: $showRir, ')
          ..write('suggestProgression: $suggestProgression, ')
          ..write('accent: $accent, ')
          ..write('followSystemTheme: $followSystemTheme, ')
          ..write('autoBackup: $autoBackup, ')
          ..write('lastBackupAt: $lastBackupAt, ')
          ..write('lastBackupName: $lastBackupName, ')
          ..write('lastBackupBytes: $lastBackupBytes, ')
          ..write('progressionRule: $progressionRule, ')
          ..write('incUpperKg: $incUpperKg, ')
          ..write('incLowerKg: $incLowerKg, ')
          ..write('incDumbbellKg: $incDumbbellKg, ')
          ..write('deloadAfterFails: $deloadAfterFails, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppMetaTableTable extends AppMetaTable
    with TableInfo<$AppMetaTableTable, AppMetaEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppMetaTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_meta';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppMetaEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppMetaEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppMetaEntry(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $AppMetaTableTable createAlias(String alias) {
    return $AppMetaTableTable(attachedDatabase, alias);
  }
}

class AppMetaEntry extends DataClass implements Insertable<AppMetaEntry> {
  final String key;
  final String value;
  const AppMetaEntry({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  AppMetaTableCompanion toCompanion(bool nullToAbsent) {
    return AppMetaTableCompanion(key: Value(key), value: Value(value));
  }

  factory AppMetaEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppMetaEntry(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  AppMetaEntry copyWith({String? key, String? value}) =>
      AppMetaEntry(key: key ?? this.key, value: value ?? this.value);
  AppMetaEntry copyWithCompanion(AppMetaTableCompanion data) {
    return AppMetaEntry(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppMetaEntry(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppMetaEntry &&
          other.key == this.key &&
          other.value == this.value);
}

class AppMetaTableCompanion extends UpdateCompanion<AppMetaEntry> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const AppMetaTableCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppMetaTableCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<AppMetaEntry> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppMetaTableCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return AppMetaTableCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppMetaTableCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExercisesTable extends Exercises
    with TableInfo<$ExercisesTable, Exercise> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExercisesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameEsMeta = const VerificationMeta('nameEs');
  @override
  late final GeneratedColumn<String> nameEs = GeneratedColumn<String>(
    'name_es',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameEnMeta = const VerificationMeta('nameEn');
  @override
  late final GeneratedColumn<String> nameEn = GeneratedColumn<String>(
    'name_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _logTypeMeta = const VerificationMeta(
    'logType',
  );
  @override
  late final GeneratedColumn<String> logType = GeneratedColumn<String>(
    'log_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('peso_reps'),
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  equipmentJson = GeneratedColumn<String>(
    'equipment_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  ).withConverter<List<String>>($ExercisesTable.$converterequipmentJson);
  static const VerificationMeta _difficultyMeta = const VerificationMeta(
    'difficulty',
  );
  @override
  late final GeneratedColumn<int> difficulty = GeneratedColumn<int>(
    'difficulty',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2),
  );
  static const VerificationMeta _isCustomMeta = const VerificationMeta(
    'isCustom',
  );
  @override
  late final GeneratedColumn<bool> isCustom = GeneratedColumn<bool>(
    'is_custom',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_custom" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isFavoriteMeta = const VerificationMeta(
    'isFavorite',
  );
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
    'is_favorite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_favorite" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _contentVersionMeta = const VerificationMeta(
    'contentVersion',
  );
  @override
  late final GeneratedColumn<int> contentVersion = GeneratedColumn<int>(
    'content_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nameEs,
    nameEn,
    slug,
    type,
    logType,
    equipmentJson,
    difficulty,
    isCustom,
    isFavorite,
    contentVersion,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exercises';
  @override
  VerificationContext validateIntegrity(
    Insertable<Exercise> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name_es')) {
      context.handle(
        _nameEsMeta,
        nameEs.isAcceptableOrUnknown(data['name_es']!, _nameEsMeta),
      );
    } else if (isInserting) {
      context.missing(_nameEsMeta);
    }
    if (data.containsKey('name_en')) {
      context.handle(
        _nameEnMeta,
        nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta),
      );
    } else if (isInserting) {
      context.missing(_nameEnMeta);
    }
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('log_type')) {
      context.handle(
        _logTypeMeta,
        logType.isAcceptableOrUnknown(data['log_type']!, _logTypeMeta),
      );
    }
    if (data.containsKey('difficulty')) {
      context.handle(
        _difficultyMeta,
        difficulty.isAcceptableOrUnknown(data['difficulty']!, _difficultyMeta),
      );
    }
    if (data.containsKey('is_custom')) {
      context.handle(
        _isCustomMeta,
        isCustom.isAcceptableOrUnknown(data['is_custom']!, _isCustomMeta),
      );
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
        _isFavoriteMeta,
        isFavorite.isAcceptableOrUnknown(data['is_favorite']!, _isFavoriteMeta),
      );
    }
    if (data.containsKey('content_version')) {
      context.handle(
        _contentVersionMeta,
        contentVersion.isAcceptableOrUnknown(
          data['content_version']!,
          _contentVersionMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Exercise map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Exercise(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      nameEs: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_es'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      )!,
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      logType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}log_type'],
      )!,
      equipmentJson: $ExercisesTable.$converterequipmentJson.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}equipment_json'],
        )!,
      ),
      difficulty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}difficulty'],
      )!,
      isCustom: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_custom'],
      )!,
      isFavorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favorite'],
      )!,
      contentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_version'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $ExercisesTable createAlias(String alias) {
    return $ExercisesTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $converterequipmentJson =
      const StringListConverter();
}

class Exercise extends DataClass implements Insertable<Exercise> {
  /// Seed: slug estable (`squat_back`). Personalizado: UUID.
  final String id;
  final String nameEs;
  final String nameEn;

  /// Nombre normalizado sin acentos para buscar ("press banca" encuentra "Press de banca").
  final String slug;

  /// compuesto · aislado
  final String type;

  /// peso_reps · reps · tiempo
  final String logType;
  final List<String> equipmentJson;
  final int difficulty;
  final bool isCustom;
  final bool isFavorite;
  final int contentVersion;
  final DateTime? deletedAt;
  const Exercise({
    required this.id,
    required this.nameEs,
    required this.nameEn,
    required this.slug,
    required this.type,
    required this.logType,
    required this.equipmentJson,
    required this.difficulty,
    required this.isCustom,
    required this.isFavorite,
    required this.contentVersion,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name_es'] = Variable<String>(nameEs);
    map['name_en'] = Variable<String>(nameEn);
    map['slug'] = Variable<String>(slug);
    map['type'] = Variable<String>(type);
    map['log_type'] = Variable<String>(logType);
    {
      map['equipment_json'] = Variable<String>(
        $ExercisesTable.$converterequipmentJson.toSql(equipmentJson),
      );
    }
    map['difficulty'] = Variable<int>(difficulty);
    map['is_custom'] = Variable<bool>(isCustom);
    map['is_favorite'] = Variable<bool>(isFavorite);
    map['content_version'] = Variable<int>(contentVersion);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  ExercisesCompanion toCompanion(bool nullToAbsent) {
    return ExercisesCompanion(
      id: Value(id),
      nameEs: Value(nameEs),
      nameEn: Value(nameEn),
      slug: Value(slug),
      type: Value(type),
      logType: Value(logType),
      equipmentJson: Value(equipmentJson),
      difficulty: Value(difficulty),
      isCustom: Value(isCustom),
      isFavorite: Value(isFavorite),
      contentVersion: Value(contentVersion),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory Exercise.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Exercise(
      id: serializer.fromJson<String>(json['id']),
      nameEs: serializer.fromJson<String>(json['nameEs']),
      nameEn: serializer.fromJson<String>(json['nameEn']),
      slug: serializer.fromJson<String>(json['slug']),
      type: serializer.fromJson<String>(json['type']),
      logType: serializer.fromJson<String>(json['logType']),
      equipmentJson: serializer.fromJson<List<String>>(json['equipmentJson']),
      difficulty: serializer.fromJson<int>(json['difficulty']),
      isCustom: serializer.fromJson<bool>(json['isCustom']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
      contentVersion: serializer.fromJson<int>(json['contentVersion']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nameEs': serializer.toJson<String>(nameEs),
      'nameEn': serializer.toJson<String>(nameEn),
      'slug': serializer.toJson<String>(slug),
      'type': serializer.toJson<String>(type),
      'logType': serializer.toJson<String>(logType),
      'equipmentJson': serializer.toJson<List<String>>(equipmentJson),
      'difficulty': serializer.toJson<int>(difficulty),
      'isCustom': serializer.toJson<bool>(isCustom),
      'isFavorite': serializer.toJson<bool>(isFavorite),
      'contentVersion': serializer.toJson<int>(contentVersion),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  Exercise copyWith({
    String? id,
    String? nameEs,
    String? nameEn,
    String? slug,
    String? type,
    String? logType,
    List<String>? equipmentJson,
    int? difficulty,
    bool? isCustom,
    bool? isFavorite,
    int? contentVersion,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => Exercise(
    id: id ?? this.id,
    nameEs: nameEs ?? this.nameEs,
    nameEn: nameEn ?? this.nameEn,
    slug: slug ?? this.slug,
    type: type ?? this.type,
    logType: logType ?? this.logType,
    equipmentJson: equipmentJson ?? this.equipmentJson,
    difficulty: difficulty ?? this.difficulty,
    isCustom: isCustom ?? this.isCustom,
    isFavorite: isFavorite ?? this.isFavorite,
    contentVersion: contentVersion ?? this.contentVersion,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  Exercise copyWithCompanion(ExercisesCompanion data) {
    return Exercise(
      id: data.id.present ? data.id.value : this.id,
      nameEs: data.nameEs.present ? data.nameEs.value : this.nameEs,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      slug: data.slug.present ? data.slug.value : this.slug,
      type: data.type.present ? data.type.value : this.type,
      logType: data.logType.present ? data.logType.value : this.logType,
      equipmentJson: data.equipmentJson.present
          ? data.equipmentJson.value
          : this.equipmentJson,
      difficulty: data.difficulty.present
          ? data.difficulty.value
          : this.difficulty,
      isCustom: data.isCustom.present ? data.isCustom.value : this.isCustom,
      isFavorite: data.isFavorite.present
          ? data.isFavorite.value
          : this.isFavorite,
      contentVersion: data.contentVersion.present
          ? data.contentVersion.value
          : this.contentVersion,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Exercise(')
          ..write('id: $id, ')
          ..write('nameEs: $nameEs, ')
          ..write('nameEn: $nameEn, ')
          ..write('slug: $slug, ')
          ..write('type: $type, ')
          ..write('logType: $logType, ')
          ..write('equipmentJson: $equipmentJson, ')
          ..write('difficulty: $difficulty, ')
          ..write('isCustom: $isCustom, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nameEs,
    nameEn,
    slug,
    type,
    logType,
    equipmentJson,
    difficulty,
    isCustom,
    isFavorite,
    contentVersion,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Exercise &&
          other.id == this.id &&
          other.nameEs == this.nameEs &&
          other.nameEn == this.nameEn &&
          other.slug == this.slug &&
          other.type == this.type &&
          other.logType == this.logType &&
          other.equipmentJson == this.equipmentJson &&
          other.difficulty == this.difficulty &&
          other.isCustom == this.isCustom &&
          other.isFavorite == this.isFavorite &&
          other.contentVersion == this.contentVersion &&
          other.deletedAt == this.deletedAt);
}

class ExercisesCompanion extends UpdateCompanion<Exercise> {
  final Value<String> id;
  final Value<String> nameEs;
  final Value<String> nameEn;
  final Value<String> slug;
  final Value<String> type;
  final Value<String> logType;
  final Value<List<String>> equipmentJson;
  final Value<int> difficulty;
  final Value<bool> isCustom;
  final Value<bool> isFavorite;
  final Value<int> contentVersion;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const ExercisesCompanion({
    this.id = const Value.absent(),
    this.nameEs = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.slug = const Value.absent(),
    this.type = const Value.absent(),
    this.logType = const Value.absent(),
    this.equipmentJson = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExercisesCompanion.insert({
    required String id,
    required String nameEs,
    required String nameEn,
    required String slug,
    required String type,
    this.logType = const Value.absent(),
    this.equipmentJson = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.contentVersion = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nameEs = Value(nameEs),
       nameEn = Value(nameEn),
       slug = Value(slug),
       type = Value(type);
  static Insertable<Exercise> custom({
    Expression<String>? id,
    Expression<String>? nameEs,
    Expression<String>? nameEn,
    Expression<String>? slug,
    Expression<String>? type,
    Expression<String>? logType,
    Expression<String>? equipmentJson,
    Expression<int>? difficulty,
    Expression<bool>? isCustom,
    Expression<bool>? isFavorite,
    Expression<int>? contentVersion,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nameEs != null) 'name_es': nameEs,
      if (nameEn != null) 'name_en': nameEn,
      if (slug != null) 'slug': slug,
      if (type != null) 'type': type,
      if (logType != null) 'log_type': logType,
      if (equipmentJson != null) 'equipment_json': equipmentJson,
      if (difficulty != null) 'difficulty': difficulty,
      if (isCustom != null) 'is_custom': isCustom,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (contentVersion != null) 'content_version': contentVersion,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExercisesCompanion copyWith({
    Value<String>? id,
    Value<String>? nameEs,
    Value<String>? nameEn,
    Value<String>? slug,
    Value<String>? type,
    Value<String>? logType,
    Value<List<String>>? equipmentJson,
    Value<int>? difficulty,
    Value<bool>? isCustom,
    Value<bool>? isFavorite,
    Value<int>? contentVersion,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return ExercisesCompanion(
      id: id ?? this.id,
      nameEs: nameEs ?? this.nameEs,
      nameEn: nameEn ?? this.nameEn,
      slug: slug ?? this.slug,
      type: type ?? this.type,
      logType: logType ?? this.logType,
      equipmentJson: equipmentJson ?? this.equipmentJson,
      difficulty: difficulty ?? this.difficulty,
      isCustom: isCustom ?? this.isCustom,
      isFavorite: isFavorite ?? this.isFavorite,
      contentVersion: contentVersion ?? this.contentVersion,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nameEs.present) {
      map['name_es'] = Variable<String>(nameEs.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (logType.present) {
      map['log_type'] = Variable<String>(logType.value);
    }
    if (equipmentJson.present) {
      map['equipment_json'] = Variable<String>(
        $ExercisesTable.$converterequipmentJson.toSql(equipmentJson.value),
      );
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<int>(difficulty.value);
    }
    if (isCustom.present) {
      map['is_custom'] = Variable<bool>(isCustom.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    if (contentVersion.present) {
      map['content_version'] = Variable<int>(contentVersion.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExercisesCompanion(')
          ..write('id: $id, ')
          ..write('nameEs: $nameEs, ')
          ..write('nameEn: $nameEn, ')
          ..write('slug: $slug, ')
          ..write('type: $type, ')
          ..write('logType: $logType, ')
          ..write('equipmentJson: $equipmentJson, ')
          ..write('difficulty: $difficulty, ')
          ..write('isCustom: $isCustom, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('contentVersion: $contentVersion, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExerciseContentsTable extends ExerciseContents
    with TableInfo<$ExerciseContentsTable, ExerciseContent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExerciseContentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  @override
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
    'exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES exercises (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _descriptionEsMeta = const VerificationMeta(
    'descriptionEs',
  );
  @override
  late final GeneratedColumn<String> descriptionEs = GeneratedColumn<String>(
    'description_es',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionEnMeta = const VerificationMeta(
    'descriptionEn',
  );
  @override
  late final GeneratedColumn<String> descriptionEn = GeneratedColumn<String>(
    'description_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _purposeEsMeta = const VerificationMeta(
    'purposeEs',
  );
  @override
  late final GeneratedColumn<String> purposeEs = GeneratedColumn<String>(
    'purpose_es',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _purposeEnMeta = const VerificationMeta(
    'purposeEn',
  );
  @override
  late final GeneratedColumn<String> purposeEn = GeneratedColumn<String>(
    'purpose_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> stepsJson =
      GeneratedColumn<String>(
        'steps_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<String>>($ExerciseContentsTable.$converterstepsJson);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  benefitsJson = GeneratedColumn<String>(
    'benefits_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<List<String>>($ExerciseContentsTable.$converterbenefitsJson);
  static const VerificationMeta _mistakesJsonMeta = const VerificationMeta(
    'mistakesJson',
  );
  @override
  late final GeneratedColumn<String> mistakesJson = GeneratedColumn<String>(
    'mistakes_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _demoFramesJsonMeta = const VerificationMeta(
    'demoFramesJson',
  );
  @override
  late final GeneratedColumn<String> demoFramesJson = GeneratedColumn<String>(
    'demo_frames_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _breathingEsMeta = const VerificationMeta(
    'breathingEs',
  );
  @override
  late final GeneratedColumn<String> breathingEs = GeneratedColumn<String>(
    'breathing_es',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _videoUrlMeta = const VerificationMeta(
    'videoUrl',
  );
  @override
  late final GeneratedColumn<String> videoUrl = GeneratedColumn<String>(
    'video_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _extrasJsonMeta = const VerificationMeta(
    'extrasJson',
  );
  @override
  late final GeneratedColumn<String> extrasJson = GeneratedColumn<String>(
    'extras_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentEnJsonMeta = const VerificationMeta(
    'contentEnJson',
  );
  @override
  late final GeneratedColumn<String> contentEnJson = GeneratedColumn<String>(
    'content_en_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    exerciseId,
    descriptionEs,
    descriptionEn,
    purposeEs,
    purposeEn,
    stepsJson,
    benefitsJson,
    mistakesJson,
    demoFramesJson,
    breathingEs,
    videoUrl,
    extrasJson,
    contentEnJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exercise_content';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExerciseContent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('description_es')) {
      context.handle(
        _descriptionEsMeta,
        descriptionEs.isAcceptableOrUnknown(
          data['description_es']!,
          _descriptionEsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionEsMeta);
    }
    if (data.containsKey('description_en')) {
      context.handle(
        _descriptionEnMeta,
        descriptionEn.isAcceptableOrUnknown(
          data['description_en']!,
          _descriptionEnMeta,
        ),
      );
    }
    if (data.containsKey('purpose_es')) {
      context.handle(
        _purposeEsMeta,
        purposeEs.isAcceptableOrUnknown(data['purpose_es']!, _purposeEsMeta),
      );
    } else if (isInserting) {
      context.missing(_purposeEsMeta);
    }
    if (data.containsKey('purpose_en')) {
      context.handle(
        _purposeEnMeta,
        purposeEn.isAcceptableOrUnknown(data['purpose_en']!, _purposeEnMeta),
      );
    }
    if (data.containsKey('mistakes_json')) {
      context.handle(
        _mistakesJsonMeta,
        mistakesJson.isAcceptableOrUnknown(
          data['mistakes_json']!,
          _mistakesJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_mistakesJsonMeta);
    }
    if (data.containsKey('demo_frames_json')) {
      context.handle(
        _demoFramesJsonMeta,
        demoFramesJson.isAcceptableOrUnknown(
          data['demo_frames_json']!,
          _demoFramesJsonMeta,
        ),
      );
    }
    if (data.containsKey('breathing_es')) {
      context.handle(
        _breathingEsMeta,
        breathingEs.isAcceptableOrUnknown(
          data['breathing_es']!,
          _breathingEsMeta,
        ),
      );
    }
    if (data.containsKey('video_url')) {
      context.handle(
        _videoUrlMeta,
        videoUrl.isAcceptableOrUnknown(data['video_url']!, _videoUrlMeta),
      );
    }
    if (data.containsKey('extras_json')) {
      context.handle(
        _extrasJsonMeta,
        extrasJson.isAcceptableOrUnknown(data['extras_json']!, _extrasJsonMeta),
      );
    }
    if (data.containsKey('content_en_json')) {
      context.handle(
        _contentEnJsonMeta,
        contentEnJson.isAcceptableOrUnknown(
          data['content_en_json']!,
          _contentEnJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {exerciseId};
  @override
  ExerciseContent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExerciseContent(
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_id'],
      )!,
      descriptionEs: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description_es'],
      )!,
      descriptionEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description_en'],
      ),
      purposeEs: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}purpose_es'],
      )!,
      purposeEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}purpose_en'],
      ),
      stepsJson: $ExerciseContentsTable.$converterstepsJson.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}steps_json'],
        )!,
      ),
      benefitsJson: $ExerciseContentsTable.$converterbenefitsJson.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}benefits_json'],
        )!,
      ),
      mistakesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mistakes_json'],
      )!,
      demoFramesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}demo_frames_json'],
      )!,
      breathingEs: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}breathing_es'],
      ),
      videoUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}video_url'],
      ),
      extrasJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}extras_json'],
      ),
      contentEnJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_en_json'],
      ),
    );
  }

  @override
  $ExerciseContentsTable createAlias(String alias) {
    return $ExerciseContentsTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $converterstepsJson =
      const StringListConverter();
  static TypeConverter<List<String>, String> $converterbenefitsJson =
      const StringListConverter();
}

class ExerciseContent extends DataClass implements Insertable<ExerciseContent> {
  final String exerciseId;
  final String descriptionEs;
  final String? descriptionEn;
  final String purposeEs;
  final String? purposeEn;

  /// JSON: lista de pasos (cues) en español.
  final List<String> stepsJson;
  final List<String> benefitsJson;

  /// JSON: `[{title, highlight:[parte], callout}]`. Se decodifica en el repositorio.
  final String mistakesJson;

  /// JSON: `[{index, caption, asset}]` (4 fotogramas de la demo, F05-06).
  final String demoFramesJson;

  /// Consejo de respiración (v3).
  final String? breathingEs;
  final String? videoUrl;

  /// Ficha ampliada (v8, Fase 7D): JSON con `suits`, `adjust`, `cautions`
  /// (zona → texto) y `variants`. null = ficha sin ampliar.
  final String? extrasJson;

  /// Ficha en inglés (v9, seed v7): JSON con las mismas claves que la ficha en español
  /// (description, purpose, steps, benefits, mistakes, breathing, frames, suits, adjust,
  /// cautions, variants). null = sin traducir → se muestra el español.
  final String? contentEnJson;
  const ExerciseContent({
    required this.exerciseId,
    required this.descriptionEs,
    this.descriptionEn,
    required this.purposeEs,
    this.purposeEn,
    required this.stepsJson,
    required this.benefitsJson,
    required this.mistakesJson,
    required this.demoFramesJson,
    this.breathingEs,
    this.videoUrl,
    this.extrasJson,
    this.contentEnJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['exercise_id'] = Variable<String>(exerciseId);
    map['description_es'] = Variable<String>(descriptionEs);
    if (!nullToAbsent || descriptionEn != null) {
      map['description_en'] = Variable<String>(descriptionEn);
    }
    map['purpose_es'] = Variable<String>(purposeEs);
    if (!nullToAbsent || purposeEn != null) {
      map['purpose_en'] = Variable<String>(purposeEn);
    }
    {
      map['steps_json'] = Variable<String>(
        $ExerciseContentsTable.$converterstepsJson.toSql(stepsJson),
      );
    }
    {
      map['benefits_json'] = Variable<String>(
        $ExerciseContentsTable.$converterbenefitsJson.toSql(benefitsJson),
      );
    }
    map['mistakes_json'] = Variable<String>(mistakesJson);
    map['demo_frames_json'] = Variable<String>(demoFramesJson);
    if (!nullToAbsent || breathingEs != null) {
      map['breathing_es'] = Variable<String>(breathingEs);
    }
    if (!nullToAbsent || videoUrl != null) {
      map['video_url'] = Variable<String>(videoUrl);
    }
    if (!nullToAbsent || extrasJson != null) {
      map['extras_json'] = Variable<String>(extrasJson);
    }
    if (!nullToAbsent || contentEnJson != null) {
      map['content_en_json'] = Variable<String>(contentEnJson);
    }
    return map;
  }

  ExerciseContentsCompanion toCompanion(bool nullToAbsent) {
    return ExerciseContentsCompanion(
      exerciseId: Value(exerciseId),
      descriptionEs: Value(descriptionEs),
      descriptionEn: descriptionEn == null && nullToAbsent
          ? const Value.absent()
          : Value(descriptionEn),
      purposeEs: Value(purposeEs),
      purposeEn: purposeEn == null && nullToAbsent
          ? const Value.absent()
          : Value(purposeEn),
      stepsJson: Value(stepsJson),
      benefitsJson: Value(benefitsJson),
      mistakesJson: Value(mistakesJson),
      demoFramesJson: Value(demoFramesJson),
      breathingEs: breathingEs == null && nullToAbsent
          ? const Value.absent()
          : Value(breathingEs),
      videoUrl: videoUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(videoUrl),
      extrasJson: extrasJson == null && nullToAbsent
          ? const Value.absent()
          : Value(extrasJson),
      contentEnJson: contentEnJson == null && nullToAbsent
          ? const Value.absent()
          : Value(contentEnJson),
    );
  }

  factory ExerciseContent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExerciseContent(
      exerciseId: serializer.fromJson<String>(json['exerciseId']),
      descriptionEs: serializer.fromJson<String>(json['descriptionEs']),
      descriptionEn: serializer.fromJson<String?>(json['descriptionEn']),
      purposeEs: serializer.fromJson<String>(json['purposeEs']),
      purposeEn: serializer.fromJson<String?>(json['purposeEn']),
      stepsJson: serializer.fromJson<List<String>>(json['stepsJson']),
      benefitsJson: serializer.fromJson<List<String>>(json['benefitsJson']),
      mistakesJson: serializer.fromJson<String>(json['mistakesJson']),
      demoFramesJson: serializer.fromJson<String>(json['demoFramesJson']),
      breathingEs: serializer.fromJson<String?>(json['breathingEs']),
      videoUrl: serializer.fromJson<String?>(json['videoUrl']),
      extrasJson: serializer.fromJson<String?>(json['extrasJson']),
      contentEnJson: serializer.fromJson<String?>(json['contentEnJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'exerciseId': serializer.toJson<String>(exerciseId),
      'descriptionEs': serializer.toJson<String>(descriptionEs),
      'descriptionEn': serializer.toJson<String?>(descriptionEn),
      'purposeEs': serializer.toJson<String>(purposeEs),
      'purposeEn': serializer.toJson<String?>(purposeEn),
      'stepsJson': serializer.toJson<List<String>>(stepsJson),
      'benefitsJson': serializer.toJson<List<String>>(benefitsJson),
      'mistakesJson': serializer.toJson<String>(mistakesJson),
      'demoFramesJson': serializer.toJson<String>(demoFramesJson),
      'breathingEs': serializer.toJson<String?>(breathingEs),
      'videoUrl': serializer.toJson<String?>(videoUrl),
      'extrasJson': serializer.toJson<String?>(extrasJson),
      'contentEnJson': serializer.toJson<String?>(contentEnJson),
    };
  }

  ExerciseContent copyWith({
    String? exerciseId,
    String? descriptionEs,
    Value<String?> descriptionEn = const Value.absent(),
    String? purposeEs,
    Value<String?> purposeEn = const Value.absent(),
    List<String>? stepsJson,
    List<String>? benefitsJson,
    String? mistakesJson,
    String? demoFramesJson,
    Value<String?> breathingEs = const Value.absent(),
    Value<String?> videoUrl = const Value.absent(),
    Value<String?> extrasJson = const Value.absent(),
    Value<String?> contentEnJson = const Value.absent(),
  }) => ExerciseContent(
    exerciseId: exerciseId ?? this.exerciseId,
    descriptionEs: descriptionEs ?? this.descriptionEs,
    descriptionEn: descriptionEn.present
        ? descriptionEn.value
        : this.descriptionEn,
    purposeEs: purposeEs ?? this.purposeEs,
    purposeEn: purposeEn.present ? purposeEn.value : this.purposeEn,
    stepsJson: stepsJson ?? this.stepsJson,
    benefitsJson: benefitsJson ?? this.benefitsJson,
    mistakesJson: mistakesJson ?? this.mistakesJson,
    demoFramesJson: demoFramesJson ?? this.demoFramesJson,
    breathingEs: breathingEs.present ? breathingEs.value : this.breathingEs,
    videoUrl: videoUrl.present ? videoUrl.value : this.videoUrl,
    extrasJson: extrasJson.present ? extrasJson.value : this.extrasJson,
    contentEnJson: contentEnJson.present
        ? contentEnJson.value
        : this.contentEnJson,
  );
  ExerciseContent copyWithCompanion(ExerciseContentsCompanion data) {
    return ExerciseContent(
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      descriptionEs: data.descriptionEs.present
          ? data.descriptionEs.value
          : this.descriptionEs,
      descriptionEn: data.descriptionEn.present
          ? data.descriptionEn.value
          : this.descriptionEn,
      purposeEs: data.purposeEs.present ? data.purposeEs.value : this.purposeEs,
      purposeEn: data.purposeEn.present ? data.purposeEn.value : this.purposeEn,
      stepsJson: data.stepsJson.present ? data.stepsJson.value : this.stepsJson,
      benefitsJson: data.benefitsJson.present
          ? data.benefitsJson.value
          : this.benefitsJson,
      mistakesJson: data.mistakesJson.present
          ? data.mistakesJson.value
          : this.mistakesJson,
      demoFramesJson: data.demoFramesJson.present
          ? data.demoFramesJson.value
          : this.demoFramesJson,
      breathingEs: data.breathingEs.present
          ? data.breathingEs.value
          : this.breathingEs,
      videoUrl: data.videoUrl.present ? data.videoUrl.value : this.videoUrl,
      extrasJson: data.extrasJson.present
          ? data.extrasJson.value
          : this.extrasJson,
      contentEnJson: data.contentEnJson.present
          ? data.contentEnJson.value
          : this.contentEnJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseContent(')
          ..write('exerciseId: $exerciseId, ')
          ..write('descriptionEs: $descriptionEs, ')
          ..write('descriptionEn: $descriptionEn, ')
          ..write('purposeEs: $purposeEs, ')
          ..write('purposeEn: $purposeEn, ')
          ..write('stepsJson: $stepsJson, ')
          ..write('benefitsJson: $benefitsJson, ')
          ..write('mistakesJson: $mistakesJson, ')
          ..write('demoFramesJson: $demoFramesJson, ')
          ..write('breathingEs: $breathingEs, ')
          ..write('videoUrl: $videoUrl, ')
          ..write('extrasJson: $extrasJson, ')
          ..write('contentEnJson: $contentEnJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    exerciseId,
    descriptionEs,
    descriptionEn,
    purposeEs,
    purposeEn,
    stepsJson,
    benefitsJson,
    mistakesJson,
    demoFramesJson,
    breathingEs,
    videoUrl,
    extrasJson,
    contentEnJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExerciseContent &&
          other.exerciseId == this.exerciseId &&
          other.descriptionEs == this.descriptionEs &&
          other.descriptionEn == this.descriptionEn &&
          other.purposeEs == this.purposeEs &&
          other.purposeEn == this.purposeEn &&
          other.stepsJson == this.stepsJson &&
          other.benefitsJson == this.benefitsJson &&
          other.mistakesJson == this.mistakesJson &&
          other.demoFramesJson == this.demoFramesJson &&
          other.breathingEs == this.breathingEs &&
          other.videoUrl == this.videoUrl &&
          other.extrasJson == this.extrasJson &&
          other.contentEnJson == this.contentEnJson);
}

class ExerciseContentsCompanion extends UpdateCompanion<ExerciseContent> {
  final Value<String> exerciseId;
  final Value<String> descriptionEs;
  final Value<String?> descriptionEn;
  final Value<String> purposeEs;
  final Value<String?> purposeEn;
  final Value<List<String>> stepsJson;
  final Value<List<String>> benefitsJson;
  final Value<String> mistakesJson;
  final Value<String> demoFramesJson;
  final Value<String?> breathingEs;
  final Value<String?> videoUrl;
  final Value<String?> extrasJson;
  final Value<String?> contentEnJson;
  final Value<int> rowid;
  const ExerciseContentsCompanion({
    this.exerciseId = const Value.absent(),
    this.descriptionEs = const Value.absent(),
    this.descriptionEn = const Value.absent(),
    this.purposeEs = const Value.absent(),
    this.purposeEn = const Value.absent(),
    this.stepsJson = const Value.absent(),
    this.benefitsJson = const Value.absent(),
    this.mistakesJson = const Value.absent(),
    this.demoFramesJson = const Value.absent(),
    this.breathingEs = const Value.absent(),
    this.videoUrl = const Value.absent(),
    this.extrasJson = const Value.absent(),
    this.contentEnJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExerciseContentsCompanion.insert({
    required String exerciseId,
    required String descriptionEs,
    this.descriptionEn = const Value.absent(),
    required String purposeEs,
    this.purposeEn = const Value.absent(),
    required List<String> stepsJson,
    required List<String> benefitsJson,
    required String mistakesJson,
    this.demoFramesJson = const Value.absent(),
    this.breathingEs = const Value.absent(),
    this.videoUrl = const Value.absent(),
    this.extrasJson = const Value.absent(),
    this.contentEnJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : exerciseId = Value(exerciseId),
       descriptionEs = Value(descriptionEs),
       purposeEs = Value(purposeEs),
       stepsJson = Value(stepsJson),
       benefitsJson = Value(benefitsJson),
       mistakesJson = Value(mistakesJson);
  static Insertable<ExerciseContent> custom({
    Expression<String>? exerciseId,
    Expression<String>? descriptionEs,
    Expression<String>? descriptionEn,
    Expression<String>? purposeEs,
    Expression<String>? purposeEn,
    Expression<String>? stepsJson,
    Expression<String>? benefitsJson,
    Expression<String>? mistakesJson,
    Expression<String>? demoFramesJson,
    Expression<String>? breathingEs,
    Expression<String>? videoUrl,
    Expression<String>? extrasJson,
    Expression<String>? contentEnJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (descriptionEs != null) 'description_es': descriptionEs,
      if (descriptionEn != null) 'description_en': descriptionEn,
      if (purposeEs != null) 'purpose_es': purposeEs,
      if (purposeEn != null) 'purpose_en': purposeEn,
      if (stepsJson != null) 'steps_json': stepsJson,
      if (benefitsJson != null) 'benefits_json': benefitsJson,
      if (mistakesJson != null) 'mistakes_json': mistakesJson,
      if (demoFramesJson != null) 'demo_frames_json': demoFramesJson,
      if (breathingEs != null) 'breathing_es': breathingEs,
      if (videoUrl != null) 'video_url': videoUrl,
      if (extrasJson != null) 'extras_json': extrasJson,
      if (contentEnJson != null) 'content_en_json': contentEnJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExerciseContentsCompanion copyWith({
    Value<String>? exerciseId,
    Value<String>? descriptionEs,
    Value<String?>? descriptionEn,
    Value<String>? purposeEs,
    Value<String?>? purposeEn,
    Value<List<String>>? stepsJson,
    Value<List<String>>? benefitsJson,
    Value<String>? mistakesJson,
    Value<String>? demoFramesJson,
    Value<String?>? breathingEs,
    Value<String?>? videoUrl,
    Value<String?>? extrasJson,
    Value<String?>? contentEnJson,
    Value<int>? rowid,
  }) {
    return ExerciseContentsCompanion(
      exerciseId: exerciseId ?? this.exerciseId,
      descriptionEs: descriptionEs ?? this.descriptionEs,
      descriptionEn: descriptionEn ?? this.descriptionEn,
      purposeEs: purposeEs ?? this.purposeEs,
      purposeEn: purposeEn ?? this.purposeEn,
      stepsJson: stepsJson ?? this.stepsJson,
      benefitsJson: benefitsJson ?? this.benefitsJson,
      mistakesJson: mistakesJson ?? this.mistakesJson,
      demoFramesJson: demoFramesJson ?? this.demoFramesJson,
      breathingEs: breathingEs ?? this.breathingEs,
      videoUrl: videoUrl ?? this.videoUrl,
      extrasJson: extrasJson ?? this.extrasJson,
      contentEnJson: contentEnJson ?? this.contentEnJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (descriptionEs.present) {
      map['description_es'] = Variable<String>(descriptionEs.value);
    }
    if (descriptionEn.present) {
      map['description_en'] = Variable<String>(descriptionEn.value);
    }
    if (purposeEs.present) {
      map['purpose_es'] = Variable<String>(purposeEs.value);
    }
    if (purposeEn.present) {
      map['purpose_en'] = Variable<String>(purposeEn.value);
    }
    if (stepsJson.present) {
      map['steps_json'] = Variable<String>(
        $ExerciseContentsTable.$converterstepsJson.toSql(stepsJson.value),
      );
    }
    if (benefitsJson.present) {
      map['benefits_json'] = Variable<String>(
        $ExerciseContentsTable.$converterbenefitsJson.toSql(benefitsJson.value),
      );
    }
    if (mistakesJson.present) {
      map['mistakes_json'] = Variable<String>(mistakesJson.value);
    }
    if (demoFramesJson.present) {
      map['demo_frames_json'] = Variable<String>(demoFramesJson.value);
    }
    if (breathingEs.present) {
      map['breathing_es'] = Variable<String>(breathingEs.value);
    }
    if (videoUrl.present) {
      map['video_url'] = Variable<String>(videoUrl.value);
    }
    if (extrasJson.present) {
      map['extras_json'] = Variable<String>(extrasJson.value);
    }
    if (contentEnJson.present) {
      map['content_en_json'] = Variable<String>(contentEnJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseContentsCompanion(')
          ..write('exerciseId: $exerciseId, ')
          ..write('descriptionEs: $descriptionEs, ')
          ..write('descriptionEn: $descriptionEn, ')
          ..write('purposeEs: $purposeEs, ')
          ..write('purposeEn: $purposeEn, ')
          ..write('stepsJson: $stepsJson, ')
          ..write('benefitsJson: $benefitsJson, ')
          ..write('mistakesJson: $mistakesJson, ')
          ..write('demoFramesJson: $demoFramesJson, ')
          ..write('breathingEs: $breathingEs, ')
          ..write('videoUrl: $videoUrl, ')
          ..write('extrasJson: $extrasJson, ')
          ..write('contentEnJson: $contentEnJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExerciseMusclesTable extends ExerciseMuscles
    with TableInfo<$ExerciseMusclesTable, ExerciseMuscle> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExerciseMusclesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  @override
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
    'exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES exercises (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _muscleMeta = const VerificationMeta('muscle');
  @override
  late final GeneratedColumn<String> muscle = GeneratedColumn<String>(
    'muscle',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pctMeta = const VerificationMeta('pct');
  @override
  late final GeneratedColumn<int> pct = GeneratedColumn<int>(
    'pct',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [exerciseId, muscle, role, pct];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exercise_muscles';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExerciseMuscle> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('muscle')) {
      context.handle(
        _muscleMeta,
        muscle.isAcceptableOrUnknown(data['muscle']!, _muscleMeta),
      );
    } else if (isInserting) {
      context.missing(_muscleMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('pct')) {
      context.handle(
        _pctMeta,
        pct.isAcceptableOrUnknown(data['pct']!, _pctMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {exerciseId, muscle};
  @override
  ExerciseMuscle map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExerciseMuscle(
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_id'],
      )!,
      muscle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}muscle'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      pct: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pct'],
      )!,
    );
  }

  @override
  $ExerciseMusclesTable createAlias(String alias) {
    return $ExerciseMusclesTable(attachedDatabase, alias);
  }
}

class ExerciseMuscle extends DataClass implements Insertable<ExerciseMuscle> {
  final String exerciseId;

  /// pecho · hombros · biceps · triceps · abdomen · dorsales · trapecio · lumbar ·
  /// gluteos · cuadriceps · isquios · aductores · pantorrillas
  final String muscle;

  /// primary · secondary
  final String role;
  final int pct;
  const ExerciseMuscle({
    required this.exerciseId,
    required this.muscle,
    required this.role,
    required this.pct,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['exercise_id'] = Variable<String>(exerciseId);
    map['muscle'] = Variable<String>(muscle);
    map['role'] = Variable<String>(role);
    map['pct'] = Variable<int>(pct);
    return map;
  }

  ExerciseMusclesCompanion toCompanion(bool nullToAbsent) {
    return ExerciseMusclesCompanion(
      exerciseId: Value(exerciseId),
      muscle: Value(muscle),
      role: Value(role),
      pct: Value(pct),
    );
  }

  factory ExerciseMuscle.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExerciseMuscle(
      exerciseId: serializer.fromJson<String>(json['exerciseId']),
      muscle: serializer.fromJson<String>(json['muscle']),
      role: serializer.fromJson<String>(json['role']),
      pct: serializer.fromJson<int>(json['pct']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'exerciseId': serializer.toJson<String>(exerciseId),
      'muscle': serializer.toJson<String>(muscle),
      'role': serializer.toJson<String>(role),
      'pct': serializer.toJson<int>(pct),
    };
  }

  ExerciseMuscle copyWith({
    String? exerciseId,
    String? muscle,
    String? role,
    int? pct,
  }) => ExerciseMuscle(
    exerciseId: exerciseId ?? this.exerciseId,
    muscle: muscle ?? this.muscle,
    role: role ?? this.role,
    pct: pct ?? this.pct,
  );
  ExerciseMuscle copyWithCompanion(ExerciseMusclesCompanion data) {
    return ExerciseMuscle(
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      muscle: data.muscle.present ? data.muscle.value : this.muscle,
      role: data.role.present ? data.role.value : this.role,
      pct: data.pct.present ? data.pct.value : this.pct,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseMuscle(')
          ..write('exerciseId: $exerciseId, ')
          ..write('muscle: $muscle, ')
          ..write('role: $role, ')
          ..write('pct: $pct')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(exerciseId, muscle, role, pct);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExerciseMuscle &&
          other.exerciseId == this.exerciseId &&
          other.muscle == this.muscle &&
          other.role == this.role &&
          other.pct == this.pct);
}

class ExerciseMusclesCompanion extends UpdateCompanion<ExerciseMuscle> {
  final Value<String> exerciseId;
  final Value<String> muscle;
  final Value<String> role;
  final Value<int> pct;
  final Value<int> rowid;
  const ExerciseMusclesCompanion({
    this.exerciseId = const Value.absent(),
    this.muscle = const Value.absent(),
    this.role = const Value.absent(),
    this.pct = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExerciseMusclesCompanion.insert({
    required String exerciseId,
    required String muscle,
    required String role,
    this.pct = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : exerciseId = Value(exerciseId),
       muscle = Value(muscle),
       role = Value(role);
  static Insertable<ExerciseMuscle> custom({
    Expression<String>? exerciseId,
    Expression<String>? muscle,
    Expression<String>? role,
    Expression<int>? pct,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (muscle != null) 'muscle': muscle,
      if (role != null) 'role': role,
      if (pct != null) 'pct': pct,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExerciseMusclesCompanion copyWith({
    Value<String>? exerciseId,
    Value<String>? muscle,
    Value<String>? role,
    Value<int>? pct,
    Value<int>? rowid,
  }) {
    return ExerciseMusclesCompanion(
      exerciseId: exerciseId ?? this.exerciseId,
      muscle: muscle ?? this.muscle,
      role: role ?? this.role,
      pct: pct ?? this.pct,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (muscle.present) {
      map['muscle'] = Variable<String>(muscle.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (pct.present) {
      map['pct'] = Variable<int>(pct.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseMusclesCompanion(')
          ..write('exerciseId: $exerciseId, ')
          ..write('muscle: $muscle, ')
          ..write('role: $role, ')
          ..write('pct: $pct, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RoutinesTable extends Routines with TableInfo<$RoutinesTable, Routine> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoutinesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceTemplateIdMeta = const VerificationMeta(
    'sourceTemplateId',
  );
  @override
  late final GeneratedColumn<String> sourceTemplateId = GeneratedColumn<String>(
    'source_template_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    color,
    notes,
    sourceTemplateId,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'routines';
  @override
  VerificationContext validateIntegrity(
    Insertable<Routine> instance, {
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
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('source_template_id')) {
      context.handle(
        _sourceTemplateIdMeta,
        sourceTemplateId.isAcceptableOrUnknown(
          data['source_template_id']!,
          _sourceTemplateIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Routine map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Routine(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      sourceTemplateId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_template_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $RoutinesTable createAlias(String alias) {
    return $RoutinesTable(attachedDatabase, alias);
  }
}

class Routine extends DataClass implements Insertable<Routine> {
  final String id;
  final String name;
  final String? color;
  final String? notes;
  final String? sourceTemplateId;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Borrado suave: permite DESHACER (tarea 1.13).
  final DateTime? deletedAt;
  const Routine({
    required this.id,
    required this.name,
    this.color,
    this.notes,
    this.sourceTemplateId,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<String>(color);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || sourceTemplateId != null) {
      map['source_template_id'] = Variable<String>(sourceTemplateId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  RoutinesCompanion toCompanion(bool nullToAbsent) {
    return RoutinesCompanion(
      id: Value(id),
      name: Value(name),
      color: color == null && nullToAbsent
          ? const Value.absent()
          : Value(color),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      sourceTemplateId: sourceTemplateId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceTemplateId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory Routine.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Routine(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      color: serializer.fromJson<String?>(json['color']),
      notes: serializer.fromJson<String?>(json['notes']),
      sourceTemplateId: serializer.fromJson<String?>(json['sourceTemplateId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'color': serializer.toJson<String?>(color),
      'notes': serializer.toJson<String?>(notes),
      'sourceTemplateId': serializer.toJson<String?>(sourceTemplateId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  Routine copyWith({
    String? id,
    String? name,
    Value<String?> color = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<String?> sourceTemplateId = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => Routine(
    id: id ?? this.id,
    name: name ?? this.name,
    color: color.present ? color.value : this.color,
    notes: notes.present ? notes.value : this.notes,
    sourceTemplateId: sourceTemplateId.present
        ? sourceTemplateId.value
        : this.sourceTemplateId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  Routine copyWithCompanion(RoutinesCompanion data) {
    return Routine(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      color: data.color.present ? data.color.value : this.color,
      notes: data.notes.present ? data.notes.value : this.notes,
      sourceTemplateId: data.sourceTemplateId.present
          ? data.sourceTemplateId.value
          : this.sourceTemplateId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Routine(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('notes: $notes, ')
          ..write('sourceTemplateId: $sourceTemplateId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    color,
    notes,
    sourceTemplateId,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Routine &&
          other.id == this.id &&
          other.name == this.name &&
          other.color == this.color &&
          other.notes == this.notes &&
          other.sourceTemplateId == this.sourceTemplateId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class RoutinesCompanion extends UpdateCompanion<Routine> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> color;
  final Value<String?> notes;
  final Value<String?> sourceTemplateId;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const RoutinesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.color = const Value.absent(),
    this.notes = const Value.absent(),
    this.sourceTemplateId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RoutinesCompanion.insert({
    required String id,
    required String name,
    this.color = const Value.absent(),
    this.notes = const Value.absent(),
    this.sourceTemplateId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name);
  static Insertable<Routine> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? color,
    Expression<String>? notes,
    Expression<String>? sourceTemplateId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (color != null) 'color': color,
      if (notes != null) 'notes': notes,
      if (sourceTemplateId != null) 'source_template_id': sourceTemplateId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RoutinesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? color,
    Value<String?>? notes,
    Value<String?>? sourceTemplateId,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return RoutinesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      color: color ?? this.color,
      notes: notes ?? this.notes,
      sourceTemplateId: sourceTemplateId ?? this.sourceTemplateId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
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
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (sourceTemplateId.present) {
      map['source_template_id'] = Variable<String>(sourceTemplateId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoutinesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('notes: $notes, ')
          ..write('sourceTemplateId: $sourceTemplateId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RoutineExercisesTable extends RoutineExercises
    with TableInfo<$RoutineExercisesTable, RoutineExercise> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoutineExercisesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _routineIdMeta = const VerificationMeta(
    'routineId',
  );
  @override
  late final GeneratedColumn<String> routineId = GeneratedColumn<String>(
    'routine_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES routines (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  @override
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
    'exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES exercises (id)',
    ),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _setsMeta = const VerificationMeta('sets');
  @override
  late final GeneratedColumn<int> sets = GeneratedColumn<int>(
    'sets',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _repsMeta = const VerificationMeta('reps');
  @override
  late final GeneratedColumn<int> reps = GeneratedColumn<int>(
    'reps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(10),
  );
  static const VerificationMeta _repMinMeta = const VerificationMeta('repMin');
  @override
  late final GeneratedColumn<int> repMin = GeneratedColumn<int>(
    'rep_min',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _repMaxMeta = const VerificationMeta('repMax');
  @override
  late final GeneratedColumn<int> repMax = GeneratedColumn<int>(
    'rep_max',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weightKgMeta = const VerificationMeta(
    'weightKg',
  );
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
    'weight_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _restSecMeta = const VerificationMeta(
    'restSec',
  );
  @override
  late final GeneratedColumn<int> restSec = GeneratedColumn<int>(
    'rest_sec',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(90),
  );
  static const VerificationMeta _supersetGroupMeta = const VerificationMeta(
    'supersetGroup',
  );
  @override
  late final GeneratedColumn<int> supersetGroup = GeneratedColumn<int>(
    'superset_group',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _autoProgressMeta = const VerificationMeta(
    'autoProgress',
  );
  @override
  late final GeneratedColumn<bool> autoProgress = GeneratedColumn<bool>(
    'auto_progress',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("auto_progress" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    routineId,
    exerciseId,
    position,
    sets,
    reps,
    repMin,
    repMax,
    weightKg,
    restSec,
    supersetGroup,
    notes,
    autoProgress,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'routine_exercises';
  @override
  VerificationContext validateIntegrity(
    Insertable<RoutineExercise> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('routine_id')) {
      context.handle(
        _routineIdMeta,
        routineId.isAcceptableOrUnknown(data['routine_id']!, _routineIdMeta),
      );
    } else if (isInserting) {
      context.missing(_routineIdMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('sets')) {
      context.handle(
        _setsMeta,
        sets.isAcceptableOrUnknown(data['sets']!, _setsMeta),
      );
    }
    if (data.containsKey('reps')) {
      context.handle(
        _repsMeta,
        reps.isAcceptableOrUnknown(data['reps']!, _repsMeta),
      );
    }
    if (data.containsKey('rep_min')) {
      context.handle(
        _repMinMeta,
        repMin.isAcceptableOrUnknown(data['rep_min']!, _repMinMeta),
      );
    }
    if (data.containsKey('rep_max')) {
      context.handle(
        _repMaxMeta,
        repMax.isAcceptableOrUnknown(data['rep_max']!, _repMaxMeta),
      );
    }
    if (data.containsKey('weight_kg')) {
      context.handle(
        _weightKgMeta,
        weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta),
      );
    }
    if (data.containsKey('rest_sec')) {
      context.handle(
        _restSecMeta,
        restSec.isAcceptableOrUnknown(data['rest_sec']!, _restSecMeta),
      );
    }
    if (data.containsKey('superset_group')) {
      context.handle(
        _supersetGroupMeta,
        supersetGroup.isAcceptableOrUnknown(
          data['superset_group']!,
          _supersetGroupMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('auto_progress')) {
      context.handle(
        _autoProgressMeta,
        autoProgress.isAcceptableOrUnknown(
          data['auto_progress']!,
          _autoProgressMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RoutineExercise map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoutineExercise(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      routineId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}routine_id'],
      )!,
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      sets: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sets'],
      )!,
      reps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reps'],
      )!,
      repMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rep_min'],
      ),
      repMax: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rep_max'],
      ),
      weightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kg'],
      ),
      restSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rest_sec'],
      )!,
      supersetGroup: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}superset_group'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      autoProgress: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}auto_progress'],
      )!,
    );
  }

  @override
  $RoutineExercisesTable createAlias(String alias) {
    return $RoutineExercisesTable(attachedDatabase, alias);
  }
}

class RoutineExercise extends DataClass implements Insertable<RoutineExercise> {
  final String id;
  final String routineId;
  final String exerciseId;
  final int position;
  final int sets;
  final int reps;
  final int? repMin;
  final int? repMax;

  /// NULL = usar el último peso registrado.
  final double? weightKg;
  final int restSec;
  final int? supersetGroup;
  final String? notes;

  /// v2 (se usa en Fase 3): sugerir progresión automática para este ejercicio.
  final bool autoProgress;
  const RoutineExercise({
    required this.id,
    required this.routineId,
    required this.exerciseId,
    required this.position,
    required this.sets,
    required this.reps,
    this.repMin,
    this.repMax,
    this.weightKg,
    required this.restSec,
    this.supersetGroup,
    this.notes,
    required this.autoProgress,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['routine_id'] = Variable<String>(routineId);
    map['exercise_id'] = Variable<String>(exerciseId);
    map['position'] = Variable<int>(position);
    map['sets'] = Variable<int>(sets);
    map['reps'] = Variable<int>(reps);
    if (!nullToAbsent || repMin != null) {
      map['rep_min'] = Variable<int>(repMin);
    }
    if (!nullToAbsent || repMax != null) {
      map['rep_max'] = Variable<int>(repMax);
    }
    if (!nullToAbsent || weightKg != null) {
      map['weight_kg'] = Variable<double>(weightKg);
    }
    map['rest_sec'] = Variable<int>(restSec);
    if (!nullToAbsent || supersetGroup != null) {
      map['superset_group'] = Variable<int>(supersetGroup);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['auto_progress'] = Variable<bool>(autoProgress);
    return map;
  }

  RoutineExercisesCompanion toCompanion(bool nullToAbsent) {
    return RoutineExercisesCompanion(
      id: Value(id),
      routineId: Value(routineId),
      exerciseId: Value(exerciseId),
      position: Value(position),
      sets: Value(sets),
      reps: Value(reps),
      repMin: repMin == null && nullToAbsent
          ? const Value.absent()
          : Value(repMin),
      repMax: repMax == null && nullToAbsent
          ? const Value.absent()
          : Value(repMax),
      weightKg: weightKg == null && nullToAbsent
          ? const Value.absent()
          : Value(weightKg),
      restSec: Value(restSec),
      supersetGroup: supersetGroup == null && nullToAbsent
          ? const Value.absent()
          : Value(supersetGroup),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      autoProgress: Value(autoProgress),
    );
  }

  factory RoutineExercise.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoutineExercise(
      id: serializer.fromJson<String>(json['id']),
      routineId: serializer.fromJson<String>(json['routineId']),
      exerciseId: serializer.fromJson<String>(json['exerciseId']),
      position: serializer.fromJson<int>(json['position']),
      sets: serializer.fromJson<int>(json['sets']),
      reps: serializer.fromJson<int>(json['reps']),
      repMin: serializer.fromJson<int?>(json['repMin']),
      repMax: serializer.fromJson<int?>(json['repMax']),
      weightKg: serializer.fromJson<double?>(json['weightKg']),
      restSec: serializer.fromJson<int>(json['restSec']),
      supersetGroup: serializer.fromJson<int?>(json['supersetGroup']),
      notes: serializer.fromJson<String?>(json['notes']),
      autoProgress: serializer.fromJson<bool>(json['autoProgress']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'routineId': serializer.toJson<String>(routineId),
      'exerciseId': serializer.toJson<String>(exerciseId),
      'position': serializer.toJson<int>(position),
      'sets': serializer.toJson<int>(sets),
      'reps': serializer.toJson<int>(reps),
      'repMin': serializer.toJson<int?>(repMin),
      'repMax': serializer.toJson<int?>(repMax),
      'weightKg': serializer.toJson<double?>(weightKg),
      'restSec': serializer.toJson<int>(restSec),
      'supersetGroup': serializer.toJson<int?>(supersetGroup),
      'notes': serializer.toJson<String?>(notes),
      'autoProgress': serializer.toJson<bool>(autoProgress),
    };
  }

  RoutineExercise copyWith({
    String? id,
    String? routineId,
    String? exerciseId,
    int? position,
    int? sets,
    int? reps,
    Value<int?> repMin = const Value.absent(),
    Value<int?> repMax = const Value.absent(),
    Value<double?> weightKg = const Value.absent(),
    int? restSec,
    Value<int?> supersetGroup = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    bool? autoProgress,
  }) => RoutineExercise(
    id: id ?? this.id,
    routineId: routineId ?? this.routineId,
    exerciseId: exerciseId ?? this.exerciseId,
    position: position ?? this.position,
    sets: sets ?? this.sets,
    reps: reps ?? this.reps,
    repMin: repMin.present ? repMin.value : this.repMin,
    repMax: repMax.present ? repMax.value : this.repMax,
    weightKg: weightKg.present ? weightKg.value : this.weightKg,
    restSec: restSec ?? this.restSec,
    supersetGroup: supersetGroup.present
        ? supersetGroup.value
        : this.supersetGroup,
    notes: notes.present ? notes.value : this.notes,
    autoProgress: autoProgress ?? this.autoProgress,
  );
  RoutineExercise copyWithCompanion(RoutineExercisesCompanion data) {
    return RoutineExercise(
      id: data.id.present ? data.id.value : this.id,
      routineId: data.routineId.present ? data.routineId.value : this.routineId,
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      position: data.position.present ? data.position.value : this.position,
      sets: data.sets.present ? data.sets.value : this.sets,
      reps: data.reps.present ? data.reps.value : this.reps,
      repMin: data.repMin.present ? data.repMin.value : this.repMin,
      repMax: data.repMax.present ? data.repMax.value : this.repMax,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      restSec: data.restSec.present ? data.restSec.value : this.restSec,
      supersetGroup: data.supersetGroup.present
          ? data.supersetGroup.value
          : this.supersetGroup,
      notes: data.notes.present ? data.notes.value : this.notes,
      autoProgress: data.autoProgress.present
          ? data.autoProgress.value
          : this.autoProgress,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoutineExercise(')
          ..write('id: $id, ')
          ..write('routineId: $routineId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('position: $position, ')
          ..write('sets: $sets, ')
          ..write('reps: $reps, ')
          ..write('repMin: $repMin, ')
          ..write('repMax: $repMax, ')
          ..write('weightKg: $weightKg, ')
          ..write('restSec: $restSec, ')
          ..write('supersetGroup: $supersetGroup, ')
          ..write('notes: $notes, ')
          ..write('autoProgress: $autoProgress')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    routineId,
    exerciseId,
    position,
    sets,
    reps,
    repMin,
    repMax,
    weightKg,
    restSec,
    supersetGroup,
    notes,
    autoProgress,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoutineExercise &&
          other.id == this.id &&
          other.routineId == this.routineId &&
          other.exerciseId == this.exerciseId &&
          other.position == this.position &&
          other.sets == this.sets &&
          other.reps == this.reps &&
          other.repMin == this.repMin &&
          other.repMax == this.repMax &&
          other.weightKg == this.weightKg &&
          other.restSec == this.restSec &&
          other.supersetGroup == this.supersetGroup &&
          other.notes == this.notes &&
          other.autoProgress == this.autoProgress);
}

class RoutineExercisesCompanion extends UpdateCompanion<RoutineExercise> {
  final Value<String> id;
  final Value<String> routineId;
  final Value<String> exerciseId;
  final Value<int> position;
  final Value<int> sets;
  final Value<int> reps;
  final Value<int?> repMin;
  final Value<int?> repMax;
  final Value<double?> weightKg;
  final Value<int> restSec;
  final Value<int?> supersetGroup;
  final Value<String?> notes;
  final Value<bool> autoProgress;
  final Value<int> rowid;
  const RoutineExercisesCompanion({
    this.id = const Value.absent(),
    this.routineId = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.position = const Value.absent(),
    this.sets = const Value.absent(),
    this.reps = const Value.absent(),
    this.repMin = const Value.absent(),
    this.repMax = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.restSec = const Value.absent(),
    this.supersetGroup = const Value.absent(),
    this.notes = const Value.absent(),
    this.autoProgress = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RoutineExercisesCompanion.insert({
    required String id,
    required String routineId,
    required String exerciseId,
    required int position,
    this.sets = const Value.absent(),
    this.reps = const Value.absent(),
    this.repMin = const Value.absent(),
    this.repMax = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.restSec = const Value.absent(),
    this.supersetGroup = const Value.absent(),
    this.notes = const Value.absent(),
    this.autoProgress = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       routineId = Value(routineId),
       exerciseId = Value(exerciseId),
       position = Value(position);
  static Insertable<RoutineExercise> custom({
    Expression<String>? id,
    Expression<String>? routineId,
    Expression<String>? exerciseId,
    Expression<int>? position,
    Expression<int>? sets,
    Expression<int>? reps,
    Expression<int>? repMin,
    Expression<int>? repMax,
    Expression<double>? weightKg,
    Expression<int>? restSec,
    Expression<int>? supersetGroup,
    Expression<String>? notes,
    Expression<bool>? autoProgress,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (routineId != null) 'routine_id': routineId,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (position != null) 'position': position,
      if (sets != null) 'sets': sets,
      if (reps != null) 'reps': reps,
      if (repMin != null) 'rep_min': repMin,
      if (repMax != null) 'rep_max': repMax,
      if (weightKg != null) 'weight_kg': weightKg,
      if (restSec != null) 'rest_sec': restSec,
      if (supersetGroup != null) 'superset_group': supersetGroup,
      if (notes != null) 'notes': notes,
      if (autoProgress != null) 'auto_progress': autoProgress,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RoutineExercisesCompanion copyWith({
    Value<String>? id,
    Value<String>? routineId,
    Value<String>? exerciseId,
    Value<int>? position,
    Value<int>? sets,
    Value<int>? reps,
    Value<int?>? repMin,
    Value<int?>? repMax,
    Value<double?>? weightKg,
    Value<int>? restSec,
    Value<int?>? supersetGroup,
    Value<String?>? notes,
    Value<bool>? autoProgress,
    Value<int>? rowid,
  }) {
    return RoutineExercisesCompanion(
      id: id ?? this.id,
      routineId: routineId ?? this.routineId,
      exerciseId: exerciseId ?? this.exerciseId,
      position: position ?? this.position,
      sets: sets ?? this.sets,
      reps: reps ?? this.reps,
      repMin: repMin ?? this.repMin,
      repMax: repMax ?? this.repMax,
      weightKg: weightKg ?? this.weightKg,
      restSec: restSec ?? this.restSec,
      supersetGroup: supersetGroup ?? this.supersetGroup,
      notes: notes ?? this.notes,
      autoProgress: autoProgress ?? this.autoProgress,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (routineId.present) {
      map['routine_id'] = Variable<String>(routineId.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (sets.present) {
      map['sets'] = Variable<int>(sets.value);
    }
    if (reps.present) {
      map['reps'] = Variable<int>(reps.value);
    }
    if (repMin.present) {
      map['rep_min'] = Variable<int>(repMin.value);
    }
    if (repMax.present) {
      map['rep_max'] = Variable<int>(repMax.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (restSec.present) {
      map['rest_sec'] = Variable<int>(restSec.value);
    }
    if (supersetGroup.present) {
      map['superset_group'] = Variable<int>(supersetGroup.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (autoProgress.present) {
      map['auto_progress'] = Variable<bool>(autoProgress.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoutineExercisesCompanion(')
          ..write('id: $id, ')
          ..write('routineId: $routineId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('position: $position, ')
          ..write('sets: $sets, ')
          ..write('reps: $reps, ')
          ..write('repMin: $repMin, ')
          ..write('repMax: $repMax, ')
          ..write('weightKg: $weightKg, ')
          ..write('restSec: $restSec, ')
          ..write('supersetGroup: $supersetGroup, ')
          ..write('notes: $notes, ')
          ..write('autoProgress: $autoProgress, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WeekPlanDaysTable extends WeekPlanDays
    with TableInfo<$WeekPlanDaysTable, WeekPlanDay> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WeekPlanDaysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _weekdayMeta = const VerificationMeta(
    'weekday',
  );
  @override
  late final GeneratedColumn<int> weekday = GeneratedColumn<int>(
    'weekday',
    aliasedName,
    false,
    check: () => const CustomExpression<bool>('weekday BETWEEN 1 AND 7'),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _routineIdMeta = const VerificationMeta(
    'routineId',
  );
  @override
  late final GeneratedColumn<String> routineId = GeneratedColumn<String>(
    'routine_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES routines (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _isRestMeta = const VerificationMeta('isRest');
  @override
  late final GeneratedColumn<bool> isRest = GeneratedColumn<bool>(
    'is_rest',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_rest" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [weekday, routineId, isRest];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'week_plan_days';
  @override
  VerificationContext validateIntegrity(
    Insertable<WeekPlanDay> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('weekday')) {
      context.handle(
        _weekdayMeta,
        weekday.isAcceptableOrUnknown(data['weekday']!, _weekdayMeta),
      );
    }
    if (data.containsKey('routine_id')) {
      context.handle(
        _routineIdMeta,
        routineId.isAcceptableOrUnknown(data['routine_id']!, _routineIdMeta),
      );
    }
    if (data.containsKey('is_rest')) {
      context.handle(
        _isRestMeta,
        isRest.isAcceptableOrUnknown(data['is_rest']!, _isRestMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {weekday};
  @override
  WeekPlanDay map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WeekPlanDay(
      weekday: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekday'],
      )!,
      routineId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}routine_id'],
      ),
      isRest: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_rest'],
      )!,
    );
  }

  @override
  $WeekPlanDaysTable createAlias(String alias) {
    return $WeekPlanDaysTable(attachedDatabase, alias);
  }
}

class WeekPlanDay extends DataClass implements Insertable<WeekPlanDay> {
  final int weekday;
  final String? routineId;
  final bool isRest;
  const WeekPlanDay({
    required this.weekday,
    this.routineId,
    required this.isRest,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['weekday'] = Variable<int>(weekday);
    if (!nullToAbsent || routineId != null) {
      map['routine_id'] = Variable<String>(routineId);
    }
    map['is_rest'] = Variable<bool>(isRest);
    return map;
  }

  WeekPlanDaysCompanion toCompanion(bool nullToAbsent) {
    return WeekPlanDaysCompanion(
      weekday: Value(weekday),
      routineId: routineId == null && nullToAbsent
          ? const Value.absent()
          : Value(routineId),
      isRest: Value(isRest),
    );
  }

  factory WeekPlanDay.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WeekPlanDay(
      weekday: serializer.fromJson<int>(json['weekday']),
      routineId: serializer.fromJson<String?>(json['routineId']),
      isRest: serializer.fromJson<bool>(json['isRest']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'weekday': serializer.toJson<int>(weekday),
      'routineId': serializer.toJson<String?>(routineId),
      'isRest': serializer.toJson<bool>(isRest),
    };
  }

  WeekPlanDay copyWith({
    int? weekday,
    Value<String?> routineId = const Value.absent(),
    bool? isRest,
  }) => WeekPlanDay(
    weekday: weekday ?? this.weekday,
    routineId: routineId.present ? routineId.value : this.routineId,
    isRest: isRest ?? this.isRest,
  );
  WeekPlanDay copyWithCompanion(WeekPlanDaysCompanion data) {
    return WeekPlanDay(
      weekday: data.weekday.present ? data.weekday.value : this.weekday,
      routineId: data.routineId.present ? data.routineId.value : this.routineId,
      isRest: data.isRest.present ? data.isRest.value : this.isRest,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WeekPlanDay(')
          ..write('weekday: $weekday, ')
          ..write('routineId: $routineId, ')
          ..write('isRest: $isRest')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(weekday, routineId, isRest);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WeekPlanDay &&
          other.weekday == this.weekday &&
          other.routineId == this.routineId &&
          other.isRest == this.isRest);
}

class WeekPlanDaysCompanion extends UpdateCompanion<WeekPlanDay> {
  final Value<int> weekday;
  final Value<String?> routineId;
  final Value<bool> isRest;
  const WeekPlanDaysCompanion({
    this.weekday = const Value.absent(),
    this.routineId = const Value.absent(),
    this.isRest = const Value.absent(),
  });
  WeekPlanDaysCompanion.insert({
    this.weekday = const Value.absent(),
    this.routineId = const Value.absent(),
    this.isRest = const Value.absent(),
  });
  static Insertable<WeekPlanDay> custom({
    Expression<int>? weekday,
    Expression<String>? routineId,
    Expression<bool>? isRest,
  }) {
    return RawValuesInsertable({
      if (weekday != null) 'weekday': weekday,
      if (routineId != null) 'routine_id': routineId,
      if (isRest != null) 'is_rest': isRest,
    });
  }

  WeekPlanDaysCompanion copyWith({
    Value<int>? weekday,
    Value<String?>? routineId,
    Value<bool>? isRest,
  }) {
    return WeekPlanDaysCompanion(
      weekday: weekday ?? this.weekday,
      routineId: routineId ?? this.routineId,
      isRest: isRest ?? this.isRest,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (weekday.present) {
      map['weekday'] = Variable<int>(weekday.value);
    }
    if (routineId.present) {
      map['routine_id'] = Variable<String>(routineId.value);
    }
    if (isRest.present) {
      map['is_rest'] = Variable<bool>(isRest.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WeekPlanDaysCompanion(')
          ..write('weekday: $weekday, ')
          ..write('routineId: $routineId, ')
          ..write('isRest: $isRest')
          ..write(')'))
        .toString();
  }
}

class $TemplatesTable extends Templates
    with TableInfo<$TemplatesTable, Template> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TemplatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameEsMeta = const VerificationMeta('nameEs');
  @override
  late final GeneratedColumn<String> nameEs = GeneratedColumn<String>(
    'name_es',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameEnMeta = const VerificationMeta('nameEn');
  @override
  late final GeneratedColumn<String> nameEn = GeneratedColumn<String>(
    'name_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _daysPerWeekMeta = const VerificationMeta(
    'daysPerWeek',
  );
  @override
  late final GeneratedColumn<int> daysPerWeek = GeneratedColumn<int>(
    'days_per_week',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _goalMeta = const VerificationMeta('goal');
  @override
  late final GeneratedColumn<String> goal = GeneratedColumn<String>(
    'goal',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nameEs,
    nameEn,
    daysPerWeek,
    goal,
    payloadJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'templates';
  @override
  VerificationContext validateIntegrity(
    Insertable<Template> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name_es')) {
      context.handle(
        _nameEsMeta,
        nameEs.isAcceptableOrUnknown(data['name_es']!, _nameEsMeta),
      );
    } else if (isInserting) {
      context.missing(_nameEsMeta);
    }
    if (data.containsKey('name_en')) {
      context.handle(
        _nameEnMeta,
        nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta),
      );
    } else if (isInserting) {
      context.missing(_nameEnMeta);
    }
    if (data.containsKey('days_per_week')) {
      context.handle(
        _daysPerWeekMeta,
        daysPerWeek.isAcceptableOrUnknown(
          data['days_per_week']!,
          _daysPerWeekMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_daysPerWeekMeta);
    }
    if (data.containsKey('goal')) {
      context.handle(
        _goalMeta,
        goal.isAcceptableOrUnknown(data['goal']!, _goalMeta),
      );
    } else if (isInserting) {
      context.missing(_goalMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Template map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Template(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      nameEs: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_es'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      )!,
      daysPerWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}days_per_week'],
      )!,
      goal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}goal'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
    );
  }

  @override
  $TemplatesTable createAlias(String alias) {
    return $TemplatesTable(attachedDatabase, alias);
  }
}

class Template extends DataClass implements Insertable<Template> {
  final String id;
  final String nameEs;
  final String nameEn;
  final int daysPerWeek;
  final String goal;

  /// JSON con las rutinas y ejercicios de la plantilla.
  final String payloadJson;
  const Template({
    required this.id,
    required this.nameEs,
    required this.nameEn,
    required this.daysPerWeek,
    required this.goal,
    required this.payloadJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name_es'] = Variable<String>(nameEs);
    map['name_en'] = Variable<String>(nameEn);
    map['days_per_week'] = Variable<int>(daysPerWeek);
    map['goal'] = Variable<String>(goal);
    map['payload_json'] = Variable<String>(payloadJson);
    return map;
  }

  TemplatesCompanion toCompanion(bool nullToAbsent) {
    return TemplatesCompanion(
      id: Value(id),
      nameEs: Value(nameEs),
      nameEn: Value(nameEn),
      daysPerWeek: Value(daysPerWeek),
      goal: Value(goal),
      payloadJson: Value(payloadJson),
    );
  }

  factory Template.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Template(
      id: serializer.fromJson<String>(json['id']),
      nameEs: serializer.fromJson<String>(json['nameEs']),
      nameEn: serializer.fromJson<String>(json['nameEn']),
      daysPerWeek: serializer.fromJson<int>(json['daysPerWeek']),
      goal: serializer.fromJson<String>(json['goal']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nameEs': serializer.toJson<String>(nameEs),
      'nameEn': serializer.toJson<String>(nameEn),
      'daysPerWeek': serializer.toJson<int>(daysPerWeek),
      'goal': serializer.toJson<String>(goal),
      'payloadJson': serializer.toJson<String>(payloadJson),
    };
  }

  Template copyWith({
    String? id,
    String? nameEs,
    String? nameEn,
    int? daysPerWeek,
    String? goal,
    String? payloadJson,
  }) => Template(
    id: id ?? this.id,
    nameEs: nameEs ?? this.nameEs,
    nameEn: nameEn ?? this.nameEn,
    daysPerWeek: daysPerWeek ?? this.daysPerWeek,
    goal: goal ?? this.goal,
    payloadJson: payloadJson ?? this.payloadJson,
  );
  Template copyWithCompanion(TemplatesCompanion data) {
    return Template(
      id: data.id.present ? data.id.value : this.id,
      nameEs: data.nameEs.present ? data.nameEs.value : this.nameEs,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      daysPerWeek: data.daysPerWeek.present
          ? data.daysPerWeek.value
          : this.daysPerWeek,
      goal: data.goal.present ? data.goal.value : this.goal,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Template(')
          ..write('id: $id, ')
          ..write('nameEs: $nameEs, ')
          ..write('nameEn: $nameEn, ')
          ..write('daysPerWeek: $daysPerWeek, ')
          ..write('goal: $goal, ')
          ..write('payloadJson: $payloadJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, nameEs, nameEn, daysPerWeek, goal, payloadJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Template &&
          other.id == this.id &&
          other.nameEs == this.nameEs &&
          other.nameEn == this.nameEn &&
          other.daysPerWeek == this.daysPerWeek &&
          other.goal == this.goal &&
          other.payloadJson == this.payloadJson);
}

class TemplatesCompanion extends UpdateCompanion<Template> {
  final Value<String> id;
  final Value<String> nameEs;
  final Value<String> nameEn;
  final Value<int> daysPerWeek;
  final Value<String> goal;
  final Value<String> payloadJson;
  final Value<int> rowid;
  const TemplatesCompanion({
    this.id = const Value.absent(),
    this.nameEs = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.daysPerWeek = const Value.absent(),
    this.goal = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TemplatesCompanion.insert({
    required String id,
    required String nameEs,
    required String nameEn,
    required int daysPerWeek,
    required String goal,
    required String payloadJson,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nameEs = Value(nameEs),
       nameEn = Value(nameEn),
       daysPerWeek = Value(daysPerWeek),
       goal = Value(goal),
       payloadJson = Value(payloadJson);
  static Insertable<Template> custom({
    Expression<String>? id,
    Expression<String>? nameEs,
    Expression<String>? nameEn,
    Expression<int>? daysPerWeek,
    Expression<String>? goal,
    Expression<String>? payloadJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nameEs != null) 'name_es': nameEs,
      if (nameEn != null) 'name_en': nameEn,
      if (daysPerWeek != null) 'days_per_week': daysPerWeek,
      if (goal != null) 'goal': goal,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TemplatesCompanion copyWith({
    Value<String>? id,
    Value<String>? nameEs,
    Value<String>? nameEn,
    Value<int>? daysPerWeek,
    Value<String>? goal,
    Value<String>? payloadJson,
    Value<int>? rowid,
  }) {
    return TemplatesCompanion(
      id: id ?? this.id,
      nameEs: nameEs ?? this.nameEs,
      nameEn: nameEn ?? this.nameEn,
      daysPerWeek: daysPerWeek ?? this.daysPerWeek,
      goal: goal ?? this.goal,
      payloadJson: payloadJson ?? this.payloadJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nameEs.present) {
      map['name_es'] = Variable<String>(nameEs.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (daysPerWeek.present) {
      map['days_per_week'] = Variable<int>(daysPerWeek.value);
    }
    if (goal.present) {
      map['goal'] = Variable<String>(goal.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TemplatesCompanion(')
          ..write('id: $id, ')
          ..write('nameEs: $nameEs, ')
          ..write('nameEn: $nameEn, ')
          ..write('daysPerWeek: $daysPerWeek, ')
          ..write('goal: $goal, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlansTable extends Plans with TableInfo<$PlansTable, Plan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlansTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _weeksMeta = const VerificationMeta('weeks');
  @override
  late final GeneratedColumn<int> weeks = GeneratedColumn<int>(
    'weeks',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _daysPerWeekMeta = const VerificationMeta(
    'daysPerWeek',
  );
  @override
  late final GeneratedColumn<int> daysPerWeek = GeneratedColumn<int>(
    'days_per_week',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _progressionJsonMeta = const VerificationMeta(
    'progressionJson',
  );
  @override
  late final GeneratedColumn<String> progressionJson = GeneratedColumn<String>(
    'progression_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isSeedMeta = const VerificationMeta('isSeed');
  @override
  late final GeneratedColumn<bool> isSeed = GeneratedColumn<bool>(
    'is_seed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_seed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _tagMeta = const VerificationMeta('tag');
  @override
  late final GeneratedColumn<String> tag = GeneratedColumn<String>(
    'tag',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    weeks,
    daysPerWeek,
    progressionJson,
    isSeed,
    tag,
    position,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'plans';
  @override
  VerificationContext validateIntegrity(
    Insertable<Plan> instance, {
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
    if (data.containsKey('weeks')) {
      context.handle(
        _weeksMeta,
        weeks.isAcceptableOrUnknown(data['weeks']!, _weeksMeta),
      );
    } else if (isInserting) {
      context.missing(_weeksMeta);
    }
    if (data.containsKey('days_per_week')) {
      context.handle(
        _daysPerWeekMeta,
        daysPerWeek.isAcceptableOrUnknown(
          data['days_per_week']!,
          _daysPerWeekMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_daysPerWeekMeta);
    }
    if (data.containsKey('progression_json')) {
      context.handle(
        _progressionJsonMeta,
        progressionJson.isAcceptableOrUnknown(
          data['progression_json']!,
          _progressionJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_progressionJsonMeta);
    }
    if (data.containsKey('is_seed')) {
      context.handle(
        _isSeedMeta,
        isSeed.isAcceptableOrUnknown(data['is_seed']!, _isSeedMeta),
      );
    }
    if (data.containsKey('tag')) {
      context.handle(
        _tagMeta,
        tag.isAcceptableOrUnknown(data['tag']!, _tagMeta),
      );
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Plan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Plan(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      weeks: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weeks'],
      )!,
      daysPerWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}days_per_week'],
      )!,
      progressionJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}progression_json'],
      )!,
      isSeed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_seed'],
      )!,
      tag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tag'],
      ),
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
    );
  }

  @override
  $PlansTable createAlias(String alias) {
    return $PlansTable(attachedDatabase, alias);
  }
}

class Plan extends DataClass implements Insertable<Plan> {
  final String id;
  final String name;
  final int weeks;
  final int daysPerWeek;
  final String progressionJson;
  final bool isSeed;

  /// Etiqueta de la lista F11-01 (p. ej. `popular`). NULL = sin etiqueta.
  final String? tag;
  final int position;
  const Plan({
    required this.id,
    required this.name,
    required this.weeks,
    required this.daysPerWeek,
    required this.progressionJson,
    required this.isSeed,
    this.tag,
    required this.position,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['weeks'] = Variable<int>(weeks);
    map['days_per_week'] = Variable<int>(daysPerWeek);
    map['progression_json'] = Variable<String>(progressionJson);
    map['is_seed'] = Variable<bool>(isSeed);
    if (!nullToAbsent || tag != null) {
      map['tag'] = Variable<String>(tag);
    }
    map['position'] = Variable<int>(position);
    return map;
  }

  PlansCompanion toCompanion(bool nullToAbsent) {
    return PlansCompanion(
      id: Value(id),
      name: Value(name),
      weeks: Value(weeks),
      daysPerWeek: Value(daysPerWeek),
      progressionJson: Value(progressionJson),
      isSeed: Value(isSeed),
      tag: tag == null && nullToAbsent ? const Value.absent() : Value(tag),
      position: Value(position),
    );
  }

  factory Plan.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Plan(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      weeks: serializer.fromJson<int>(json['weeks']),
      daysPerWeek: serializer.fromJson<int>(json['daysPerWeek']),
      progressionJson: serializer.fromJson<String>(json['progressionJson']),
      isSeed: serializer.fromJson<bool>(json['isSeed']),
      tag: serializer.fromJson<String?>(json['tag']),
      position: serializer.fromJson<int>(json['position']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'weeks': serializer.toJson<int>(weeks),
      'daysPerWeek': serializer.toJson<int>(daysPerWeek),
      'progressionJson': serializer.toJson<String>(progressionJson),
      'isSeed': serializer.toJson<bool>(isSeed),
      'tag': serializer.toJson<String?>(tag),
      'position': serializer.toJson<int>(position),
    };
  }

  Plan copyWith({
    String? id,
    String? name,
    int? weeks,
    int? daysPerWeek,
    String? progressionJson,
    bool? isSeed,
    Value<String?> tag = const Value.absent(),
    int? position,
  }) => Plan(
    id: id ?? this.id,
    name: name ?? this.name,
    weeks: weeks ?? this.weeks,
    daysPerWeek: daysPerWeek ?? this.daysPerWeek,
    progressionJson: progressionJson ?? this.progressionJson,
    isSeed: isSeed ?? this.isSeed,
    tag: tag.present ? tag.value : this.tag,
    position: position ?? this.position,
  );
  Plan copyWithCompanion(PlansCompanion data) {
    return Plan(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      weeks: data.weeks.present ? data.weeks.value : this.weeks,
      daysPerWeek: data.daysPerWeek.present
          ? data.daysPerWeek.value
          : this.daysPerWeek,
      progressionJson: data.progressionJson.present
          ? data.progressionJson.value
          : this.progressionJson,
      isSeed: data.isSeed.present ? data.isSeed.value : this.isSeed,
      tag: data.tag.present ? data.tag.value : this.tag,
      position: data.position.present ? data.position.value : this.position,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Plan(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('weeks: $weeks, ')
          ..write('daysPerWeek: $daysPerWeek, ')
          ..write('progressionJson: $progressionJson, ')
          ..write('isSeed: $isSeed, ')
          ..write('tag: $tag, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    weeks,
    daysPerWeek,
    progressionJson,
    isSeed,
    tag,
    position,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Plan &&
          other.id == this.id &&
          other.name == this.name &&
          other.weeks == this.weeks &&
          other.daysPerWeek == this.daysPerWeek &&
          other.progressionJson == this.progressionJson &&
          other.isSeed == this.isSeed &&
          other.tag == this.tag &&
          other.position == this.position);
}

class PlansCompanion extends UpdateCompanion<Plan> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> weeks;
  final Value<int> daysPerWeek;
  final Value<String> progressionJson;
  final Value<bool> isSeed;
  final Value<String?> tag;
  final Value<int> position;
  final Value<int> rowid;
  const PlansCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.weeks = const Value.absent(),
    this.daysPerWeek = const Value.absent(),
    this.progressionJson = const Value.absent(),
    this.isSeed = const Value.absent(),
    this.tag = const Value.absent(),
    this.position = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlansCompanion.insert({
    required String id,
    required String name,
    required int weeks,
    required int daysPerWeek,
    required String progressionJson,
    this.isSeed = const Value.absent(),
    this.tag = const Value.absent(),
    this.position = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       weeks = Value(weeks),
       daysPerWeek = Value(daysPerWeek),
       progressionJson = Value(progressionJson);
  static Insertable<Plan> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? weeks,
    Expression<int>? daysPerWeek,
    Expression<String>? progressionJson,
    Expression<bool>? isSeed,
    Expression<String>? tag,
    Expression<int>? position,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (weeks != null) 'weeks': weeks,
      if (daysPerWeek != null) 'days_per_week': daysPerWeek,
      if (progressionJson != null) 'progression_json': progressionJson,
      if (isSeed != null) 'is_seed': isSeed,
      if (tag != null) 'tag': tag,
      if (position != null) 'position': position,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlansCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int>? weeks,
    Value<int>? daysPerWeek,
    Value<String>? progressionJson,
    Value<bool>? isSeed,
    Value<String?>? tag,
    Value<int>? position,
    Value<int>? rowid,
  }) {
    return PlansCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      weeks: weeks ?? this.weeks,
      daysPerWeek: daysPerWeek ?? this.daysPerWeek,
      progressionJson: progressionJson ?? this.progressionJson,
      isSeed: isSeed ?? this.isSeed,
      tag: tag ?? this.tag,
      position: position ?? this.position,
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
    if (weeks.present) {
      map['weeks'] = Variable<int>(weeks.value);
    }
    if (daysPerWeek.present) {
      map['days_per_week'] = Variable<int>(daysPerWeek.value);
    }
    if (progressionJson.present) {
      map['progression_json'] = Variable<String>(progressionJson.value);
    }
    if (isSeed.present) {
      map['is_seed'] = Variable<bool>(isSeed.value);
    }
    if (tag.present) {
      map['tag'] = Variable<String>(tag.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlansCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('weeks: $weeks, ')
          ..write('daysPerWeek: $daysPerWeek, ')
          ..write('progressionJson: $progressionJson, ')
          ..write('isSeed: $isSeed, ')
          ..write('tag: $tag, ')
          ..write('position: $position, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlanWeeksTable extends PlanWeeks
    with TableInfo<$PlanWeeksTable, PlanWeek> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlanWeeksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _planIdMeta = const VerificationMeta('planId');
  @override
  late final GeneratedColumn<String> planId = GeneratedColumn<String>(
    'plan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES plans (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _idxMeta = const VerificationMeta('idx');
  @override
  late final GeneratedColumn<int> idx = GeneratedColumn<int>(
    'idx',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _loadPctMeta = const VerificationMeta(
    'loadPct',
  );
  @override
  late final GeneratedColumn<double> loadPct = GeneratedColumn<double>(
    'load_pct',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(100),
  );
  static const VerificationMeta _isDeloadMeta = const VerificationMeta(
    'isDeload',
  );
  @override
  late final GeneratedColumn<bool> isDeload = GeneratedColumn<bool>(
    'is_deload',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deload" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [id, planId, idx, loadPct, isDeload];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'plan_weeks';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlanWeek> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('plan_id')) {
      context.handle(
        _planIdMeta,
        planId.isAcceptableOrUnknown(data['plan_id']!, _planIdMeta),
      );
    } else if (isInserting) {
      context.missing(_planIdMeta);
    }
    if (data.containsKey('idx')) {
      context.handle(
        _idxMeta,
        idx.isAcceptableOrUnknown(data['idx']!, _idxMeta),
      );
    } else if (isInserting) {
      context.missing(_idxMeta);
    }
    if (data.containsKey('load_pct')) {
      context.handle(
        _loadPctMeta,
        loadPct.isAcceptableOrUnknown(data['load_pct']!, _loadPctMeta),
      );
    }
    if (data.containsKey('is_deload')) {
      context.handle(
        _isDeloadMeta,
        isDeload.isAcceptableOrUnknown(data['is_deload']!, _isDeloadMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlanWeek map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlanWeek(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      planId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_id'],
      )!,
      idx: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}idx'],
      )!,
      loadPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}load_pct'],
      )!,
      isDeload: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deload'],
      )!,
    );
  }

  @override
  $PlanWeeksTable createAlias(String alias) {
    return $PlanWeeksTable(attachedDatabase, alias);
  }
}

class PlanWeek extends DataClass implements Insertable<PlanWeek> {
  final String id;
  final String planId;
  final int idx;
  final double loadPct;
  final bool isDeload;
  const PlanWeek({
    required this.id,
    required this.planId,
    required this.idx,
    required this.loadPct,
    required this.isDeload,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['plan_id'] = Variable<String>(planId);
    map['idx'] = Variable<int>(idx);
    map['load_pct'] = Variable<double>(loadPct);
    map['is_deload'] = Variable<bool>(isDeload);
    return map;
  }

  PlanWeeksCompanion toCompanion(bool nullToAbsent) {
    return PlanWeeksCompanion(
      id: Value(id),
      planId: Value(planId),
      idx: Value(idx),
      loadPct: Value(loadPct),
      isDeload: Value(isDeload),
    );
  }

  factory PlanWeek.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlanWeek(
      id: serializer.fromJson<String>(json['id']),
      planId: serializer.fromJson<String>(json['planId']),
      idx: serializer.fromJson<int>(json['idx']),
      loadPct: serializer.fromJson<double>(json['loadPct']),
      isDeload: serializer.fromJson<bool>(json['isDeload']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'planId': serializer.toJson<String>(planId),
      'idx': serializer.toJson<int>(idx),
      'loadPct': serializer.toJson<double>(loadPct),
      'isDeload': serializer.toJson<bool>(isDeload),
    };
  }

  PlanWeek copyWith({
    String? id,
    String? planId,
    int? idx,
    double? loadPct,
    bool? isDeload,
  }) => PlanWeek(
    id: id ?? this.id,
    planId: planId ?? this.planId,
    idx: idx ?? this.idx,
    loadPct: loadPct ?? this.loadPct,
    isDeload: isDeload ?? this.isDeload,
  );
  PlanWeek copyWithCompanion(PlanWeeksCompanion data) {
    return PlanWeek(
      id: data.id.present ? data.id.value : this.id,
      planId: data.planId.present ? data.planId.value : this.planId,
      idx: data.idx.present ? data.idx.value : this.idx,
      loadPct: data.loadPct.present ? data.loadPct.value : this.loadPct,
      isDeload: data.isDeload.present ? data.isDeload.value : this.isDeload,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlanWeek(')
          ..write('id: $id, ')
          ..write('planId: $planId, ')
          ..write('idx: $idx, ')
          ..write('loadPct: $loadPct, ')
          ..write('isDeload: $isDeload')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, planId, idx, loadPct, isDeload);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlanWeek &&
          other.id == this.id &&
          other.planId == this.planId &&
          other.idx == this.idx &&
          other.loadPct == this.loadPct &&
          other.isDeload == this.isDeload);
}

class PlanWeeksCompanion extends UpdateCompanion<PlanWeek> {
  final Value<String> id;
  final Value<String> planId;
  final Value<int> idx;
  final Value<double> loadPct;
  final Value<bool> isDeload;
  final Value<int> rowid;
  const PlanWeeksCompanion({
    this.id = const Value.absent(),
    this.planId = const Value.absent(),
    this.idx = const Value.absent(),
    this.loadPct = const Value.absent(),
    this.isDeload = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlanWeeksCompanion.insert({
    required String id,
    required String planId,
    required int idx,
    this.loadPct = const Value.absent(),
    this.isDeload = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       planId = Value(planId),
       idx = Value(idx);
  static Insertable<PlanWeek> custom({
    Expression<String>? id,
    Expression<String>? planId,
    Expression<int>? idx,
    Expression<double>? loadPct,
    Expression<bool>? isDeload,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (planId != null) 'plan_id': planId,
      if (idx != null) 'idx': idx,
      if (loadPct != null) 'load_pct': loadPct,
      if (isDeload != null) 'is_deload': isDeload,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlanWeeksCompanion copyWith({
    Value<String>? id,
    Value<String>? planId,
    Value<int>? idx,
    Value<double>? loadPct,
    Value<bool>? isDeload,
    Value<int>? rowid,
  }) {
    return PlanWeeksCompanion(
      id: id ?? this.id,
      planId: planId ?? this.planId,
      idx: idx ?? this.idx,
      loadPct: loadPct ?? this.loadPct,
      isDeload: isDeload ?? this.isDeload,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (planId.present) {
      map['plan_id'] = Variable<String>(planId.value);
    }
    if (idx.present) {
      map['idx'] = Variable<int>(idx.value);
    }
    if (loadPct.present) {
      map['load_pct'] = Variable<double>(loadPct.value);
    }
    if (isDeload.present) {
      map['is_deload'] = Variable<bool>(isDeload.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlanWeeksCompanion(')
          ..write('id: $id, ')
          ..write('planId: $planId, ')
          ..write('idx: $idx, ')
          ..write('loadPct: $loadPct, ')
          ..write('isDeload: $isDeload, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlanSessionsTable extends PlanSessions
    with TableInfo<$PlanSessionsTable, PlanSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlanSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _planWeekIdMeta = const VerificationMeta(
    'planWeekId',
  );
  @override
  late final GeneratedColumn<String> planWeekId = GeneratedColumn<String>(
    'plan_week_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES plan_weeks (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _weekdayMeta = const VerificationMeta(
    'weekday',
  );
  @override
  late final GeneratedColumn<int> weekday = GeneratedColumn<int>(
    'weekday',
    aliasedName,
    false,
    check: () => const CustomExpression<bool>('weekday BETWEEN 1 AND 7'),
    type: DriftSqlType.int,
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
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _routineIdMeta = const VerificationMeta(
    'routineId',
  );
  @override
  late final GeneratedColumn<String> routineId = GeneratedColumn<String>(
    'routine_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES routines (id) ON DELETE SET NULL',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    planWeekId,
    weekday,
    name,
    payloadJson,
    routineId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'plan_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlanSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('plan_week_id')) {
      context.handle(
        _planWeekIdMeta,
        planWeekId.isAcceptableOrUnknown(
          data['plan_week_id']!,
          _planWeekIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_planWeekIdMeta);
    }
    if (data.containsKey('weekday')) {
      context.handle(
        _weekdayMeta,
        weekday.isAcceptableOrUnknown(data['weekday']!, _weekdayMeta),
      );
    } else if (isInserting) {
      context.missing(_weekdayMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('routine_id')) {
      context.handle(
        _routineIdMeta,
        routineId.isAcceptableOrUnknown(data['routine_id']!, _routineIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlanSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlanSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      planWeekId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_week_id'],
      )!,
      weekday: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekday'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      routineId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}routine_id'],
      ),
    );
  }

  @override
  $PlanSessionsTable createAlias(String alias) {
    return $PlanSessionsTable(attachedDatabase, alias);
  }
}

class PlanSession extends DataClass implements Insertable<PlanSession> {
  final String id;
  final String planWeekId;
  final int weekday;
  final String name;
  final String payloadJson;
  final String? routineId;
  const PlanSession({
    required this.id,
    required this.planWeekId,
    required this.weekday,
    required this.name,
    required this.payloadJson,
    this.routineId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['plan_week_id'] = Variable<String>(planWeekId);
    map['weekday'] = Variable<int>(weekday);
    map['name'] = Variable<String>(name);
    map['payload_json'] = Variable<String>(payloadJson);
    if (!nullToAbsent || routineId != null) {
      map['routine_id'] = Variable<String>(routineId);
    }
    return map;
  }

  PlanSessionsCompanion toCompanion(bool nullToAbsent) {
    return PlanSessionsCompanion(
      id: Value(id),
      planWeekId: Value(planWeekId),
      weekday: Value(weekday),
      name: Value(name),
      payloadJson: Value(payloadJson),
      routineId: routineId == null && nullToAbsent
          ? const Value.absent()
          : Value(routineId),
    );
  }

  factory PlanSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlanSession(
      id: serializer.fromJson<String>(json['id']),
      planWeekId: serializer.fromJson<String>(json['planWeekId']),
      weekday: serializer.fromJson<int>(json['weekday']),
      name: serializer.fromJson<String>(json['name']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      routineId: serializer.fromJson<String?>(json['routineId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'planWeekId': serializer.toJson<String>(planWeekId),
      'weekday': serializer.toJson<int>(weekday),
      'name': serializer.toJson<String>(name),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'routineId': serializer.toJson<String?>(routineId),
    };
  }

  PlanSession copyWith({
    String? id,
    String? planWeekId,
    int? weekday,
    String? name,
    String? payloadJson,
    Value<String?> routineId = const Value.absent(),
  }) => PlanSession(
    id: id ?? this.id,
    planWeekId: planWeekId ?? this.planWeekId,
    weekday: weekday ?? this.weekday,
    name: name ?? this.name,
    payloadJson: payloadJson ?? this.payloadJson,
    routineId: routineId.present ? routineId.value : this.routineId,
  );
  PlanSession copyWithCompanion(PlanSessionsCompanion data) {
    return PlanSession(
      id: data.id.present ? data.id.value : this.id,
      planWeekId: data.planWeekId.present
          ? data.planWeekId.value
          : this.planWeekId,
      weekday: data.weekday.present ? data.weekday.value : this.weekday,
      name: data.name.present ? data.name.value : this.name,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      routineId: data.routineId.present ? data.routineId.value : this.routineId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlanSession(')
          ..write('id: $id, ')
          ..write('planWeekId: $planWeekId, ')
          ..write('weekday: $weekday, ')
          ..write('name: $name, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('routineId: $routineId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, planWeekId, weekday, name, payloadJson, routineId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlanSession &&
          other.id == this.id &&
          other.planWeekId == this.planWeekId &&
          other.weekday == this.weekday &&
          other.name == this.name &&
          other.payloadJson == this.payloadJson &&
          other.routineId == this.routineId);
}

class PlanSessionsCompanion extends UpdateCompanion<PlanSession> {
  final Value<String> id;
  final Value<String> planWeekId;
  final Value<int> weekday;
  final Value<String> name;
  final Value<String> payloadJson;
  final Value<String?> routineId;
  final Value<int> rowid;
  const PlanSessionsCompanion({
    this.id = const Value.absent(),
    this.planWeekId = const Value.absent(),
    this.weekday = const Value.absent(),
    this.name = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.routineId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlanSessionsCompanion.insert({
    required String id,
    required String planWeekId,
    required int weekday,
    required String name,
    required String payloadJson,
    this.routineId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       planWeekId = Value(planWeekId),
       weekday = Value(weekday),
       name = Value(name),
       payloadJson = Value(payloadJson);
  static Insertable<PlanSession> custom({
    Expression<String>? id,
    Expression<String>? planWeekId,
    Expression<int>? weekday,
    Expression<String>? name,
    Expression<String>? payloadJson,
    Expression<String>? routineId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (planWeekId != null) 'plan_week_id': planWeekId,
      if (weekday != null) 'weekday': weekday,
      if (name != null) 'name': name,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (routineId != null) 'routine_id': routineId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlanSessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? planWeekId,
    Value<int>? weekday,
    Value<String>? name,
    Value<String>? payloadJson,
    Value<String?>? routineId,
    Value<int>? rowid,
  }) {
    return PlanSessionsCompanion(
      id: id ?? this.id,
      planWeekId: planWeekId ?? this.planWeekId,
      weekday: weekday ?? this.weekday,
      name: name ?? this.name,
      payloadJson: payloadJson ?? this.payloadJson,
      routineId: routineId ?? this.routineId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (planWeekId.present) {
      map['plan_week_id'] = Variable<String>(planWeekId.value);
    }
    if (weekday.present) {
      map['weekday'] = Variable<int>(weekday.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (routineId.present) {
      map['routine_id'] = Variable<String>(routineId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlanSessionsCompanion(')
          ..write('id: $id, ')
          ..write('planWeekId: $planWeekId, ')
          ..write('weekday: $weekday, ')
          ..write('name: $name, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('routineId: $routineId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ImportJobsTable extends ImportJobs
    with TableInfo<$ImportJobsTable, ImportJob> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ImportJobsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fileNameMeta = const VerificationMeta(
    'fileName',
  );
  @override
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
    'file_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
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
    defaultValue: const Constant('done'),
  );
  static const VerificationMeta _mappingJsonMeta = const VerificationMeta(
    'mappingJson',
  );
  @override
  late final GeneratedColumn<String> mappingJson = GeneratedColumn<String>(
    'mapping_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _sessionsMeta = const VerificationMeta(
    'sessions',
  );
  @override
  late final GeneratedColumn<int> sessions = GeneratedColumn<int>(
    'sessions',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _setsMeta = const VerificationMeta('sets');
  @override
  late final GeneratedColumn<int> sets = GeneratedColumn<int>(
    'sets',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    source,
    fileName,
    createdAt,
    status,
    mappingJson,
    sessions,
    sets,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'import_jobs';
  @override
  VerificationContext validateIntegrity(
    Insertable<ImportJob> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('file_name')) {
      context.handle(
        _fileNameMeta,
        fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fileNameMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('mapping_json')) {
      context.handle(
        _mappingJsonMeta,
        mappingJson.isAcceptableOrUnknown(
          data['mapping_json']!,
          _mappingJsonMeta,
        ),
      );
    }
    if (data.containsKey('sessions')) {
      context.handle(
        _sessionsMeta,
        sessions.isAcceptableOrUnknown(data['sessions']!, _sessionsMeta),
      );
    }
    if (data.containsKey('sets')) {
      context.handle(
        _setsMeta,
        sets.isAcceptableOrUnknown(data['sets']!, _setsMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ImportJob map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ImportJob(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      fileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_name'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      mappingJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mapping_json'],
      )!,
      sessions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sessions'],
      )!,
      sets: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sets'],
      )!,
    );
  }

  @override
  $ImportJobsTable createAlias(String alias) {
    return $ImportJobsTable(attachedDatabase, alias);
  }
}

class ImportJob extends DataClass implements Insertable<ImportJob> {
  final String id;

  /// strong · hevy · csv
  final String source;
  final String fileName;
  final DateTime createdAt;

  /// done · undone
  final String status;

  /// Mapeo nombre del CSV → id de ejercicio usado.
  final String mappingJson;
  final int sessions;
  final int sets;
  const ImportJob({
    required this.id,
    required this.source,
    required this.fileName,
    required this.createdAt,
    required this.status,
    required this.mappingJson,
    required this.sessions,
    required this.sets,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['source'] = Variable<String>(source);
    map['file_name'] = Variable<String>(fileName);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['status'] = Variable<String>(status);
    map['mapping_json'] = Variable<String>(mappingJson);
    map['sessions'] = Variable<int>(sessions);
    map['sets'] = Variable<int>(sets);
    return map;
  }

  ImportJobsCompanion toCompanion(bool nullToAbsent) {
    return ImportJobsCompanion(
      id: Value(id),
      source: Value(source),
      fileName: Value(fileName),
      createdAt: Value(createdAt),
      status: Value(status),
      mappingJson: Value(mappingJson),
      sessions: Value(sessions),
      sets: Value(sets),
    );
  }

  factory ImportJob.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ImportJob(
      id: serializer.fromJson<String>(json['id']),
      source: serializer.fromJson<String>(json['source']),
      fileName: serializer.fromJson<String>(json['fileName']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      status: serializer.fromJson<String>(json['status']),
      mappingJson: serializer.fromJson<String>(json['mappingJson']),
      sessions: serializer.fromJson<int>(json['sessions']),
      sets: serializer.fromJson<int>(json['sets']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'source': serializer.toJson<String>(source),
      'fileName': serializer.toJson<String>(fileName),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'status': serializer.toJson<String>(status),
      'mappingJson': serializer.toJson<String>(mappingJson),
      'sessions': serializer.toJson<int>(sessions),
      'sets': serializer.toJson<int>(sets),
    };
  }

  ImportJob copyWith({
    String? id,
    String? source,
    String? fileName,
    DateTime? createdAt,
    String? status,
    String? mappingJson,
    int? sessions,
    int? sets,
  }) => ImportJob(
    id: id ?? this.id,
    source: source ?? this.source,
    fileName: fileName ?? this.fileName,
    createdAt: createdAt ?? this.createdAt,
    status: status ?? this.status,
    mappingJson: mappingJson ?? this.mappingJson,
    sessions: sessions ?? this.sessions,
    sets: sets ?? this.sets,
  );
  ImportJob copyWithCompanion(ImportJobsCompanion data) {
    return ImportJob(
      id: data.id.present ? data.id.value : this.id,
      source: data.source.present ? data.source.value : this.source,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      status: data.status.present ? data.status.value : this.status,
      mappingJson: data.mappingJson.present
          ? data.mappingJson.value
          : this.mappingJson,
      sessions: data.sessions.present ? data.sessions.value : this.sessions,
      sets: data.sets.present ? data.sets.value : this.sets,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ImportJob(')
          ..write('id: $id, ')
          ..write('source: $source, ')
          ..write('fileName: $fileName, ')
          ..write('createdAt: $createdAt, ')
          ..write('status: $status, ')
          ..write('mappingJson: $mappingJson, ')
          ..write('sessions: $sessions, ')
          ..write('sets: $sets')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    source,
    fileName,
    createdAt,
    status,
    mappingJson,
    sessions,
    sets,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ImportJob &&
          other.id == this.id &&
          other.source == this.source &&
          other.fileName == this.fileName &&
          other.createdAt == this.createdAt &&
          other.status == this.status &&
          other.mappingJson == this.mappingJson &&
          other.sessions == this.sessions &&
          other.sets == this.sets);
}

class ImportJobsCompanion extends UpdateCompanion<ImportJob> {
  final Value<String> id;
  final Value<String> source;
  final Value<String> fileName;
  final Value<DateTime> createdAt;
  final Value<String> status;
  final Value<String> mappingJson;
  final Value<int> sessions;
  final Value<int> sets;
  final Value<int> rowid;
  const ImportJobsCompanion({
    this.id = const Value.absent(),
    this.source = const Value.absent(),
    this.fileName = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.status = const Value.absent(),
    this.mappingJson = const Value.absent(),
    this.sessions = const Value.absent(),
    this.sets = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ImportJobsCompanion.insert({
    required String id,
    required String source,
    required String fileName,
    required DateTime createdAt,
    this.status = const Value.absent(),
    this.mappingJson = const Value.absent(),
    this.sessions = const Value.absent(),
    this.sets = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       source = Value(source),
       fileName = Value(fileName),
       createdAt = Value(createdAt);
  static Insertable<ImportJob> custom({
    Expression<String>? id,
    Expression<String>? source,
    Expression<String>? fileName,
    Expression<DateTime>? createdAt,
    Expression<String>? status,
    Expression<String>? mappingJson,
    Expression<int>? sessions,
    Expression<int>? sets,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (source != null) 'source': source,
      if (fileName != null) 'file_name': fileName,
      if (createdAt != null) 'created_at': createdAt,
      if (status != null) 'status': status,
      if (mappingJson != null) 'mapping_json': mappingJson,
      if (sessions != null) 'sessions': sessions,
      if (sets != null) 'sets': sets,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ImportJobsCompanion copyWith({
    Value<String>? id,
    Value<String>? source,
    Value<String>? fileName,
    Value<DateTime>? createdAt,
    Value<String>? status,
    Value<String>? mappingJson,
    Value<int>? sessions,
    Value<int>? sets,
    Value<int>? rowid,
  }) {
    return ImportJobsCompanion(
      id: id ?? this.id,
      source: source ?? this.source,
      fileName: fileName ?? this.fileName,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
      mappingJson: mappingJson ?? this.mappingJson,
      sessions: sessions ?? this.sessions,
      sets: sets ?? this.sets,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (mappingJson.present) {
      map['mapping_json'] = Variable<String>(mappingJson.value);
    }
    if (sessions.present) {
      map['sessions'] = Variable<int>(sessions.value);
    }
    if (sets.present) {
      map['sets'] = Variable<int>(sets.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ImportJobsCompanion(')
          ..write('id: $id, ')
          ..write('source: $source, ')
          ..write('fileName: $fileName, ')
          ..write('createdAt: $createdAt, ')
          ..write('status: $status, ')
          ..write('mappingJson: $mappingJson, ')
          ..write('sessions: $sessions, ')
          ..write('sets: $sets, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SessionsTable extends Sessions with TableInfo<$SessionsTable, Session> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _routineIdMeta = const VerificationMeta(
    'routineId',
  );
  @override
  late final GeneratedColumn<String> routineId = GeneratedColumn<String>(
    'routine_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES routines (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _volumeKgMeta = const VerificationMeta(
    'volumeKg',
  );
  @override
  late final GeneratedColumn<double> volumeKg = GeneratedColumn<double>(
    'volume_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _gymModeMeta = const VerificationMeta(
    'gymMode',
  );
  @override
  late final GeneratedColumn<bool> gymMode = GeneratedColumn<bool>(
    'gym_mode',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("gym_mode" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _planSessionIdMeta = const VerificationMeta(
    'planSessionId',
  );
  @override
  late final GeneratedColumn<String> planSessionId = GeneratedColumn<String>(
    'plan_session_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES plan_sessions (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _importJobIdMeta = const VerificationMeta(
    'importJobId',
  );
  @override
  late final GeneratedColumn<String> importJobId = GeneratedColumn<String>(
    'import_job_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES import_jobs (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    routineId,
    startedAt,
    endedAt,
    notes,
    volumeKg,
    gymMode,
    planSessionId,
    importJobId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Session> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('routine_id')) {
      context.handle(
        _routineIdMeta,
        routineId.isAcceptableOrUnknown(data['routine_id']!, _routineIdMeta),
      );
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('volume_kg')) {
      context.handle(
        _volumeKgMeta,
        volumeKg.isAcceptableOrUnknown(data['volume_kg']!, _volumeKgMeta),
      );
    }
    if (data.containsKey('gym_mode')) {
      context.handle(
        _gymModeMeta,
        gymMode.isAcceptableOrUnknown(data['gym_mode']!, _gymModeMeta),
      );
    }
    if (data.containsKey('plan_session_id')) {
      context.handle(
        _planSessionIdMeta,
        planSessionId.isAcceptableOrUnknown(
          data['plan_session_id']!,
          _planSessionIdMeta,
        ),
      );
    }
    if (data.containsKey('import_job_id')) {
      context.handle(
        _importJobIdMeta,
        importJobId.isAcceptableOrUnknown(
          data['import_job_id']!,
          _importJobIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Session map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Session(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      routineId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}routine_id'],
      ),
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      volumeKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}volume_kg'],
      )!,
      gymMode: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}gym_mode'],
      )!,
      planSessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_session_id'],
      ),
      importJobId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}import_job_id'],
      ),
    );
  }

  @override
  $SessionsTable createAlias(String alias) {
    return $SessionsTable(attachedDatabase, alias);
  }
}

class Session extends DataClass implements Insertable<Session> {
  final String id;
  final String? routineId;
  final DateTime startedAt;

  /// NULL = sesión en curso (permite "Continuar" si cierras la app).
  final DateTime? endedAt;
  final String? notes;

  /// Volumen total cacheado al terminar (kg × reps).
  final double volumeKg;
  final bool gymMode;

  /// v5: sesión de un plan (para saber la semana y aplicar la descarga).
  final String? planSessionId;

  /// v5: sesión importada de Strong/Hevy (deshacer por lote).
  final String? importJobId;
  const Session({
    required this.id,
    this.routineId,
    required this.startedAt,
    this.endedAt,
    this.notes,
    required this.volumeKg,
    required this.gymMode,
    this.planSessionId,
    this.importJobId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || routineId != null) {
      map['routine_id'] = Variable<String>(routineId);
    }
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['volume_kg'] = Variable<double>(volumeKg);
    map['gym_mode'] = Variable<bool>(gymMode);
    if (!nullToAbsent || planSessionId != null) {
      map['plan_session_id'] = Variable<String>(planSessionId);
    }
    if (!nullToAbsent || importJobId != null) {
      map['import_job_id'] = Variable<String>(importJobId);
    }
    return map;
  }

  SessionsCompanion toCompanion(bool nullToAbsent) {
    return SessionsCompanion(
      id: Value(id),
      routineId: routineId == null && nullToAbsent
          ? const Value.absent()
          : Value(routineId),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      volumeKg: Value(volumeKg),
      gymMode: Value(gymMode),
      planSessionId: planSessionId == null && nullToAbsent
          ? const Value.absent()
          : Value(planSessionId),
      importJobId: importJobId == null && nullToAbsent
          ? const Value.absent()
          : Value(importJobId),
    );
  }

  factory Session.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Session(
      id: serializer.fromJson<String>(json['id']),
      routineId: serializer.fromJson<String?>(json['routineId']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      notes: serializer.fromJson<String?>(json['notes']),
      volumeKg: serializer.fromJson<double>(json['volumeKg']),
      gymMode: serializer.fromJson<bool>(json['gymMode']),
      planSessionId: serializer.fromJson<String?>(json['planSessionId']),
      importJobId: serializer.fromJson<String?>(json['importJobId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'routineId': serializer.toJson<String?>(routineId),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'notes': serializer.toJson<String?>(notes),
      'volumeKg': serializer.toJson<double>(volumeKg),
      'gymMode': serializer.toJson<bool>(gymMode),
      'planSessionId': serializer.toJson<String?>(planSessionId),
      'importJobId': serializer.toJson<String?>(importJobId),
    };
  }

  Session copyWith({
    String? id,
    Value<String?> routineId = const Value.absent(),
    DateTime? startedAt,
    Value<DateTime?> endedAt = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    double? volumeKg,
    bool? gymMode,
    Value<String?> planSessionId = const Value.absent(),
    Value<String?> importJobId = const Value.absent(),
  }) => Session(
    id: id ?? this.id,
    routineId: routineId.present ? routineId.value : this.routineId,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    notes: notes.present ? notes.value : this.notes,
    volumeKg: volumeKg ?? this.volumeKg,
    gymMode: gymMode ?? this.gymMode,
    planSessionId: planSessionId.present
        ? planSessionId.value
        : this.planSessionId,
    importJobId: importJobId.present ? importJobId.value : this.importJobId,
  );
  Session copyWithCompanion(SessionsCompanion data) {
    return Session(
      id: data.id.present ? data.id.value : this.id,
      routineId: data.routineId.present ? data.routineId.value : this.routineId,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      notes: data.notes.present ? data.notes.value : this.notes,
      volumeKg: data.volumeKg.present ? data.volumeKg.value : this.volumeKg,
      gymMode: data.gymMode.present ? data.gymMode.value : this.gymMode,
      planSessionId: data.planSessionId.present
          ? data.planSessionId.value
          : this.planSessionId,
      importJobId: data.importJobId.present
          ? data.importJobId.value
          : this.importJobId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Session(')
          ..write('id: $id, ')
          ..write('routineId: $routineId, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('notes: $notes, ')
          ..write('volumeKg: $volumeKg, ')
          ..write('gymMode: $gymMode, ')
          ..write('planSessionId: $planSessionId, ')
          ..write('importJobId: $importJobId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    routineId,
    startedAt,
    endedAt,
    notes,
    volumeKg,
    gymMode,
    planSessionId,
    importJobId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Session &&
          other.id == this.id &&
          other.routineId == this.routineId &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.notes == this.notes &&
          other.volumeKg == this.volumeKg &&
          other.gymMode == this.gymMode &&
          other.planSessionId == this.planSessionId &&
          other.importJobId == this.importJobId);
}

class SessionsCompanion extends UpdateCompanion<Session> {
  final Value<String> id;
  final Value<String?> routineId;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<String?> notes;
  final Value<double> volumeKg;
  final Value<bool> gymMode;
  final Value<String?> planSessionId;
  final Value<String?> importJobId;
  final Value<int> rowid;
  const SessionsCompanion({
    this.id = const Value.absent(),
    this.routineId = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.notes = const Value.absent(),
    this.volumeKg = const Value.absent(),
    this.gymMode = const Value.absent(),
    this.planSessionId = const Value.absent(),
    this.importJobId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SessionsCompanion.insert({
    required String id,
    this.routineId = const Value.absent(),
    required DateTime startedAt,
    this.endedAt = const Value.absent(),
    this.notes = const Value.absent(),
    this.volumeKg = const Value.absent(),
    this.gymMode = const Value.absent(),
    this.planSessionId = const Value.absent(),
    this.importJobId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       startedAt = Value(startedAt);
  static Insertable<Session> custom({
    Expression<String>? id,
    Expression<String>? routineId,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<String>? notes,
    Expression<double>? volumeKg,
    Expression<bool>? gymMode,
    Expression<String>? planSessionId,
    Expression<String>? importJobId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (routineId != null) 'routine_id': routineId,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (notes != null) 'notes': notes,
      if (volumeKg != null) 'volume_kg': volumeKg,
      if (gymMode != null) 'gym_mode': gymMode,
      if (planSessionId != null) 'plan_session_id': planSessionId,
      if (importJobId != null) 'import_job_id': importJobId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SessionsCompanion copyWith({
    Value<String>? id,
    Value<String?>? routineId,
    Value<DateTime>? startedAt,
    Value<DateTime?>? endedAt,
    Value<String?>? notes,
    Value<double>? volumeKg,
    Value<bool>? gymMode,
    Value<String?>? planSessionId,
    Value<String?>? importJobId,
    Value<int>? rowid,
  }) {
    return SessionsCompanion(
      id: id ?? this.id,
      routineId: routineId ?? this.routineId,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      notes: notes ?? this.notes,
      volumeKg: volumeKg ?? this.volumeKg,
      gymMode: gymMode ?? this.gymMode,
      planSessionId: planSessionId ?? this.planSessionId,
      importJobId: importJobId ?? this.importJobId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (routineId.present) {
      map['routine_id'] = Variable<String>(routineId.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (volumeKg.present) {
      map['volume_kg'] = Variable<double>(volumeKg.value);
    }
    if (gymMode.present) {
      map['gym_mode'] = Variable<bool>(gymMode.value);
    }
    if (planSessionId.present) {
      map['plan_session_id'] = Variable<String>(planSessionId.value);
    }
    if (importJobId.present) {
      map['import_job_id'] = Variable<String>(importJobId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionsCompanion(')
          ..write('id: $id, ')
          ..write('routineId: $routineId, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('notes: $notes, ')
          ..write('volumeKg: $volumeKg, ')
          ..write('gymMode: $gymMode, ')
          ..write('planSessionId: $planSessionId, ')
          ..write('importJobId: $importJobId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SetLogsTable extends SetLogs with TableInfo<$SetLogsTable, SetLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SetLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sessions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  @override
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
    'exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES exercises (id)',
    ),
  );
  static const VerificationMeta _setIndexMeta = const VerificationMeta(
    'setIndex',
  );
  @override
  late final GeneratedColumn<int> setIndex = GeneratedColumn<int>(
    'set_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kgMeta = const VerificationMeta('kg');
  @override
  late final GeneratedColumn<double> kg = GeneratedColumn<double>(
    'kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repsMeta = const VerificationMeta('reps');
  @override
  late final GeneratedColumn<int> reps = GeneratedColumn<int>(
    'reps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _secondsMeta = const VerificationMeta(
    'seconds',
  );
  @override
  late final GeneratedColumn<int> seconds = GeneratedColumn<int>(
    'seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rpeMeta = const VerificationMeta('rpe');
  @override
  late final GeneratedColumn<double> rpe = GeneratedColumn<double>(
    'rpe',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _setTypeMeta = const VerificationMeta(
    'setType',
  );
  @override
  late final GeneratedColumn<String> setType = GeneratedColumn<String>(
    'set_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('normal'),
  );
  static const VerificationMeta _rirMeta = const VerificationMeta('rir');
  @override
  late final GeneratedColumn<int> rir = GeneratedColumn<int>(
    'rir',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _swappedFromExerciseIdMeta =
      const VerificationMeta('swappedFromExerciseId');
  @override
  late final GeneratedColumn<String> swappedFromExerciseId =
      GeneratedColumn<String>(
        'swapped_from_exercise_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _isPrMeta = const VerificationMeta('isPr');
  @override
  late final GeneratedColumn<bool> isPr = GeneratedColumn<bool>(
    'is_pr',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_pr" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _e1rmMeta = const VerificationMeta('e1rm');
  @override
  late final GeneratedColumn<double> e1rm = GeneratedColumn<double>(
    'e1rm',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _restTakenSecMeta = const VerificationMeta(
    'restTakenSec',
  );
  @override
  late final GeneratedColumn<int> restTakenSec = GeneratedColumn<int>(
    'rest_taken_sec',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _supersetGroupMeta = const VerificationMeta(
    'supersetGroup',
  );
  @override
  late final GeneratedColumn<int> supersetGroup = GeneratedColumn<int>(
    'superset_group',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _doneAtMeta = const VerificationMeta('doneAt');
  @override
  late final GeneratedColumn<DateTime> doneAt = GeneratedColumn<DateTime>(
    'done_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    exerciseId,
    setIndex,
    kg,
    reps,
    seconds,
    rpe,
    setType,
    rir,
    swappedFromExerciseId,
    isPr,
    e1rm,
    restTakenSec,
    supersetGroup,
    doneAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'set_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<SetLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('set_index')) {
      context.handle(
        _setIndexMeta,
        setIndex.isAcceptableOrUnknown(data['set_index']!, _setIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_setIndexMeta);
    }
    if (data.containsKey('kg')) {
      context.handle(_kgMeta, kg.isAcceptableOrUnknown(data['kg']!, _kgMeta));
    } else if (isInserting) {
      context.missing(_kgMeta);
    }
    if (data.containsKey('reps')) {
      context.handle(
        _repsMeta,
        reps.isAcceptableOrUnknown(data['reps']!, _repsMeta),
      );
    } else if (isInserting) {
      context.missing(_repsMeta);
    }
    if (data.containsKey('seconds')) {
      context.handle(
        _secondsMeta,
        seconds.isAcceptableOrUnknown(data['seconds']!, _secondsMeta),
      );
    }
    if (data.containsKey('rpe')) {
      context.handle(
        _rpeMeta,
        rpe.isAcceptableOrUnknown(data['rpe']!, _rpeMeta),
      );
    }
    if (data.containsKey('set_type')) {
      context.handle(
        _setTypeMeta,
        setType.isAcceptableOrUnknown(data['set_type']!, _setTypeMeta),
      );
    }
    if (data.containsKey('rir')) {
      context.handle(
        _rirMeta,
        rir.isAcceptableOrUnknown(data['rir']!, _rirMeta),
      );
    }
    if (data.containsKey('swapped_from_exercise_id')) {
      context.handle(
        _swappedFromExerciseIdMeta,
        swappedFromExerciseId.isAcceptableOrUnknown(
          data['swapped_from_exercise_id']!,
          _swappedFromExerciseIdMeta,
        ),
      );
    }
    if (data.containsKey('is_pr')) {
      context.handle(
        _isPrMeta,
        isPr.isAcceptableOrUnknown(data['is_pr']!, _isPrMeta),
      );
    }
    if (data.containsKey('e1rm')) {
      context.handle(
        _e1rmMeta,
        e1rm.isAcceptableOrUnknown(data['e1rm']!, _e1rmMeta),
      );
    }
    if (data.containsKey('rest_taken_sec')) {
      context.handle(
        _restTakenSecMeta,
        restTakenSec.isAcceptableOrUnknown(
          data['rest_taken_sec']!,
          _restTakenSecMeta,
        ),
      );
    }
    if (data.containsKey('superset_group')) {
      context.handle(
        _supersetGroupMeta,
        supersetGroup.isAcceptableOrUnknown(
          data['superset_group']!,
          _supersetGroupMeta,
        ),
      );
    }
    if (data.containsKey('done_at')) {
      context.handle(
        _doneAtMeta,
        doneAt.isAcceptableOrUnknown(data['done_at']!, _doneAtMeta),
      );
    } else if (isInserting) {
      context.missing(_doneAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SetLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SetLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_id'],
      )!,
      setIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}set_index'],
      )!,
      kg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kg'],
      )!,
      reps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reps'],
      )!,
      seconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seconds'],
      ),
      rpe: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rpe'],
      ),
      setType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}set_type'],
      )!,
      rir: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rir'],
      ),
      swappedFromExerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}swapped_from_exercise_id'],
      ),
      isPr: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_pr'],
      )!,
      e1rm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}e1rm'],
      )!,
      restTakenSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rest_taken_sec'],
      ),
      supersetGroup: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}superset_group'],
      ),
      doneAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}done_at'],
      )!,
    );
  }

  @override
  $SetLogsTable createAlias(String alias) {
    return $SetLogsTable(attachedDatabase, alias);
  }
}

class SetLog extends DataClass implements Insertable<SetLog> {
  final String id;
  final String sessionId;

  /// Nunca CASCADE desde exercises: el historial no se borra (docs/03 §2).
  final String exerciseId;
  final int setIndex;
  final double kg;
  final int reps;
  final int? seconds;
  final double? rpe;

  /// normal · warmup · failure · drop (v2: sustituye a `is_warmup`).
  /// El calentamiento NO cuenta para volumen ni récords (docs/03).
  final String setType;

  /// Repeticiones en reserva, opcional: 0, 1, 2 o 3 (= "3+"). NULL = no lo anotaste.
  final int? rir;

  /// Fase 3 (cambiar ejercicio en mitad de la sesión). Ya existe para no migrar luego.
  final String? swappedFromExerciseId;
  final bool isPr;

  /// 1RM estimado con Epley, cacheado: kg × (1 + reps / 30).
  final double e1rm;
  final int? restTakenSec;
  final int? supersetGroup;
  final DateTime doneAt;
  const SetLog({
    required this.id,
    required this.sessionId,
    required this.exerciseId,
    required this.setIndex,
    required this.kg,
    required this.reps,
    this.seconds,
    this.rpe,
    required this.setType,
    this.rir,
    this.swappedFromExerciseId,
    required this.isPr,
    required this.e1rm,
    this.restTakenSec,
    this.supersetGroup,
    required this.doneAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['session_id'] = Variable<String>(sessionId);
    map['exercise_id'] = Variable<String>(exerciseId);
    map['set_index'] = Variable<int>(setIndex);
    map['kg'] = Variable<double>(kg);
    map['reps'] = Variable<int>(reps);
    if (!nullToAbsent || seconds != null) {
      map['seconds'] = Variable<int>(seconds);
    }
    if (!nullToAbsent || rpe != null) {
      map['rpe'] = Variable<double>(rpe);
    }
    map['set_type'] = Variable<String>(setType);
    if (!nullToAbsent || rir != null) {
      map['rir'] = Variable<int>(rir);
    }
    if (!nullToAbsent || swappedFromExerciseId != null) {
      map['swapped_from_exercise_id'] = Variable<String>(swappedFromExerciseId);
    }
    map['is_pr'] = Variable<bool>(isPr);
    map['e1rm'] = Variable<double>(e1rm);
    if (!nullToAbsent || restTakenSec != null) {
      map['rest_taken_sec'] = Variable<int>(restTakenSec);
    }
    if (!nullToAbsent || supersetGroup != null) {
      map['superset_group'] = Variable<int>(supersetGroup);
    }
    map['done_at'] = Variable<DateTime>(doneAt);
    return map;
  }

  SetLogsCompanion toCompanion(bool nullToAbsent) {
    return SetLogsCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      exerciseId: Value(exerciseId),
      setIndex: Value(setIndex),
      kg: Value(kg),
      reps: Value(reps),
      seconds: seconds == null && nullToAbsent
          ? const Value.absent()
          : Value(seconds),
      rpe: rpe == null && nullToAbsent ? const Value.absent() : Value(rpe),
      setType: Value(setType),
      rir: rir == null && nullToAbsent ? const Value.absent() : Value(rir),
      swappedFromExerciseId: swappedFromExerciseId == null && nullToAbsent
          ? const Value.absent()
          : Value(swappedFromExerciseId),
      isPr: Value(isPr),
      e1rm: Value(e1rm),
      restTakenSec: restTakenSec == null && nullToAbsent
          ? const Value.absent()
          : Value(restTakenSec),
      supersetGroup: supersetGroup == null && nullToAbsent
          ? const Value.absent()
          : Value(supersetGroup),
      doneAt: Value(doneAt),
    );
  }

  factory SetLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SetLog(
      id: serializer.fromJson<String>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      exerciseId: serializer.fromJson<String>(json['exerciseId']),
      setIndex: serializer.fromJson<int>(json['setIndex']),
      kg: serializer.fromJson<double>(json['kg']),
      reps: serializer.fromJson<int>(json['reps']),
      seconds: serializer.fromJson<int?>(json['seconds']),
      rpe: serializer.fromJson<double?>(json['rpe']),
      setType: serializer.fromJson<String>(json['setType']),
      rir: serializer.fromJson<int?>(json['rir']),
      swappedFromExerciseId: serializer.fromJson<String?>(
        json['swappedFromExerciseId'],
      ),
      isPr: serializer.fromJson<bool>(json['isPr']),
      e1rm: serializer.fromJson<double>(json['e1rm']),
      restTakenSec: serializer.fromJson<int?>(json['restTakenSec']),
      supersetGroup: serializer.fromJson<int?>(json['supersetGroup']),
      doneAt: serializer.fromJson<DateTime>(json['doneAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'exerciseId': serializer.toJson<String>(exerciseId),
      'setIndex': serializer.toJson<int>(setIndex),
      'kg': serializer.toJson<double>(kg),
      'reps': serializer.toJson<int>(reps),
      'seconds': serializer.toJson<int?>(seconds),
      'rpe': serializer.toJson<double?>(rpe),
      'setType': serializer.toJson<String>(setType),
      'rir': serializer.toJson<int?>(rir),
      'swappedFromExerciseId': serializer.toJson<String?>(
        swappedFromExerciseId,
      ),
      'isPr': serializer.toJson<bool>(isPr),
      'e1rm': serializer.toJson<double>(e1rm),
      'restTakenSec': serializer.toJson<int?>(restTakenSec),
      'supersetGroup': serializer.toJson<int?>(supersetGroup),
      'doneAt': serializer.toJson<DateTime>(doneAt),
    };
  }

  SetLog copyWith({
    String? id,
    String? sessionId,
    String? exerciseId,
    int? setIndex,
    double? kg,
    int? reps,
    Value<int?> seconds = const Value.absent(),
    Value<double?> rpe = const Value.absent(),
    String? setType,
    Value<int?> rir = const Value.absent(),
    Value<String?> swappedFromExerciseId = const Value.absent(),
    bool? isPr,
    double? e1rm,
    Value<int?> restTakenSec = const Value.absent(),
    Value<int?> supersetGroup = const Value.absent(),
    DateTime? doneAt,
  }) => SetLog(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    exerciseId: exerciseId ?? this.exerciseId,
    setIndex: setIndex ?? this.setIndex,
    kg: kg ?? this.kg,
    reps: reps ?? this.reps,
    seconds: seconds.present ? seconds.value : this.seconds,
    rpe: rpe.present ? rpe.value : this.rpe,
    setType: setType ?? this.setType,
    rir: rir.present ? rir.value : this.rir,
    swappedFromExerciseId: swappedFromExerciseId.present
        ? swappedFromExerciseId.value
        : this.swappedFromExerciseId,
    isPr: isPr ?? this.isPr,
    e1rm: e1rm ?? this.e1rm,
    restTakenSec: restTakenSec.present ? restTakenSec.value : this.restTakenSec,
    supersetGroup: supersetGroup.present
        ? supersetGroup.value
        : this.supersetGroup,
    doneAt: doneAt ?? this.doneAt,
  );
  SetLog copyWithCompanion(SetLogsCompanion data) {
    return SetLog(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      setIndex: data.setIndex.present ? data.setIndex.value : this.setIndex,
      kg: data.kg.present ? data.kg.value : this.kg,
      reps: data.reps.present ? data.reps.value : this.reps,
      seconds: data.seconds.present ? data.seconds.value : this.seconds,
      rpe: data.rpe.present ? data.rpe.value : this.rpe,
      setType: data.setType.present ? data.setType.value : this.setType,
      rir: data.rir.present ? data.rir.value : this.rir,
      swappedFromExerciseId: data.swappedFromExerciseId.present
          ? data.swappedFromExerciseId.value
          : this.swappedFromExerciseId,
      isPr: data.isPr.present ? data.isPr.value : this.isPr,
      e1rm: data.e1rm.present ? data.e1rm.value : this.e1rm,
      restTakenSec: data.restTakenSec.present
          ? data.restTakenSec.value
          : this.restTakenSec,
      supersetGroup: data.supersetGroup.present
          ? data.supersetGroup.value
          : this.supersetGroup,
      doneAt: data.doneAt.present ? data.doneAt.value : this.doneAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SetLog(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('setIndex: $setIndex, ')
          ..write('kg: $kg, ')
          ..write('reps: $reps, ')
          ..write('seconds: $seconds, ')
          ..write('rpe: $rpe, ')
          ..write('setType: $setType, ')
          ..write('rir: $rir, ')
          ..write('swappedFromExerciseId: $swappedFromExerciseId, ')
          ..write('isPr: $isPr, ')
          ..write('e1rm: $e1rm, ')
          ..write('restTakenSec: $restTakenSec, ')
          ..write('supersetGroup: $supersetGroup, ')
          ..write('doneAt: $doneAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sessionId,
    exerciseId,
    setIndex,
    kg,
    reps,
    seconds,
    rpe,
    setType,
    rir,
    swappedFromExerciseId,
    isPr,
    e1rm,
    restTakenSec,
    supersetGroup,
    doneAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SetLog &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.exerciseId == this.exerciseId &&
          other.setIndex == this.setIndex &&
          other.kg == this.kg &&
          other.reps == this.reps &&
          other.seconds == this.seconds &&
          other.rpe == this.rpe &&
          other.setType == this.setType &&
          other.rir == this.rir &&
          other.swappedFromExerciseId == this.swappedFromExerciseId &&
          other.isPr == this.isPr &&
          other.e1rm == this.e1rm &&
          other.restTakenSec == this.restTakenSec &&
          other.supersetGroup == this.supersetGroup &&
          other.doneAt == this.doneAt);
}

class SetLogsCompanion extends UpdateCompanion<SetLog> {
  final Value<String> id;
  final Value<String> sessionId;
  final Value<String> exerciseId;
  final Value<int> setIndex;
  final Value<double> kg;
  final Value<int> reps;
  final Value<int?> seconds;
  final Value<double?> rpe;
  final Value<String> setType;
  final Value<int?> rir;
  final Value<String?> swappedFromExerciseId;
  final Value<bool> isPr;
  final Value<double> e1rm;
  final Value<int?> restTakenSec;
  final Value<int?> supersetGroup;
  final Value<DateTime> doneAt;
  final Value<int> rowid;
  const SetLogsCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.setIndex = const Value.absent(),
    this.kg = const Value.absent(),
    this.reps = const Value.absent(),
    this.seconds = const Value.absent(),
    this.rpe = const Value.absent(),
    this.setType = const Value.absent(),
    this.rir = const Value.absent(),
    this.swappedFromExerciseId = const Value.absent(),
    this.isPr = const Value.absent(),
    this.e1rm = const Value.absent(),
    this.restTakenSec = const Value.absent(),
    this.supersetGroup = const Value.absent(),
    this.doneAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SetLogsCompanion.insert({
    required String id,
    required String sessionId,
    required String exerciseId,
    required int setIndex,
    required double kg,
    required int reps,
    this.seconds = const Value.absent(),
    this.rpe = const Value.absent(),
    this.setType = const Value.absent(),
    this.rir = const Value.absent(),
    this.swappedFromExerciseId = const Value.absent(),
    this.isPr = const Value.absent(),
    this.e1rm = const Value.absent(),
    this.restTakenSec = const Value.absent(),
    this.supersetGroup = const Value.absent(),
    required DateTime doneAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       sessionId = Value(sessionId),
       exerciseId = Value(exerciseId),
       setIndex = Value(setIndex),
       kg = Value(kg),
       reps = Value(reps),
       doneAt = Value(doneAt);
  static Insertable<SetLog> custom({
    Expression<String>? id,
    Expression<String>? sessionId,
    Expression<String>? exerciseId,
    Expression<int>? setIndex,
    Expression<double>? kg,
    Expression<int>? reps,
    Expression<int>? seconds,
    Expression<double>? rpe,
    Expression<String>? setType,
    Expression<int>? rir,
    Expression<String>? swappedFromExerciseId,
    Expression<bool>? isPr,
    Expression<double>? e1rm,
    Expression<int>? restTakenSec,
    Expression<int>? supersetGroup,
    Expression<DateTime>? doneAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (setIndex != null) 'set_index': setIndex,
      if (kg != null) 'kg': kg,
      if (reps != null) 'reps': reps,
      if (seconds != null) 'seconds': seconds,
      if (rpe != null) 'rpe': rpe,
      if (setType != null) 'set_type': setType,
      if (rir != null) 'rir': rir,
      if (swappedFromExerciseId != null)
        'swapped_from_exercise_id': swappedFromExerciseId,
      if (isPr != null) 'is_pr': isPr,
      if (e1rm != null) 'e1rm': e1rm,
      if (restTakenSec != null) 'rest_taken_sec': restTakenSec,
      if (supersetGroup != null) 'superset_group': supersetGroup,
      if (doneAt != null) 'done_at': doneAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SetLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? sessionId,
    Value<String>? exerciseId,
    Value<int>? setIndex,
    Value<double>? kg,
    Value<int>? reps,
    Value<int?>? seconds,
    Value<double?>? rpe,
    Value<String>? setType,
    Value<int?>? rir,
    Value<String?>? swappedFromExerciseId,
    Value<bool>? isPr,
    Value<double>? e1rm,
    Value<int?>? restTakenSec,
    Value<int?>? supersetGroup,
    Value<DateTime>? doneAt,
    Value<int>? rowid,
  }) {
    return SetLogsCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      exerciseId: exerciseId ?? this.exerciseId,
      setIndex: setIndex ?? this.setIndex,
      kg: kg ?? this.kg,
      reps: reps ?? this.reps,
      seconds: seconds ?? this.seconds,
      rpe: rpe ?? this.rpe,
      setType: setType ?? this.setType,
      rir: rir ?? this.rir,
      swappedFromExerciseId:
          swappedFromExerciseId ?? this.swappedFromExerciseId,
      isPr: isPr ?? this.isPr,
      e1rm: e1rm ?? this.e1rm,
      restTakenSec: restTakenSec ?? this.restTakenSec,
      supersetGroup: supersetGroup ?? this.supersetGroup,
      doneAt: doneAt ?? this.doneAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (setIndex.present) {
      map['set_index'] = Variable<int>(setIndex.value);
    }
    if (kg.present) {
      map['kg'] = Variable<double>(kg.value);
    }
    if (reps.present) {
      map['reps'] = Variable<int>(reps.value);
    }
    if (seconds.present) {
      map['seconds'] = Variable<int>(seconds.value);
    }
    if (rpe.present) {
      map['rpe'] = Variable<double>(rpe.value);
    }
    if (setType.present) {
      map['set_type'] = Variable<String>(setType.value);
    }
    if (rir.present) {
      map['rir'] = Variable<int>(rir.value);
    }
    if (swappedFromExerciseId.present) {
      map['swapped_from_exercise_id'] = Variable<String>(
        swappedFromExerciseId.value,
      );
    }
    if (isPr.present) {
      map['is_pr'] = Variable<bool>(isPr.value);
    }
    if (e1rm.present) {
      map['e1rm'] = Variable<double>(e1rm.value);
    }
    if (restTakenSec.present) {
      map['rest_taken_sec'] = Variable<int>(restTakenSec.value);
    }
    if (supersetGroup.present) {
      map['superset_group'] = Variable<int>(supersetGroup.value);
    }
    if (doneAt.present) {
      map['done_at'] = Variable<DateTime>(doneAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SetLogsCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('setIndex: $setIndex, ')
          ..write('kg: $kg, ')
          ..write('reps: $reps, ')
          ..write('seconds: $seconds, ')
          ..write('rpe: $rpe, ')
          ..write('setType: $setType, ')
          ..write('rir: $rir, ')
          ..write('swappedFromExerciseId: $swappedFromExerciseId, ')
          ..write('isPr: $isPr, ')
          ..write('e1rm: $e1rm, ')
          ..write('restTakenSec: $restTakenSec, ')
          ..write('supersetGroup: $supersetGroup, ')
          ..write('doneAt: $doneAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PersonalRecordsTable extends PersonalRecords
    with TableInfo<$PersonalRecordsTable, PersonalRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PersonalRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  @override
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
    'exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES exercises (id)',
    ),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<double> value = GeneratedColumn<double>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kgMeta = const VerificationMeta('kg');
  @override
  late final GeneratedColumn<double> kg = GeneratedColumn<double>(
    'kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _setLogIdMeta = const VerificationMeta(
    'setLogId',
  );
  @override
  late final GeneratedColumn<String> setLogId = GeneratedColumn<String>(
    'set_log_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES set_logs (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _achievedAtMeta = const VerificationMeta(
    'achievedAt',
  );
  @override
  late final GeneratedColumn<DateTime> achievedAt = GeneratedColumn<DateTime>(
    'achieved_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    exerciseId,
    kind,
    value,
    kg,
    setLogId,
    achievedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'personal_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<PersonalRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('kg')) {
      context.handle(_kgMeta, kg.isAcceptableOrUnknown(data['kg']!, _kgMeta));
    }
    if (data.containsKey('set_log_id')) {
      context.handle(
        _setLogIdMeta,
        setLogId.isAcceptableOrUnknown(data['set_log_id']!, _setLogIdMeta),
      );
    }
    if (data.containsKey('achieved_at')) {
      context.handle(
        _achievedAtMeta,
        achievedAt.isAcceptableOrUnknown(data['achieved_at']!, _achievedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_achievedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {exerciseId, kind, kg},
  ];
  @override
  PersonalRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PersonalRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}value'],
      )!,
      kg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kg'],
      ),
      setLogId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}set_log_id'],
      ),
      achievedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}achieved_at'],
      )!,
    );
  }

  @override
  $PersonalRecordsTable createAlias(String alias) {
    return $PersonalRecordsTable(attachedDatabase, alias);
  }
}

class PersonalRecord extends DataClass implements Insertable<PersonalRecord> {
  final String id;
  final String exerciseId;

  /// e1rm · max_kg · reps_at_kg
  final String kind;
  final double value;

  /// Solo para `reps_at_kg` (récord de repeticiones con ese peso).
  final double? kg;
  final String? setLogId;
  final DateTime achievedAt;
  const PersonalRecord({
    required this.id,
    required this.exerciseId,
    required this.kind,
    required this.value,
    this.kg,
    this.setLogId,
    required this.achievedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['exercise_id'] = Variable<String>(exerciseId);
    map['kind'] = Variable<String>(kind);
    map['value'] = Variable<double>(value);
    if (!nullToAbsent || kg != null) {
      map['kg'] = Variable<double>(kg);
    }
    if (!nullToAbsent || setLogId != null) {
      map['set_log_id'] = Variable<String>(setLogId);
    }
    map['achieved_at'] = Variable<DateTime>(achievedAt);
    return map;
  }

  PersonalRecordsCompanion toCompanion(bool nullToAbsent) {
    return PersonalRecordsCompanion(
      id: Value(id),
      exerciseId: Value(exerciseId),
      kind: Value(kind),
      value: Value(value),
      kg: kg == null && nullToAbsent ? const Value.absent() : Value(kg),
      setLogId: setLogId == null && nullToAbsent
          ? const Value.absent()
          : Value(setLogId),
      achievedAt: Value(achievedAt),
    );
  }

  factory PersonalRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PersonalRecord(
      id: serializer.fromJson<String>(json['id']),
      exerciseId: serializer.fromJson<String>(json['exerciseId']),
      kind: serializer.fromJson<String>(json['kind']),
      value: serializer.fromJson<double>(json['value']),
      kg: serializer.fromJson<double?>(json['kg']),
      setLogId: serializer.fromJson<String?>(json['setLogId']),
      achievedAt: serializer.fromJson<DateTime>(json['achievedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'exerciseId': serializer.toJson<String>(exerciseId),
      'kind': serializer.toJson<String>(kind),
      'value': serializer.toJson<double>(value),
      'kg': serializer.toJson<double?>(kg),
      'setLogId': serializer.toJson<String?>(setLogId),
      'achievedAt': serializer.toJson<DateTime>(achievedAt),
    };
  }

  PersonalRecord copyWith({
    String? id,
    String? exerciseId,
    String? kind,
    double? value,
    Value<double?> kg = const Value.absent(),
    Value<String?> setLogId = const Value.absent(),
    DateTime? achievedAt,
  }) => PersonalRecord(
    id: id ?? this.id,
    exerciseId: exerciseId ?? this.exerciseId,
    kind: kind ?? this.kind,
    value: value ?? this.value,
    kg: kg.present ? kg.value : this.kg,
    setLogId: setLogId.present ? setLogId.value : this.setLogId,
    achievedAt: achievedAt ?? this.achievedAt,
  );
  PersonalRecord copyWithCompanion(PersonalRecordsCompanion data) {
    return PersonalRecord(
      id: data.id.present ? data.id.value : this.id,
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      kind: data.kind.present ? data.kind.value : this.kind,
      value: data.value.present ? data.value.value : this.value,
      kg: data.kg.present ? data.kg.value : this.kg,
      setLogId: data.setLogId.present ? data.setLogId.value : this.setLogId,
      achievedAt: data.achievedAt.present
          ? data.achievedAt.value
          : this.achievedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PersonalRecord(')
          ..write('id: $id, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('kind: $kind, ')
          ..write('value: $value, ')
          ..write('kg: $kg, ')
          ..write('setLogId: $setLogId, ')
          ..write('achievedAt: $achievedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, exerciseId, kind, value, kg, setLogId, achievedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PersonalRecord &&
          other.id == this.id &&
          other.exerciseId == this.exerciseId &&
          other.kind == this.kind &&
          other.value == this.value &&
          other.kg == this.kg &&
          other.setLogId == this.setLogId &&
          other.achievedAt == this.achievedAt);
}

class PersonalRecordsCompanion extends UpdateCompanion<PersonalRecord> {
  final Value<String> id;
  final Value<String> exerciseId;
  final Value<String> kind;
  final Value<double> value;
  final Value<double?> kg;
  final Value<String?> setLogId;
  final Value<DateTime> achievedAt;
  final Value<int> rowid;
  const PersonalRecordsCompanion({
    this.id = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.kind = const Value.absent(),
    this.value = const Value.absent(),
    this.kg = const Value.absent(),
    this.setLogId = const Value.absent(),
    this.achievedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PersonalRecordsCompanion.insert({
    required String id,
    required String exerciseId,
    required String kind,
    required double value,
    this.kg = const Value.absent(),
    this.setLogId = const Value.absent(),
    required DateTime achievedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       exerciseId = Value(exerciseId),
       kind = Value(kind),
       value = Value(value),
       achievedAt = Value(achievedAt);
  static Insertable<PersonalRecord> custom({
    Expression<String>? id,
    Expression<String>? exerciseId,
    Expression<String>? kind,
    Expression<double>? value,
    Expression<double>? kg,
    Expression<String>? setLogId,
    Expression<DateTime>? achievedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (kind != null) 'kind': kind,
      if (value != null) 'value': value,
      if (kg != null) 'kg': kg,
      if (setLogId != null) 'set_log_id': setLogId,
      if (achievedAt != null) 'achieved_at': achievedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PersonalRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? exerciseId,
    Value<String>? kind,
    Value<double>? value,
    Value<double?>? kg,
    Value<String?>? setLogId,
    Value<DateTime>? achievedAt,
    Value<int>? rowid,
  }) {
    return PersonalRecordsCompanion(
      id: id ?? this.id,
      exerciseId: exerciseId ?? this.exerciseId,
      kind: kind ?? this.kind,
      value: value ?? this.value,
      kg: kg ?? this.kg,
      setLogId: setLogId ?? this.setLogId,
      achievedAt: achievedAt ?? this.achievedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (value.present) {
      map['value'] = Variable<double>(value.value);
    }
    if (kg.present) {
      map['kg'] = Variable<double>(kg.value);
    }
    if (setLogId.present) {
      map['set_log_id'] = Variable<String>(setLogId.value);
    }
    if (achievedAt.present) {
      map['achieved_at'] = Variable<DateTime>(achievedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PersonalRecordsCompanion(')
          ..write('id: $id, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('kind: $kind, ')
          ..write('value: $value, ')
          ..write('kg: $kg, ')
          ..write('setLogId: $setLogId, ')
          ..write('achievedAt: $achievedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AchievementsTable extends Achievements
    with TableInfo<$AchievementsTable, AchievementRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AchievementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unlockedAtMeta = const VerificationMeta(
    'unlockedAt',
  );
  @override
  late final GeneratedColumn<DateTime> unlockedAt = GeneratedColumn<DateTime>(
    'unlocked_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seenMeta = const VerificationMeta('seen');
  @override
  late final GeneratedColumn<bool> seen = GeneratedColumn<bool>(
    'seen',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("seen" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [id, unlockedAt, seen];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'achievements';
  @override
  VerificationContext validateIntegrity(
    Insertable<AchievementRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('unlocked_at')) {
      context.handle(
        _unlockedAtMeta,
        unlockedAt.isAcceptableOrUnknown(data['unlocked_at']!, _unlockedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_unlockedAtMeta);
    }
    if (data.containsKey('seen')) {
      context.handle(
        _seenMeta,
        seen.isAcceptableOrUnknown(data['seen']!, _seenMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AchievementRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AchievementRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      unlockedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}unlocked_at'],
      )!,
      seen: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}seen'],
      )!,
    );
  }

  @override
  $AchievementsTable createAlias(String alias) {
    return $AchievementsTable(attachedDatabase, alias);
  }
}

class AchievementRow extends DataClass implements Insertable<AchievementRow> {
  final String id;
  final DateTime unlockedAt;

  /// false hasta que se ha mostrado el modal F08-03 (una vez por logro).
  final bool seen;
  const AchievementRow({
    required this.id,
    required this.unlockedAt,
    required this.seen,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['unlocked_at'] = Variable<DateTime>(unlockedAt);
    map['seen'] = Variable<bool>(seen);
    return map;
  }

  AchievementsCompanion toCompanion(bool nullToAbsent) {
    return AchievementsCompanion(
      id: Value(id),
      unlockedAt: Value(unlockedAt),
      seen: Value(seen),
    );
  }

  factory AchievementRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AchievementRow(
      id: serializer.fromJson<String>(json['id']),
      unlockedAt: serializer.fromJson<DateTime>(json['unlockedAt']),
      seen: serializer.fromJson<bool>(json['seen']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'unlockedAt': serializer.toJson<DateTime>(unlockedAt),
      'seen': serializer.toJson<bool>(seen),
    };
  }

  AchievementRow copyWith({String? id, DateTime? unlockedAt, bool? seen}) =>
      AchievementRow(
        id: id ?? this.id,
        unlockedAt: unlockedAt ?? this.unlockedAt,
        seen: seen ?? this.seen,
      );
  AchievementRow copyWithCompanion(AchievementsCompanion data) {
    return AchievementRow(
      id: data.id.present ? data.id.value : this.id,
      unlockedAt: data.unlockedAt.present
          ? data.unlockedAt.value
          : this.unlockedAt,
      seen: data.seen.present ? data.seen.value : this.seen,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AchievementRow(')
          ..write('id: $id, ')
          ..write('unlockedAt: $unlockedAt, ')
          ..write('seen: $seen')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, unlockedAt, seen);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AchievementRow &&
          other.id == this.id &&
          other.unlockedAt == this.unlockedAt &&
          other.seen == this.seen);
}

class AchievementsCompanion extends UpdateCompanion<AchievementRow> {
  final Value<String> id;
  final Value<DateTime> unlockedAt;
  final Value<bool> seen;
  final Value<int> rowid;
  const AchievementsCompanion({
    this.id = const Value.absent(),
    this.unlockedAt = const Value.absent(),
    this.seen = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AchievementsCompanion.insert({
    required String id,
    required DateTime unlockedAt,
    this.seen = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       unlockedAt = Value(unlockedAt);
  static Insertable<AchievementRow> custom({
    Expression<String>? id,
    Expression<DateTime>? unlockedAt,
    Expression<bool>? seen,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (unlockedAt != null) 'unlocked_at': unlockedAt,
      if (seen != null) 'seen': seen,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AchievementsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? unlockedAt,
    Value<bool>? seen,
    Value<int>? rowid,
  }) {
    return AchievementsCompanion(
      id: id ?? this.id,
      unlockedAt: unlockedAt ?? this.unlockedAt,
      seen: seen ?? this.seen,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (unlockedAt.present) {
      map['unlocked_at'] = Variable<DateTime>(unlockedAt.value);
    }
    if (seen.present) {
      map['seen'] = Variable<bool>(seen.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AchievementsCompanion(')
          ..write('id: $id, ')
          ..write('unlockedAt: $unlockedAt, ')
          ..write('seen: $seen, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StreakFreezesTable extends StreakFreezes
    with TableInfo<$StreakFreezesTable, StreakFreeze> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StreakFreezesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _monthMeta = const VerificationMeta('month');
  @override
  late final GeneratedColumn<String> month = GeneratedColumn<String>(
    'month',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [month, date];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'streak_freezes';
  @override
  VerificationContext validateIntegrity(
    Insertable<StreakFreeze> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('month')) {
      context.handle(
        _monthMeta,
        month.isAcceptableOrUnknown(data['month']!, _monthMeta),
      );
    } else if (isInserting) {
      context.missing(_monthMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {month};
  @override
  StreakFreeze map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StreakFreeze(
      month: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}month'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
    );
  }

  @override
  $StreakFreezesTable createAlias(String alias) {
    return $StreakFreezesTable(attachedDatabase, alias);
  }
}

class StreakFreeze extends DataClass implements Insertable<StreakFreeze> {
  final String month;

  /// Día que salvó ('aaaa-mm-dd').
  final String date;
  const StreakFreeze({required this.month, required this.date});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['month'] = Variable<String>(month);
    map['date'] = Variable<String>(date);
    return map;
  }

  StreakFreezesCompanion toCompanion(bool nullToAbsent) {
    return StreakFreezesCompanion(month: Value(month), date: Value(date));
  }

  factory StreakFreeze.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StreakFreeze(
      month: serializer.fromJson<String>(json['month']),
      date: serializer.fromJson<String>(json['date']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'month': serializer.toJson<String>(month),
      'date': serializer.toJson<String>(date),
    };
  }

  StreakFreeze copyWith({String? month, String? date}) =>
      StreakFreeze(month: month ?? this.month, date: date ?? this.date);
  StreakFreeze copyWithCompanion(StreakFreezesCompanion data) {
    return StreakFreeze(
      month: data.month.present ? data.month.value : this.month,
      date: data.date.present ? data.date.value : this.date,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StreakFreeze(')
          ..write('month: $month, ')
          ..write('date: $date')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(month, date);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StreakFreeze &&
          other.month == this.month &&
          other.date == this.date);
}

class StreakFreezesCompanion extends UpdateCompanion<StreakFreeze> {
  final Value<String> month;
  final Value<String> date;
  final Value<int> rowid;
  const StreakFreezesCompanion({
    this.month = const Value.absent(),
    this.date = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StreakFreezesCompanion.insert({
    required String month,
    required String date,
    this.rowid = const Value.absent(),
  }) : month = Value(month),
       date = Value(date);
  static Insertable<StreakFreeze> custom({
    Expression<String>? month,
    Expression<String>? date,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (month != null) 'month': month,
      if (date != null) 'date': date,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StreakFreezesCompanion copyWith({
    Value<String>? month,
    Value<String>? date,
    Value<int>? rowid,
  }) {
    return StreakFreezesCompanion(
      month: month ?? this.month,
      date: date ?? this.date,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (month.present) {
      map['month'] = Variable<String>(month.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StreakFreezesCompanion(')
          ..write('month: $month, ')
          ..write('date: $date, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BodyWeightsTable extends BodyWeights
    with TableInfo<$BodyWeightsTable, BodyWeight> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BodyWeightsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kgMeta = const VerificationMeta('kg');
  @override
  late final GeneratedColumn<double> kg = GeneratedColumn<double>(
    'kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [date, kg];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'body_weights';
  @override
  VerificationContext validateIntegrity(
    Insertable<BodyWeight> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('kg')) {
      context.handle(_kgMeta, kg.isAcceptableOrUnknown(data['kg']!, _kgMeta));
    } else if (isInserting) {
      context.missing(_kgMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {date};
  @override
  BodyWeight map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BodyWeight(
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      kg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kg'],
      )!,
    );
  }

  @override
  $BodyWeightsTable createAlias(String alias) {
    return $BodyWeightsTable(attachedDatabase, alias);
  }
}

class BodyWeight extends DataClass implements Insertable<BodyWeight> {
  final String date;
  final double kg;
  const BodyWeight({required this.date, required this.kg});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['date'] = Variable<String>(date);
    map['kg'] = Variable<double>(kg);
    return map;
  }

  BodyWeightsCompanion toCompanion(bool nullToAbsent) {
    return BodyWeightsCompanion(date: Value(date), kg: Value(kg));
  }

  factory BodyWeight.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BodyWeight(
      date: serializer.fromJson<String>(json['date']),
      kg: serializer.fromJson<double>(json['kg']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'date': serializer.toJson<String>(date),
      'kg': serializer.toJson<double>(kg),
    };
  }

  BodyWeight copyWith({String? date, double? kg}) =>
      BodyWeight(date: date ?? this.date, kg: kg ?? this.kg);
  BodyWeight copyWithCompanion(BodyWeightsCompanion data) {
    return BodyWeight(
      date: data.date.present ? data.date.value : this.date,
      kg: data.kg.present ? data.kg.value : this.kg,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BodyWeight(')
          ..write('date: $date, ')
          ..write('kg: $kg')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(date, kg);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BodyWeight && other.date == this.date && other.kg == this.kg);
}

class BodyWeightsCompanion extends UpdateCompanion<BodyWeight> {
  final Value<String> date;
  final Value<double> kg;
  final Value<int> rowid;
  const BodyWeightsCompanion({
    this.date = const Value.absent(),
    this.kg = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BodyWeightsCompanion.insert({
    required String date,
    required double kg,
    this.rowid = const Value.absent(),
  }) : date = Value(date),
       kg = Value(kg);
  static Insertable<BodyWeight> custom({
    Expression<String>? date,
    Expression<double>? kg,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (date != null) 'date': date,
      if (kg != null) 'kg': kg,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BodyWeightsCompanion copyWith({
    Value<String>? date,
    Value<double>? kg,
    Value<int>? rowid,
  }) {
    return BodyWeightsCompanion(
      date: date ?? this.date,
      kg: kg ?? this.kg,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (kg.present) {
      map['kg'] = Variable<double>(kg.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BodyWeightsCompanion(')
          ..write('date: $date, ')
          ..write('kg: $kg, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MeasurementsTable extends Measurements
    with TableInfo<$MeasurementsTable, Measurement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MeasurementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _partMeta = const VerificationMeta('part');
  @override
  late final GeneratedColumn<String> part = GeneratedColumn<String>(
    'part',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cmMeta = const VerificationMeta('cm');
  @override
  late final GeneratedColumn<double> cm = GeneratedColumn<double>(
    'cm',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [date, part, cm];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'measurements';
  @override
  VerificationContext validateIntegrity(
    Insertable<Measurement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('part')) {
      context.handle(
        _partMeta,
        part.isAcceptableOrUnknown(data['part']!, _partMeta),
      );
    } else if (isInserting) {
      context.missing(_partMeta);
    }
    if (data.containsKey('cm')) {
      context.handle(_cmMeta, cm.isAcceptableOrUnknown(data['cm']!, _cmMeta));
    } else if (isInserting) {
      context.missing(_cmMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {part, date};
  @override
  Measurement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Measurement(
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      part: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}part'],
      )!,
      cm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cm'],
      )!,
    );
  }

  @override
  $MeasurementsTable createAlias(String alias) {
    return $MeasurementsTable(attachedDatabase, alias);
  }
}

class Measurement extends DataClass implements Insertable<Measurement> {
  final String date;
  final String part;
  final double cm;
  const Measurement({required this.date, required this.part, required this.cm});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['date'] = Variable<String>(date);
    map['part'] = Variable<String>(part);
    map['cm'] = Variable<double>(cm);
    return map;
  }

  MeasurementsCompanion toCompanion(bool nullToAbsent) {
    return MeasurementsCompanion(
      date: Value(date),
      part: Value(part),
      cm: Value(cm),
    );
  }

  factory Measurement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Measurement(
      date: serializer.fromJson<String>(json['date']),
      part: serializer.fromJson<String>(json['part']),
      cm: serializer.fromJson<double>(json['cm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'date': serializer.toJson<String>(date),
      'part': serializer.toJson<String>(part),
      'cm': serializer.toJson<double>(cm),
    };
  }

  Measurement copyWith({String? date, String? part, double? cm}) => Measurement(
    date: date ?? this.date,
    part: part ?? this.part,
    cm: cm ?? this.cm,
  );
  Measurement copyWithCompanion(MeasurementsCompanion data) {
    return Measurement(
      date: data.date.present ? data.date.value : this.date,
      part: data.part.present ? data.part.value : this.part,
      cm: data.cm.present ? data.cm.value : this.cm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Measurement(')
          ..write('date: $date, ')
          ..write('part: $part, ')
          ..write('cm: $cm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(date, part, cm);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Measurement &&
          other.date == this.date &&
          other.part == this.part &&
          other.cm == this.cm);
}

class MeasurementsCompanion extends UpdateCompanion<Measurement> {
  final Value<String> date;
  final Value<String> part;
  final Value<double> cm;
  final Value<int> rowid;
  const MeasurementsCompanion({
    this.date = const Value.absent(),
    this.part = const Value.absent(),
    this.cm = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MeasurementsCompanion.insert({
    required String date,
    required String part,
    required double cm,
    this.rowid = const Value.absent(),
  }) : date = Value(date),
       part = Value(part),
       cm = Value(cm);
  static Insertable<Measurement> custom({
    Expression<String>? date,
    Expression<String>? part,
    Expression<double>? cm,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (date != null) 'date': date,
      if (part != null) 'part': part,
      if (cm != null) 'cm': cm,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MeasurementsCompanion copyWith({
    Value<String>? date,
    Value<String>? part,
    Value<double>? cm,
    Value<int>? rowid,
  }) {
    return MeasurementsCompanion(
      date: date ?? this.date,
      part: part ?? this.part,
      cm: cm ?? this.cm,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (part.present) {
      map['part'] = Variable<String>(part.value);
    }
    if (cm.present) {
      map['cm'] = Variable<double>(cm.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MeasurementsCompanion(')
          ..write('date: $date, ')
          ..write('part: $part, ')
          ..write('cm: $cm, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProgressPhotosTable extends ProgressPhotos
    with TableInfo<$ProgressPhotosTable, ProgressPhoto> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProgressPhotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fileNameMeta = const VerificationMeta(
    'fileName',
  );
  @override
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
    'file_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _poseMeta = const VerificationMeta('pose');
  @override
  late final GeneratedColumn<String> pose = GeneratedColumn<String>(
    'pose',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, date, fileName, pose, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'progress_photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProgressPhoto> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('file_name')) {
      context.handle(
        _fileNameMeta,
        fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fileNameMeta);
    }
    if (data.containsKey('pose')) {
      context.handle(
        _poseMeta,
        pose.isAcceptableOrUnknown(data['pose']!, _poseMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProgressPhoto map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProgressPhoto(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      fileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_name'],
      )!,
      pose: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pose'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ProgressPhotosTable createAlias(String alias) {
    return $ProgressPhotosTable(attachedDatabase, alias);
  }
}

class ProgressPhoto extends DataClass implements Insertable<ProgressPhoto> {
  final String id;
  final String date;
  final String fileName;
  final String? pose;
  final DateTime createdAt;
  const ProgressPhoto({
    required this.id,
    required this.date,
    required this.fileName,
    this.pose,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['date'] = Variable<String>(date);
    map['file_name'] = Variable<String>(fileName);
    if (!nullToAbsent || pose != null) {
      map['pose'] = Variable<String>(pose);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ProgressPhotosCompanion toCompanion(bool nullToAbsent) {
    return ProgressPhotosCompanion(
      id: Value(id),
      date: Value(date),
      fileName: Value(fileName),
      pose: pose == null && nullToAbsent ? const Value.absent() : Value(pose),
      createdAt: Value(createdAt),
    );
  }

  factory ProgressPhoto.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProgressPhoto(
      id: serializer.fromJson<String>(json['id']),
      date: serializer.fromJson<String>(json['date']),
      fileName: serializer.fromJson<String>(json['fileName']),
      pose: serializer.fromJson<String?>(json['pose']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'date': serializer.toJson<String>(date),
      'fileName': serializer.toJson<String>(fileName),
      'pose': serializer.toJson<String?>(pose),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ProgressPhoto copyWith({
    String? id,
    String? date,
    String? fileName,
    Value<String?> pose = const Value.absent(),
    DateTime? createdAt,
  }) => ProgressPhoto(
    id: id ?? this.id,
    date: date ?? this.date,
    fileName: fileName ?? this.fileName,
    pose: pose.present ? pose.value : this.pose,
    createdAt: createdAt ?? this.createdAt,
  );
  ProgressPhoto copyWithCompanion(ProgressPhotosCompanion data) {
    return ProgressPhoto(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      pose: data.pose.present ? data.pose.value : this.pose,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProgressPhoto(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('fileName: $fileName, ')
          ..write('pose: $pose, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, date, fileName, pose, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProgressPhoto &&
          other.id == this.id &&
          other.date == this.date &&
          other.fileName == this.fileName &&
          other.pose == this.pose &&
          other.createdAt == this.createdAt);
}

class ProgressPhotosCompanion extends UpdateCompanion<ProgressPhoto> {
  final Value<String> id;
  final Value<String> date;
  final Value<String> fileName;
  final Value<String?> pose;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ProgressPhotosCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.fileName = const Value.absent(),
    this.pose = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProgressPhotosCompanion.insert({
    required String id,
    required String date,
    required String fileName,
    this.pose = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       date = Value(date),
       fileName = Value(fileName);
  static Insertable<ProgressPhoto> custom({
    Expression<String>? id,
    Expression<String>? date,
    Expression<String>? fileName,
    Expression<String>? pose,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (fileName != null) 'file_name': fileName,
      if (pose != null) 'pose': pose,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProgressPhotosCompanion copyWith({
    Value<String>? id,
    Value<String>? date,
    Value<String>? fileName,
    Value<String?>? pose,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ProgressPhotosCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      fileName: fileName ?? this.fileName,
      pose: pose ?? this.pose,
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
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (pose.present) {
      map['pose'] = Variable<String>(pose.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProgressPhotosCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('fileName: $fileName, ')
          ..write('pose: $pose, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NotificationPrefsTableTable extends NotificationPrefsTable
    with TableInfo<$NotificationPrefsTableTable, NotificationPrefs> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NotificationPrefsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('me'),
  );
  static const VerificationMeta _presetMeta = const VerificationMeta('preset');
  @override
  late final GeneratedColumn<String> preset = GeneratedColumn<String>(
    'preset',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('normal'),
  );
  static const VerificationMeta _typesJsonMeta = const VerificationMeta(
    'typesJson',
  );
  @override
  late final GeneratedColumn<String> typesJson = GeneratedColumn<String>(
    'types_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('["reminder","rest","streak","pr"]'),
  );
  static const VerificationMeta _reminderDaysJsonMeta = const VerificationMeta(
    'reminderDaysJson',
  );
  @override
  late final GeneratedColumn<String> reminderDaysJson = GeneratedColumn<String>(
    'reminder_days_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _reminderTimeMeta = const VerificationMeta(
    'reminderTime',
  );
  @override
  late final GeneratedColumn<String> reminderTime = GeneratedColumn<String>(
    'reminder_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('18:30'),
  );
  static const VerificationMeta _quietEnabledMeta = const VerificationMeta(
    'quietEnabled',
  );
  @override
  late final GeneratedColumn<bool> quietEnabled = GeneratedColumn<bool>(
    'quiet_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("quiet_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _quietStartMeta = const VerificationMeta(
    'quietStart',
  );
  @override
  late final GeneratedColumn<String> quietStart = GeneratedColumn<String>(
    'quiet_start',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('22:30'),
  );
  static const VerificationMeta _quietEndMeta = const VerificationMeta(
    'quietEnd',
  );
  @override
  late final GeneratedColumn<String> quietEnd = GeneratedColumn<String>(
    'quiet_end',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('07:00'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    preset,
    typesJson,
    reminderDaysJson,
    reminderTime,
    quietEnabled,
    quietStart,
    quietEnd,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'notification_prefs';
  @override
  VerificationContext validateIntegrity(
    Insertable<NotificationPrefs> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('preset')) {
      context.handle(
        _presetMeta,
        preset.isAcceptableOrUnknown(data['preset']!, _presetMeta),
      );
    }
    if (data.containsKey('types_json')) {
      context.handle(
        _typesJsonMeta,
        typesJson.isAcceptableOrUnknown(data['types_json']!, _typesJsonMeta),
      );
    }
    if (data.containsKey('reminder_days_json')) {
      context.handle(
        _reminderDaysJsonMeta,
        reminderDaysJson.isAcceptableOrUnknown(
          data['reminder_days_json']!,
          _reminderDaysJsonMeta,
        ),
      );
    }
    if (data.containsKey('reminder_time')) {
      context.handle(
        _reminderTimeMeta,
        reminderTime.isAcceptableOrUnknown(
          data['reminder_time']!,
          _reminderTimeMeta,
        ),
      );
    }
    if (data.containsKey('quiet_enabled')) {
      context.handle(
        _quietEnabledMeta,
        quietEnabled.isAcceptableOrUnknown(
          data['quiet_enabled']!,
          _quietEnabledMeta,
        ),
      );
    }
    if (data.containsKey('quiet_start')) {
      context.handle(
        _quietStartMeta,
        quietStart.isAcceptableOrUnknown(data['quiet_start']!, _quietStartMeta),
      );
    }
    if (data.containsKey('quiet_end')) {
      context.handle(
        _quietEndMeta,
        quietEnd.isAcceptableOrUnknown(data['quiet_end']!, _quietEndMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NotificationPrefs map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NotificationPrefs(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      preset: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preset'],
      )!,
      typesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}types_json'],
      )!,
      reminderDaysJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reminder_days_json'],
      )!,
      reminderTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reminder_time'],
      )!,
      quietEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}quiet_enabled'],
      )!,
      quietStart: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}quiet_start'],
      )!,
      quietEnd: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}quiet_end'],
      )!,
    );
  }

  @override
  $NotificationPrefsTableTable createAlias(String alias) {
    return $NotificationPrefsTableTable(attachedDatabase, alias);
  }
}

class NotificationPrefs extends DataClass
    implements Insertable<NotificationPrefs> {
  final String id;

  /// few · normal · all · custom
  final String preset;

  /// Tipos activos: reminder, rest, streak, pr, weekly, recovery.
  final String typesJson;

  /// Días del recordatorio (1 = lunes). Vacío = los días con rutina en el plan.
  final String reminderDaysJson;
  final String reminderTime;
  final bool quietEnabled;
  final String quietStart;
  final String quietEnd;
  const NotificationPrefs({
    required this.id,
    required this.preset,
    required this.typesJson,
    required this.reminderDaysJson,
    required this.reminderTime,
    required this.quietEnabled,
    required this.quietStart,
    required this.quietEnd,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['preset'] = Variable<String>(preset);
    map['types_json'] = Variable<String>(typesJson);
    map['reminder_days_json'] = Variable<String>(reminderDaysJson);
    map['reminder_time'] = Variable<String>(reminderTime);
    map['quiet_enabled'] = Variable<bool>(quietEnabled);
    map['quiet_start'] = Variable<String>(quietStart);
    map['quiet_end'] = Variable<String>(quietEnd);
    return map;
  }

  NotificationPrefsTableCompanion toCompanion(bool nullToAbsent) {
    return NotificationPrefsTableCompanion(
      id: Value(id),
      preset: Value(preset),
      typesJson: Value(typesJson),
      reminderDaysJson: Value(reminderDaysJson),
      reminderTime: Value(reminderTime),
      quietEnabled: Value(quietEnabled),
      quietStart: Value(quietStart),
      quietEnd: Value(quietEnd),
    );
  }

  factory NotificationPrefs.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NotificationPrefs(
      id: serializer.fromJson<String>(json['id']),
      preset: serializer.fromJson<String>(json['preset']),
      typesJson: serializer.fromJson<String>(json['typesJson']),
      reminderDaysJson: serializer.fromJson<String>(json['reminderDaysJson']),
      reminderTime: serializer.fromJson<String>(json['reminderTime']),
      quietEnabled: serializer.fromJson<bool>(json['quietEnabled']),
      quietStart: serializer.fromJson<String>(json['quietStart']),
      quietEnd: serializer.fromJson<String>(json['quietEnd']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'preset': serializer.toJson<String>(preset),
      'typesJson': serializer.toJson<String>(typesJson),
      'reminderDaysJson': serializer.toJson<String>(reminderDaysJson),
      'reminderTime': serializer.toJson<String>(reminderTime),
      'quietEnabled': serializer.toJson<bool>(quietEnabled),
      'quietStart': serializer.toJson<String>(quietStart),
      'quietEnd': serializer.toJson<String>(quietEnd),
    };
  }

  NotificationPrefs copyWith({
    String? id,
    String? preset,
    String? typesJson,
    String? reminderDaysJson,
    String? reminderTime,
    bool? quietEnabled,
    String? quietStart,
    String? quietEnd,
  }) => NotificationPrefs(
    id: id ?? this.id,
    preset: preset ?? this.preset,
    typesJson: typesJson ?? this.typesJson,
    reminderDaysJson: reminderDaysJson ?? this.reminderDaysJson,
    reminderTime: reminderTime ?? this.reminderTime,
    quietEnabled: quietEnabled ?? this.quietEnabled,
    quietStart: quietStart ?? this.quietStart,
    quietEnd: quietEnd ?? this.quietEnd,
  );
  NotificationPrefs copyWithCompanion(NotificationPrefsTableCompanion data) {
    return NotificationPrefs(
      id: data.id.present ? data.id.value : this.id,
      preset: data.preset.present ? data.preset.value : this.preset,
      typesJson: data.typesJson.present ? data.typesJson.value : this.typesJson,
      reminderDaysJson: data.reminderDaysJson.present
          ? data.reminderDaysJson.value
          : this.reminderDaysJson,
      reminderTime: data.reminderTime.present
          ? data.reminderTime.value
          : this.reminderTime,
      quietEnabled: data.quietEnabled.present
          ? data.quietEnabled.value
          : this.quietEnabled,
      quietStart: data.quietStart.present
          ? data.quietStart.value
          : this.quietStart,
      quietEnd: data.quietEnd.present ? data.quietEnd.value : this.quietEnd,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NotificationPrefs(')
          ..write('id: $id, ')
          ..write('preset: $preset, ')
          ..write('typesJson: $typesJson, ')
          ..write('reminderDaysJson: $reminderDaysJson, ')
          ..write('reminderTime: $reminderTime, ')
          ..write('quietEnabled: $quietEnabled, ')
          ..write('quietStart: $quietStart, ')
          ..write('quietEnd: $quietEnd')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    preset,
    typesJson,
    reminderDaysJson,
    reminderTime,
    quietEnabled,
    quietStart,
    quietEnd,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NotificationPrefs &&
          other.id == this.id &&
          other.preset == this.preset &&
          other.typesJson == this.typesJson &&
          other.reminderDaysJson == this.reminderDaysJson &&
          other.reminderTime == this.reminderTime &&
          other.quietEnabled == this.quietEnabled &&
          other.quietStart == this.quietStart &&
          other.quietEnd == this.quietEnd);
}

class NotificationPrefsTableCompanion
    extends UpdateCompanion<NotificationPrefs> {
  final Value<String> id;
  final Value<String> preset;
  final Value<String> typesJson;
  final Value<String> reminderDaysJson;
  final Value<String> reminderTime;
  final Value<bool> quietEnabled;
  final Value<String> quietStart;
  final Value<String> quietEnd;
  final Value<int> rowid;
  const NotificationPrefsTableCompanion({
    this.id = const Value.absent(),
    this.preset = const Value.absent(),
    this.typesJson = const Value.absent(),
    this.reminderDaysJson = const Value.absent(),
    this.reminderTime = const Value.absent(),
    this.quietEnabled = const Value.absent(),
    this.quietStart = const Value.absent(),
    this.quietEnd = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NotificationPrefsTableCompanion.insert({
    this.id = const Value.absent(),
    this.preset = const Value.absent(),
    this.typesJson = const Value.absent(),
    this.reminderDaysJson = const Value.absent(),
    this.reminderTime = const Value.absent(),
    this.quietEnabled = const Value.absent(),
    this.quietStart = const Value.absent(),
    this.quietEnd = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  static Insertable<NotificationPrefs> custom({
    Expression<String>? id,
    Expression<String>? preset,
    Expression<String>? typesJson,
    Expression<String>? reminderDaysJson,
    Expression<String>? reminderTime,
    Expression<bool>? quietEnabled,
    Expression<String>? quietStart,
    Expression<String>? quietEnd,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (preset != null) 'preset': preset,
      if (typesJson != null) 'types_json': typesJson,
      if (reminderDaysJson != null) 'reminder_days_json': reminderDaysJson,
      if (reminderTime != null) 'reminder_time': reminderTime,
      if (quietEnabled != null) 'quiet_enabled': quietEnabled,
      if (quietStart != null) 'quiet_start': quietStart,
      if (quietEnd != null) 'quiet_end': quietEnd,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NotificationPrefsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? preset,
    Value<String>? typesJson,
    Value<String>? reminderDaysJson,
    Value<String>? reminderTime,
    Value<bool>? quietEnabled,
    Value<String>? quietStart,
    Value<String>? quietEnd,
    Value<int>? rowid,
  }) {
    return NotificationPrefsTableCompanion(
      id: id ?? this.id,
      preset: preset ?? this.preset,
      typesJson: typesJson ?? this.typesJson,
      reminderDaysJson: reminderDaysJson ?? this.reminderDaysJson,
      reminderTime: reminderTime ?? this.reminderTime,
      quietEnabled: quietEnabled ?? this.quietEnabled,
      quietStart: quietStart ?? this.quietStart,
      quietEnd: quietEnd ?? this.quietEnd,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (preset.present) {
      map['preset'] = Variable<String>(preset.value);
    }
    if (typesJson.present) {
      map['types_json'] = Variable<String>(typesJson.value);
    }
    if (reminderDaysJson.present) {
      map['reminder_days_json'] = Variable<String>(reminderDaysJson.value);
    }
    if (reminderTime.present) {
      map['reminder_time'] = Variable<String>(reminderTime.value);
    }
    if (quietEnabled.present) {
      map['quiet_enabled'] = Variable<bool>(quietEnabled.value);
    }
    if (quietStart.present) {
      map['quiet_start'] = Variable<String>(quietStart.value);
    }
    if (quietEnd.present) {
      map['quiet_end'] = Variable<String>(quietEnd.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NotificationPrefsTableCompanion(')
          ..write('id: $id, ')
          ..write('preset: $preset, ')
          ..write('typesJson: $typesJson, ')
          ..write('reminderDaysJson: $reminderDaysJson, ')
          ..write('reminderTime: $reminderTime, ')
          ..write('quietEnabled: $quietEnabled, ')
          ..write('quietStart: $quietStart, ')
          ..write('quietEnd: $quietEnd, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlanEnrollmentsTable extends PlanEnrollments
    with TableInfo<$PlanEnrollmentsTable, PlanEnrollment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlanEnrollmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _planIdMeta = const VerificationMeta('planId');
  @override
  late final GeneratedColumn<String> planId = GeneratedColumn<String>(
    'plan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES plans (id) ON DELETE CASCADE',
    ),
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
  static const VerificationMeta _currentWeekMeta = const VerificationMeta(
    'currentWeek',
  );
  @override
  late final GeneratedColumn<int> currentWeek = GeneratedColumn<int>(
    'current_week',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _previousPlanJsonMeta = const VerificationMeta(
    'previousPlanJson',
  );
  @override
  late final GeneratedColumn<String> previousPlanJson = GeneratedColumn<String>(
    'previous_plan_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastProgressJsonMeta = const VerificationMeta(
    'lastProgressJson',
  );
  @override
  late final GeneratedColumn<String> lastProgressJson = GeneratedColumn<String>(
    'last_progress_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    planId,
    startDate,
    currentWeek,
    active,
    endedAt,
    previousPlanJson,
    lastProgressJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'plan_enrollments';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlanEnrollment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('plan_id')) {
      context.handle(
        _planIdMeta,
        planId.isAcceptableOrUnknown(data['plan_id']!, _planIdMeta),
      );
    } else if (isInserting) {
      context.missing(_planIdMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('current_week')) {
      context.handle(
        _currentWeekMeta,
        currentWeek.isAcceptableOrUnknown(
          data['current_week']!,
          _currentWeekMeta,
        ),
      );
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('previous_plan_json')) {
      context.handle(
        _previousPlanJsonMeta,
        previousPlanJson.isAcceptableOrUnknown(
          data['previous_plan_json']!,
          _previousPlanJsonMeta,
        ),
      );
    }
    if (data.containsKey('last_progress_json')) {
      context.handle(
        _lastProgressJsonMeta,
        lastProgressJson.isAcceptableOrUnknown(
          data['last_progress_json']!,
          _lastProgressJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlanEnrollment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlanEnrollment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      planId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_id'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_date'],
      )!,
      currentWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_week'],
      )!,
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
      previousPlanJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}previous_plan_json'],
      ),
      lastProgressJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_progress_json'],
      ),
    );
  }

  @override
  $PlanEnrollmentsTable createAlias(String alias) {
    return $PlanEnrollmentsTable(attachedDatabase, alias);
  }
}

class PlanEnrollment extends DataClass implements Insertable<PlanEnrollment> {
  final String id;
  final String planId;

  /// 'aaaa-mm-dd' local (lunes de la semana 1).
  final String startDate;
  final int currentWeek;
  final bool active;
  final DateTime? endedAt;

  /// Planificador anterior (para restaurarlo al abandonar con DESHACER).
  final String? previousPlanJson;

  /// Última subida aplicada: `{"week":2,"up":3,"kg":2.5}` (banner de F11-03).
  final String? lastProgressJson;
  const PlanEnrollment({
    required this.id,
    required this.planId,
    required this.startDate,
    required this.currentWeek,
    required this.active,
    this.endedAt,
    this.previousPlanJson,
    this.lastProgressJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['plan_id'] = Variable<String>(planId);
    map['start_date'] = Variable<String>(startDate);
    map['current_week'] = Variable<int>(currentWeek);
    map['active'] = Variable<bool>(active);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    if (!nullToAbsent || previousPlanJson != null) {
      map['previous_plan_json'] = Variable<String>(previousPlanJson);
    }
    if (!nullToAbsent || lastProgressJson != null) {
      map['last_progress_json'] = Variable<String>(lastProgressJson);
    }
    return map;
  }

  PlanEnrollmentsCompanion toCompanion(bool nullToAbsent) {
    return PlanEnrollmentsCompanion(
      id: Value(id),
      planId: Value(planId),
      startDate: Value(startDate),
      currentWeek: Value(currentWeek),
      active: Value(active),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      previousPlanJson: previousPlanJson == null && nullToAbsent
          ? const Value.absent()
          : Value(previousPlanJson),
      lastProgressJson: lastProgressJson == null && nullToAbsent
          ? const Value.absent()
          : Value(lastProgressJson),
    );
  }

  factory PlanEnrollment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlanEnrollment(
      id: serializer.fromJson<String>(json['id']),
      planId: serializer.fromJson<String>(json['planId']),
      startDate: serializer.fromJson<String>(json['startDate']),
      currentWeek: serializer.fromJson<int>(json['currentWeek']),
      active: serializer.fromJson<bool>(json['active']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      previousPlanJson: serializer.fromJson<String?>(json['previousPlanJson']),
      lastProgressJson: serializer.fromJson<String?>(json['lastProgressJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'planId': serializer.toJson<String>(planId),
      'startDate': serializer.toJson<String>(startDate),
      'currentWeek': serializer.toJson<int>(currentWeek),
      'active': serializer.toJson<bool>(active),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'previousPlanJson': serializer.toJson<String?>(previousPlanJson),
      'lastProgressJson': serializer.toJson<String?>(lastProgressJson),
    };
  }

  PlanEnrollment copyWith({
    String? id,
    String? planId,
    String? startDate,
    int? currentWeek,
    bool? active,
    Value<DateTime?> endedAt = const Value.absent(),
    Value<String?> previousPlanJson = const Value.absent(),
    Value<String?> lastProgressJson = const Value.absent(),
  }) => PlanEnrollment(
    id: id ?? this.id,
    planId: planId ?? this.planId,
    startDate: startDate ?? this.startDate,
    currentWeek: currentWeek ?? this.currentWeek,
    active: active ?? this.active,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    previousPlanJson: previousPlanJson.present
        ? previousPlanJson.value
        : this.previousPlanJson,
    lastProgressJson: lastProgressJson.present
        ? lastProgressJson.value
        : this.lastProgressJson,
  );
  PlanEnrollment copyWithCompanion(PlanEnrollmentsCompanion data) {
    return PlanEnrollment(
      id: data.id.present ? data.id.value : this.id,
      planId: data.planId.present ? data.planId.value : this.planId,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      currentWeek: data.currentWeek.present
          ? data.currentWeek.value
          : this.currentWeek,
      active: data.active.present ? data.active.value : this.active,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      previousPlanJson: data.previousPlanJson.present
          ? data.previousPlanJson.value
          : this.previousPlanJson,
      lastProgressJson: data.lastProgressJson.present
          ? data.lastProgressJson.value
          : this.lastProgressJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlanEnrollment(')
          ..write('id: $id, ')
          ..write('planId: $planId, ')
          ..write('startDate: $startDate, ')
          ..write('currentWeek: $currentWeek, ')
          ..write('active: $active, ')
          ..write('endedAt: $endedAt, ')
          ..write('previousPlanJson: $previousPlanJson, ')
          ..write('lastProgressJson: $lastProgressJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    planId,
    startDate,
    currentWeek,
    active,
    endedAt,
    previousPlanJson,
    lastProgressJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlanEnrollment &&
          other.id == this.id &&
          other.planId == this.planId &&
          other.startDate == this.startDate &&
          other.currentWeek == this.currentWeek &&
          other.active == this.active &&
          other.endedAt == this.endedAt &&
          other.previousPlanJson == this.previousPlanJson &&
          other.lastProgressJson == this.lastProgressJson);
}

class PlanEnrollmentsCompanion extends UpdateCompanion<PlanEnrollment> {
  final Value<String> id;
  final Value<String> planId;
  final Value<String> startDate;
  final Value<int> currentWeek;
  final Value<bool> active;
  final Value<DateTime?> endedAt;
  final Value<String?> previousPlanJson;
  final Value<String?> lastProgressJson;
  final Value<int> rowid;
  const PlanEnrollmentsCompanion({
    this.id = const Value.absent(),
    this.planId = const Value.absent(),
    this.startDate = const Value.absent(),
    this.currentWeek = const Value.absent(),
    this.active = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.previousPlanJson = const Value.absent(),
    this.lastProgressJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlanEnrollmentsCompanion.insert({
    required String id,
    required String planId,
    required String startDate,
    this.currentWeek = const Value.absent(),
    this.active = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.previousPlanJson = const Value.absent(),
    this.lastProgressJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       planId = Value(planId),
       startDate = Value(startDate);
  static Insertable<PlanEnrollment> custom({
    Expression<String>? id,
    Expression<String>? planId,
    Expression<String>? startDate,
    Expression<int>? currentWeek,
    Expression<bool>? active,
    Expression<DateTime>? endedAt,
    Expression<String>? previousPlanJson,
    Expression<String>? lastProgressJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (planId != null) 'plan_id': planId,
      if (startDate != null) 'start_date': startDate,
      if (currentWeek != null) 'current_week': currentWeek,
      if (active != null) 'active': active,
      if (endedAt != null) 'ended_at': endedAt,
      if (previousPlanJson != null) 'previous_plan_json': previousPlanJson,
      if (lastProgressJson != null) 'last_progress_json': lastProgressJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlanEnrollmentsCompanion copyWith({
    Value<String>? id,
    Value<String>? planId,
    Value<String>? startDate,
    Value<int>? currentWeek,
    Value<bool>? active,
    Value<DateTime?>? endedAt,
    Value<String?>? previousPlanJson,
    Value<String?>? lastProgressJson,
    Value<int>? rowid,
  }) {
    return PlanEnrollmentsCompanion(
      id: id ?? this.id,
      planId: planId ?? this.planId,
      startDate: startDate ?? this.startDate,
      currentWeek: currentWeek ?? this.currentWeek,
      active: active ?? this.active,
      endedAt: endedAt ?? this.endedAt,
      previousPlanJson: previousPlanJson ?? this.previousPlanJson,
      lastProgressJson: lastProgressJson ?? this.lastProgressJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (planId.present) {
      map['plan_id'] = Variable<String>(planId.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (currentWeek.present) {
      map['current_week'] = Variable<int>(currentWeek.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (previousPlanJson.present) {
      map['previous_plan_json'] = Variable<String>(previousPlanJson.value);
    }
    if (lastProgressJson.present) {
      map['last_progress_json'] = Variable<String>(lastProgressJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlanEnrollmentsCompanion(')
          ..write('id: $id, ')
          ..write('planId: $planId, ')
          ..write('startDate: $startDate, ')
          ..write('currentWeek: $currentWeek, ')
          ..write('active: $active, ')
          ..write('endedAt: $endedAt, ')
          ..write('previousPlanJson: $previousPlanJson, ')
          ..write('lastProgressJson: $lastProgressJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GymModeSettingsTableTable extends GymModeSettingsTable
    with TableInfo<$GymModeSettingsTableTable, GymModeSettings> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GymModeSettingsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('me'),
  );
  static const VerificationMeta _keepScreenOnMeta = const VerificationMeta(
    'keepScreenOn',
  );
  @override
  late final GeneratedColumn<bool> keepScreenOn = GeneratedColumn<bool>(
    'keep_screen_on',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("keep_screen_on" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _hapticsMeta = const VerificationMeta(
    'haptics',
  );
  @override
  late final GeneratedColumn<bool> haptics = GeneratedColumn<bool>(
    'haptics',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("haptics" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _soundMeta = const VerificationMeta('sound');
  @override
  late final GeneratedColumn<bool> sound = GeneratedColumn<bool>(
    'sound',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sound" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _autoLockMeta = const VerificationMeta(
    'autoLock',
  );
  @override
  late final GeneratedColumn<bool> autoLock = GeneratedColumn<bool>(
    'auto_lock',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("auto_lock" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _handMeta = const VerificationMeta('hand');
  @override
  late final GeneratedColumn<String> hand = GeneratedColumn<String>(
    'hand',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('right'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    keepScreenOn,
    haptics,
    sound,
    autoLock,
    hand,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'gym_mode_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<GymModeSettings> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('keep_screen_on')) {
      context.handle(
        _keepScreenOnMeta,
        keepScreenOn.isAcceptableOrUnknown(
          data['keep_screen_on']!,
          _keepScreenOnMeta,
        ),
      );
    }
    if (data.containsKey('haptics')) {
      context.handle(
        _hapticsMeta,
        haptics.isAcceptableOrUnknown(data['haptics']!, _hapticsMeta),
      );
    }
    if (data.containsKey('sound')) {
      context.handle(
        _soundMeta,
        sound.isAcceptableOrUnknown(data['sound']!, _soundMeta),
      );
    }
    if (data.containsKey('auto_lock')) {
      context.handle(
        _autoLockMeta,
        autoLock.isAcceptableOrUnknown(data['auto_lock']!, _autoLockMeta),
      );
    }
    if (data.containsKey('hand')) {
      context.handle(
        _handMeta,
        hand.isAcceptableOrUnknown(data['hand']!, _handMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GymModeSettings map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GymModeSettings(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      keepScreenOn: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}keep_screen_on'],
      )!,
      haptics: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}haptics'],
      )!,
      sound: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sound'],
      )!,
      autoLock: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}auto_lock'],
      )!,
      hand: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hand'],
      )!,
    );
  }

  @override
  $GymModeSettingsTableTable createAlias(String alias) {
    return $GymModeSettingsTableTable(attachedDatabase, alias);
  }
}

class GymModeSettings extends DataClass implements Insertable<GymModeSettings> {
  final String id;
  final bool keepScreenOn;
  final bool haptics;
  final bool sound;
  final bool autoLock;

  /// right · left
  final String hand;
  const GymModeSettings({
    required this.id,
    required this.keepScreenOn,
    required this.haptics,
    required this.sound,
    required this.autoLock,
    required this.hand,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['keep_screen_on'] = Variable<bool>(keepScreenOn);
    map['haptics'] = Variable<bool>(haptics);
    map['sound'] = Variable<bool>(sound);
    map['auto_lock'] = Variable<bool>(autoLock);
    map['hand'] = Variable<String>(hand);
    return map;
  }

  GymModeSettingsTableCompanion toCompanion(bool nullToAbsent) {
    return GymModeSettingsTableCompanion(
      id: Value(id),
      keepScreenOn: Value(keepScreenOn),
      haptics: Value(haptics),
      sound: Value(sound),
      autoLock: Value(autoLock),
      hand: Value(hand),
    );
  }

  factory GymModeSettings.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GymModeSettings(
      id: serializer.fromJson<String>(json['id']),
      keepScreenOn: serializer.fromJson<bool>(json['keepScreenOn']),
      haptics: serializer.fromJson<bool>(json['haptics']),
      sound: serializer.fromJson<bool>(json['sound']),
      autoLock: serializer.fromJson<bool>(json['autoLock']),
      hand: serializer.fromJson<String>(json['hand']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'keepScreenOn': serializer.toJson<bool>(keepScreenOn),
      'haptics': serializer.toJson<bool>(haptics),
      'sound': serializer.toJson<bool>(sound),
      'autoLock': serializer.toJson<bool>(autoLock),
      'hand': serializer.toJson<String>(hand),
    };
  }

  GymModeSettings copyWith({
    String? id,
    bool? keepScreenOn,
    bool? haptics,
    bool? sound,
    bool? autoLock,
    String? hand,
  }) => GymModeSettings(
    id: id ?? this.id,
    keepScreenOn: keepScreenOn ?? this.keepScreenOn,
    haptics: haptics ?? this.haptics,
    sound: sound ?? this.sound,
    autoLock: autoLock ?? this.autoLock,
    hand: hand ?? this.hand,
  );
  GymModeSettings copyWithCompanion(GymModeSettingsTableCompanion data) {
    return GymModeSettings(
      id: data.id.present ? data.id.value : this.id,
      keepScreenOn: data.keepScreenOn.present
          ? data.keepScreenOn.value
          : this.keepScreenOn,
      haptics: data.haptics.present ? data.haptics.value : this.haptics,
      sound: data.sound.present ? data.sound.value : this.sound,
      autoLock: data.autoLock.present ? data.autoLock.value : this.autoLock,
      hand: data.hand.present ? data.hand.value : this.hand,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GymModeSettings(')
          ..write('id: $id, ')
          ..write('keepScreenOn: $keepScreenOn, ')
          ..write('haptics: $haptics, ')
          ..write('sound: $sound, ')
          ..write('autoLock: $autoLock, ')
          ..write('hand: $hand')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, keepScreenOn, haptics, sound, autoLock, hand);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GymModeSettings &&
          other.id == this.id &&
          other.keepScreenOn == this.keepScreenOn &&
          other.haptics == this.haptics &&
          other.sound == this.sound &&
          other.autoLock == this.autoLock &&
          other.hand == this.hand);
}

class GymModeSettingsTableCompanion extends UpdateCompanion<GymModeSettings> {
  final Value<String> id;
  final Value<bool> keepScreenOn;
  final Value<bool> haptics;
  final Value<bool> sound;
  final Value<bool> autoLock;
  final Value<String> hand;
  final Value<int> rowid;
  const GymModeSettingsTableCompanion({
    this.id = const Value.absent(),
    this.keepScreenOn = const Value.absent(),
    this.haptics = const Value.absent(),
    this.sound = const Value.absent(),
    this.autoLock = const Value.absent(),
    this.hand = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GymModeSettingsTableCompanion.insert({
    this.id = const Value.absent(),
    this.keepScreenOn = const Value.absent(),
    this.haptics = const Value.absent(),
    this.sound = const Value.absent(),
    this.autoLock = const Value.absent(),
    this.hand = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  static Insertable<GymModeSettings> custom({
    Expression<String>? id,
    Expression<bool>? keepScreenOn,
    Expression<bool>? haptics,
    Expression<bool>? sound,
    Expression<bool>? autoLock,
    Expression<String>? hand,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (keepScreenOn != null) 'keep_screen_on': keepScreenOn,
      if (haptics != null) 'haptics': haptics,
      if (sound != null) 'sound': sound,
      if (autoLock != null) 'auto_lock': autoLock,
      if (hand != null) 'hand': hand,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GymModeSettingsTableCompanion copyWith({
    Value<String>? id,
    Value<bool>? keepScreenOn,
    Value<bool>? haptics,
    Value<bool>? sound,
    Value<bool>? autoLock,
    Value<String>? hand,
    Value<int>? rowid,
  }) {
    return GymModeSettingsTableCompanion(
      id: id ?? this.id,
      keepScreenOn: keepScreenOn ?? this.keepScreenOn,
      haptics: haptics ?? this.haptics,
      sound: sound ?? this.sound,
      autoLock: autoLock ?? this.autoLock,
      hand: hand ?? this.hand,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (keepScreenOn.present) {
      map['keep_screen_on'] = Variable<bool>(keepScreenOn.value);
    }
    if (haptics.present) {
      map['haptics'] = Variable<bool>(haptics.value);
    }
    if (sound.present) {
      map['sound'] = Variable<bool>(sound.value);
    }
    if (autoLock.present) {
      map['auto_lock'] = Variable<bool>(autoLock.value);
    }
    if (hand.present) {
      map['hand'] = Variable<String>(hand.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GymModeSettingsTableCompanion(')
          ..write('id: $id, ')
          ..write('keepScreenOn: $keepScreenOn, ')
          ..write('haptics: $haptics, ')
          ..write('sound: $sound, ')
          ..write('autoLock: $autoLock, ')
          ..write('hand: $hand, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SharePrefsTableTable extends SharePrefsTable
    with TableInfo<$SharePrefsTableTable, SharePrefs> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SharePrefsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('me'),
  );
  static const VerificationMeta _templateMeta = const VerificationMeta(
    'template',
  );
  @override
  late final GeneratedColumn<String> template = GeneratedColumn<String>(
    'template',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('poster'),
  );
  static const VerificationMeta _formatMeta = const VerificationMeta('format');
  @override
  late final GeneratedColumn<String> format = GeneratedColumn<String>(
    'format',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('post4x5'),
  );
  static const VerificationMeta _showWeightMeta = const VerificationMeta(
    'showWeight',
  );
  @override
  late final GeneratedColumn<bool> showWeight = GeneratedColumn<bool>(
    'show_weight',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("show_weight" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _backgroundMeta = const VerificationMeta(
    'background',
  );
  @override
  late final GeneratedColumn<String> background = GeneratedColumn<String>(
    'background',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('volt'),
  );
  static const VerificationMeta _prBadgeMeta = const VerificationMeta(
    'prBadge',
  );
  @override
  late final GeneratedColumn<bool> prBadge = GeneratedColumn<bool>(
    'pr_badge',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pr_badge" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _inkColorMeta = const VerificationMeta(
    'inkColor',
  );
  @override
  late final GeneratedColumn<String> inkColor = GeneratedColumn<String>(
    'ink_color',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('volt'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    template,
    format,
    showWeight,
    background,
    prBadge,
    inkColor,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'share_prefs';
  @override
  VerificationContext validateIntegrity(
    Insertable<SharePrefs> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('template')) {
      context.handle(
        _templateMeta,
        template.isAcceptableOrUnknown(data['template']!, _templateMeta),
      );
    }
    if (data.containsKey('format')) {
      context.handle(
        _formatMeta,
        format.isAcceptableOrUnknown(data['format']!, _formatMeta),
      );
    }
    if (data.containsKey('show_weight')) {
      context.handle(
        _showWeightMeta,
        showWeight.isAcceptableOrUnknown(data['show_weight']!, _showWeightMeta),
      );
    }
    if (data.containsKey('background')) {
      context.handle(
        _backgroundMeta,
        background.isAcceptableOrUnknown(data['background']!, _backgroundMeta),
      );
    }
    if (data.containsKey('pr_badge')) {
      context.handle(
        _prBadgeMeta,
        prBadge.isAcceptableOrUnknown(data['pr_badge']!, _prBadgeMeta),
      );
    }
    if (data.containsKey('ink_color')) {
      context.handle(
        _inkColorMeta,
        inkColor.isAcceptableOrUnknown(data['ink_color']!, _inkColorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SharePrefs map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SharePrefs(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      template: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template'],
      )!,
      format: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}format'],
      )!,
      showWeight: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}show_weight'],
      )!,
      background: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}background'],
      )!,
      prBadge: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pr_badge'],
      )!,
      inkColor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ink_color'],
      )!,
    );
  }

  @override
  $SharePrefsTableTable createAlias(String alias) {
    return $SharePrefsTableTable(attachedDatabase, alias);
  }
}

class SharePrefs extends DataClass implements Insertable<SharePrefs> {
  final String id;
  final String template;
  final String format;
  final bool showWeight;
  final String background;
  final bool prBadge;

  /// v7 (F20-07): color del texto en los PNG transparentes · volt · bone.
  final String inkColor;
  const SharePrefs({
    required this.id,
    required this.template,
    required this.format,
    required this.showWeight,
    required this.background,
    required this.prBadge,
    required this.inkColor,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['template'] = Variable<String>(template);
    map['format'] = Variable<String>(format);
    map['show_weight'] = Variable<bool>(showWeight);
    map['background'] = Variable<String>(background);
    map['pr_badge'] = Variable<bool>(prBadge);
    map['ink_color'] = Variable<String>(inkColor);
    return map;
  }

  SharePrefsTableCompanion toCompanion(bool nullToAbsent) {
    return SharePrefsTableCompanion(
      id: Value(id),
      template: Value(template),
      format: Value(format),
      showWeight: Value(showWeight),
      background: Value(background),
      prBadge: Value(prBadge),
      inkColor: Value(inkColor),
    );
  }

  factory SharePrefs.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SharePrefs(
      id: serializer.fromJson<String>(json['id']),
      template: serializer.fromJson<String>(json['template']),
      format: serializer.fromJson<String>(json['format']),
      showWeight: serializer.fromJson<bool>(json['showWeight']),
      background: serializer.fromJson<String>(json['background']),
      prBadge: serializer.fromJson<bool>(json['prBadge']),
      inkColor: serializer.fromJson<String>(json['inkColor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'template': serializer.toJson<String>(template),
      'format': serializer.toJson<String>(format),
      'showWeight': serializer.toJson<bool>(showWeight),
      'background': serializer.toJson<String>(background),
      'prBadge': serializer.toJson<bool>(prBadge),
      'inkColor': serializer.toJson<String>(inkColor),
    };
  }

  SharePrefs copyWith({
    String? id,
    String? template,
    String? format,
    bool? showWeight,
    String? background,
    bool? prBadge,
    String? inkColor,
  }) => SharePrefs(
    id: id ?? this.id,
    template: template ?? this.template,
    format: format ?? this.format,
    showWeight: showWeight ?? this.showWeight,
    background: background ?? this.background,
    prBadge: prBadge ?? this.prBadge,
    inkColor: inkColor ?? this.inkColor,
  );
  SharePrefs copyWithCompanion(SharePrefsTableCompanion data) {
    return SharePrefs(
      id: data.id.present ? data.id.value : this.id,
      template: data.template.present ? data.template.value : this.template,
      format: data.format.present ? data.format.value : this.format,
      showWeight: data.showWeight.present
          ? data.showWeight.value
          : this.showWeight,
      background: data.background.present
          ? data.background.value
          : this.background,
      prBadge: data.prBadge.present ? data.prBadge.value : this.prBadge,
      inkColor: data.inkColor.present ? data.inkColor.value : this.inkColor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SharePrefs(')
          ..write('id: $id, ')
          ..write('template: $template, ')
          ..write('format: $format, ')
          ..write('showWeight: $showWeight, ')
          ..write('background: $background, ')
          ..write('prBadge: $prBadge, ')
          ..write('inkColor: $inkColor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    template,
    format,
    showWeight,
    background,
    prBadge,
    inkColor,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SharePrefs &&
          other.id == this.id &&
          other.template == this.template &&
          other.format == this.format &&
          other.showWeight == this.showWeight &&
          other.background == this.background &&
          other.prBadge == this.prBadge &&
          other.inkColor == this.inkColor);
}

class SharePrefsTableCompanion extends UpdateCompanion<SharePrefs> {
  final Value<String> id;
  final Value<String> template;
  final Value<String> format;
  final Value<bool> showWeight;
  final Value<String> background;
  final Value<bool> prBadge;
  final Value<String> inkColor;
  final Value<int> rowid;
  const SharePrefsTableCompanion({
    this.id = const Value.absent(),
    this.template = const Value.absent(),
    this.format = const Value.absent(),
    this.showWeight = const Value.absent(),
    this.background = const Value.absent(),
    this.prBadge = const Value.absent(),
    this.inkColor = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SharePrefsTableCompanion.insert({
    this.id = const Value.absent(),
    this.template = const Value.absent(),
    this.format = const Value.absent(),
    this.showWeight = const Value.absent(),
    this.background = const Value.absent(),
    this.prBadge = const Value.absent(),
    this.inkColor = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  static Insertable<SharePrefs> custom({
    Expression<String>? id,
    Expression<String>? template,
    Expression<String>? format,
    Expression<bool>? showWeight,
    Expression<String>? background,
    Expression<bool>? prBadge,
    Expression<String>? inkColor,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (template != null) 'template': template,
      if (format != null) 'format': format,
      if (showWeight != null) 'show_weight': showWeight,
      if (background != null) 'background': background,
      if (prBadge != null) 'pr_badge': prBadge,
      if (inkColor != null) 'ink_color': inkColor,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SharePrefsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? template,
    Value<String>? format,
    Value<bool>? showWeight,
    Value<String>? background,
    Value<bool>? prBadge,
    Value<String>? inkColor,
    Value<int>? rowid,
  }) {
    return SharePrefsTableCompanion(
      id: id ?? this.id,
      template: template ?? this.template,
      format: format ?? this.format,
      showWeight: showWeight ?? this.showWeight,
      background: background ?? this.background,
      prBadge: prBadge ?? this.prBadge,
      inkColor: inkColor ?? this.inkColor,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (template.present) {
      map['template'] = Variable<String>(template.value);
    }
    if (format.present) {
      map['format'] = Variable<String>(format.value);
    }
    if (showWeight.present) {
      map['show_weight'] = Variable<bool>(showWeight.value);
    }
    if (background.present) {
      map['background'] = Variable<String>(background.value);
    }
    if (prBadge.present) {
      map['pr_badge'] = Variable<bool>(prBadge.value);
    }
    if (inkColor.present) {
      map['ink_color'] = Variable<String>(inkColor.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SharePrefsTableCompanion(')
          ..write('id: $id, ')
          ..write('template: $template, ')
          ..write('format: $format, ')
          ..write('showWeight: $showWeight, ')
          ..write('background: $background, ')
          ..write('prBadge: $prBadge, ')
          ..write('inkColor: $inkColor, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SleepLogsTable extends SleepLogs
    with TableInfo<$SleepLogsTable, SleepLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SleepLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _hoursMeta = const VerificationMeta('hours');
  @override
  late final GeneratedColumn<double> hours = GeneratedColumn<double>(
    'hours',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qualityMeta = const VerificationMeta(
    'quality',
  );
  @override
  late final GeneratedColumn<int> quality = GeneratedColumn<int>(
    'quality',
    aliasedName,
    false,
    check: () => const CustomExpression<bool>('quality BETWEEN 1 AND 4'),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bedTimeMeta = const VerificationMeta(
    'bedTime',
  );
  @override
  late final GeneratedColumn<int> bedTime = GeneratedColumn<int>(
    'bed_time',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _wakeTimeMeta = const VerificationMeta(
    'wakeTime',
  );
  @override
  late final GeneratedColumn<int> wakeTime = GeneratedColumn<int>(
    'wake_time',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    date,
    hours,
    quality,
    bedTime,
    wakeTime,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sleep_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<SleepLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('hours')) {
      context.handle(
        _hoursMeta,
        hours.isAcceptableOrUnknown(data['hours']!, _hoursMeta),
      );
    } else if (isInserting) {
      context.missing(_hoursMeta);
    }
    if (data.containsKey('quality')) {
      context.handle(
        _qualityMeta,
        quality.isAcceptableOrUnknown(data['quality']!, _qualityMeta),
      );
    } else if (isInserting) {
      context.missing(_qualityMeta);
    }
    if (data.containsKey('bed_time')) {
      context.handle(
        _bedTimeMeta,
        bedTime.isAcceptableOrUnknown(data['bed_time']!, _bedTimeMeta),
      );
    }
    if (data.containsKey('wake_time')) {
      context.handle(
        _wakeTimeMeta,
        wakeTime.isAcceptableOrUnknown(data['wake_time']!, _wakeTimeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SleepLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SleepLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      hours: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}hours'],
      )!,
      quality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quality'],
      )!,
      bedTime: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bed_time'],
      ),
      wakeTime: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}wake_time'],
      ),
    );
  }

  @override
  $SleepLogsTable createAlias(String alias) {
    return $SleepLogsTable(attachedDatabase, alias);
  }
}

class SleepLog extends DataClass implements Insertable<SleepLog> {
  final int id;
  final String date;
  final double hours;
  final int quality;
  final int? bedTime;
  final int? wakeTime;
  const SleepLog({
    required this.id,
    required this.date,
    required this.hours,
    required this.quality,
    this.bedTime,
    this.wakeTime,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date'] = Variable<String>(date);
    map['hours'] = Variable<double>(hours);
    map['quality'] = Variable<int>(quality);
    if (!nullToAbsent || bedTime != null) {
      map['bed_time'] = Variable<int>(bedTime);
    }
    if (!nullToAbsent || wakeTime != null) {
      map['wake_time'] = Variable<int>(wakeTime);
    }
    return map;
  }

  SleepLogsCompanion toCompanion(bool nullToAbsent) {
    return SleepLogsCompanion(
      id: Value(id),
      date: Value(date),
      hours: Value(hours),
      quality: Value(quality),
      bedTime: bedTime == null && nullToAbsent
          ? const Value.absent()
          : Value(bedTime),
      wakeTime: wakeTime == null && nullToAbsent
          ? const Value.absent()
          : Value(wakeTime),
    );
  }

  factory SleepLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SleepLog(
      id: serializer.fromJson<int>(json['id']),
      date: serializer.fromJson<String>(json['date']),
      hours: serializer.fromJson<double>(json['hours']),
      quality: serializer.fromJson<int>(json['quality']),
      bedTime: serializer.fromJson<int?>(json['bedTime']),
      wakeTime: serializer.fromJson<int?>(json['wakeTime']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'date': serializer.toJson<String>(date),
      'hours': serializer.toJson<double>(hours),
      'quality': serializer.toJson<int>(quality),
      'bedTime': serializer.toJson<int?>(bedTime),
      'wakeTime': serializer.toJson<int?>(wakeTime),
    };
  }

  SleepLog copyWith({
    int? id,
    String? date,
    double? hours,
    int? quality,
    Value<int?> bedTime = const Value.absent(),
    Value<int?> wakeTime = const Value.absent(),
  }) => SleepLog(
    id: id ?? this.id,
    date: date ?? this.date,
    hours: hours ?? this.hours,
    quality: quality ?? this.quality,
    bedTime: bedTime.present ? bedTime.value : this.bedTime,
    wakeTime: wakeTime.present ? wakeTime.value : this.wakeTime,
  );
  SleepLog copyWithCompanion(SleepLogsCompanion data) {
    return SleepLog(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      hours: data.hours.present ? data.hours.value : this.hours,
      quality: data.quality.present ? data.quality.value : this.quality,
      bedTime: data.bedTime.present ? data.bedTime.value : this.bedTime,
      wakeTime: data.wakeTime.present ? data.wakeTime.value : this.wakeTime,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SleepLog(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('hours: $hours, ')
          ..write('quality: $quality, ')
          ..write('bedTime: $bedTime, ')
          ..write('wakeTime: $wakeTime')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, date, hours, quality, bedTime, wakeTime);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SleepLog &&
          other.id == this.id &&
          other.date == this.date &&
          other.hours == this.hours &&
          other.quality == this.quality &&
          other.bedTime == this.bedTime &&
          other.wakeTime == this.wakeTime);
}

class SleepLogsCompanion extends UpdateCompanion<SleepLog> {
  final Value<int> id;
  final Value<String> date;
  final Value<double> hours;
  final Value<int> quality;
  final Value<int?> bedTime;
  final Value<int?> wakeTime;
  const SleepLogsCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.hours = const Value.absent(),
    this.quality = const Value.absent(),
    this.bedTime = const Value.absent(),
    this.wakeTime = const Value.absent(),
  });
  SleepLogsCompanion.insert({
    this.id = const Value.absent(),
    required String date,
    required double hours,
    required int quality,
    this.bedTime = const Value.absent(),
    this.wakeTime = const Value.absent(),
  }) : date = Value(date),
       hours = Value(hours),
       quality = Value(quality);
  static Insertable<SleepLog> custom({
    Expression<int>? id,
    Expression<String>? date,
    Expression<double>? hours,
    Expression<int>? quality,
    Expression<int>? bedTime,
    Expression<int>? wakeTime,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (hours != null) 'hours': hours,
      if (quality != null) 'quality': quality,
      if (bedTime != null) 'bed_time': bedTime,
      if (wakeTime != null) 'wake_time': wakeTime,
    });
  }

  SleepLogsCompanion copyWith({
    Value<int>? id,
    Value<String>? date,
    Value<double>? hours,
    Value<int>? quality,
    Value<int?>? bedTime,
    Value<int?>? wakeTime,
  }) {
    return SleepLogsCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      hours: hours ?? this.hours,
      quality: quality ?? this.quality,
      bedTime: bedTime ?? this.bedTime,
      wakeTime: wakeTime ?? this.wakeTime,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (hours.present) {
      map['hours'] = Variable<double>(hours.value);
    }
    if (quality.present) {
      map['quality'] = Variable<int>(quality.value);
    }
    if (bedTime.present) {
      map['bed_time'] = Variable<int>(bedTime.value);
    }
    if (wakeTime.present) {
      map['wake_time'] = Variable<int>(wakeTime.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SleepLogsCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('hours: $hours, ')
          ..write('quality: $quality, ')
          ..write('bedTime: $bedTime, ')
          ..write('wakeTime: $wakeTime')
          ..write(')'))
        .toString();
  }
}

class $EnergyCheckinsTable extends EnergyCheckins
    with TableInfo<$EnergyCheckinsTable, EnergyCheckin> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EnergyCheckinsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<int> level = GeneratedColumn<int>(
    'level',
    aliasedName,
    false,
    check: () => const CustomExpression<bool>('level BETWEEN 1 AND 5'),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, date, level];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'energy_checkins';
  @override
  VerificationContext validateIntegrity(
    Insertable<EnergyCheckin> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    } else if (isInserting) {
      context.missing(_levelMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EnergyCheckin map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EnergyCheckin(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}level'],
      )!,
    );
  }

  @override
  $EnergyCheckinsTable createAlias(String alias) {
    return $EnergyCheckinsTable(attachedDatabase, alias);
  }
}

class EnergyCheckin extends DataClass implements Insertable<EnergyCheckin> {
  final int id;
  final String date;
  final int level;
  const EnergyCheckin({
    required this.id,
    required this.date,
    required this.level,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date'] = Variable<String>(date);
    map['level'] = Variable<int>(level);
    return map;
  }

  EnergyCheckinsCompanion toCompanion(bool nullToAbsent) {
    return EnergyCheckinsCompanion(
      id: Value(id),
      date: Value(date),
      level: Value(level),
    );
  }

  factory EnergyCheckin.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EnergyCheckin(
      id: serializer.fromJson<int>(json['id']),
      date: serializer.fromJson<String>(json['date']),
      level: serializer.fromJson<int>(json['level']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'date': serializer.toJson<String>(date),
      'level': serializer.toJson<int>(level),
    };
  }

  EnergyCheckin copyWith({int? id, String? date, int? level}) => EnergyCheckin(
    id: id ?? this.id,
    date: date ?? this.date,
    level: level ?? this.level,
  );
  EnergyCheckin copyWithCompanion(EnergyCheckinsCompanion data) {
    return EnergyCheckin(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      level: data.level.present ? data.level.value : this.level,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EnergyCheckin(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('level: $level')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, date, level);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EnergyCheckin &&
          other.id == this.id &&
          other.date == this.date &&
          other.level == this.level);
}

class EnergyCheckinsCompanion extends UpdateCompanion<EnergyCheckin> {
  final Value<int> id;
  final Value<String> date;
  final Value<int> level;
  const EnergyCheckinsCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.level = const Value.absent(),
  });
  EnergyCheckinsCompanion.insert({
    this.id = const Value.absent(),
    required String date,
    required int level,
  }) : date = Value(date),
       level = Value(level);
  static Insertable<EnergyCheckin> custom({
    Expression<int>? id,
    Expression<String>? date,
    Expression<int>? level,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (level != null) 'level': level,
    });
  }

  EnergyCheckinsCompanion copyWith({
    Value<int>? id,
    Value<String>? date,
    Value<int>? level,
  }) {
    return EnergyCheckinsCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      level: level ?? this.level,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (level.present) {
      map['level'] = Variable<int>(level.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EnergyCheckinsCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('level: $level')
          ..write(')'))
        .toString();
  }
}

class $WidgetConfigsTable extends WidgetConfigs
    with TableInfo<$WidgetConfigsTable, WidgetConfig> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WidgetConfigsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _widgetIdMeta = const VerificationMeta(
    'widgetId',
  );
  @override
  late final GeneratedColumn<int> widgetId = GeneratedColumn<int>(
    'widget_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [widgetId, kind];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'widget_configs';
  @override
  VerificationContext validateIntegrity(
    Insertable<WidgetConfig> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('widget_id')) {
      context.handle(
        _widgetIdMeta,
        widgetId.isAcceptableOrUnknown(data['widget_id']!, _widgetIdMeta),
      );
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {widgetId};
  @override
  WidgetConfig map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WidgetConfig(
      widgetId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}widget_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
    );
  }

  @override
  $WidgetConfigsTable createAlias(String alias) {
    return $WidgetConfigsTable(attachedDatabase, alias);
  }
}

class WidgetConfig extends DataClass implements Insertable<WidgetConfig> {
  final int widgetId;
  final String kind;
  const WidgetConfig({required this.widgetId, required this.kind});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['widget_id'] = Variable<int>(widgetId);
    map['kind'] = Variable<String>(kind);
    return map;
  }

  WidgetConfigsCompanion toCompanion(bool nullToAbsent) {
    return WidgetConfigsCompanion(widgetId: Value(widgetId), kind: Value(kind));
  }

  factory WidgetConfig.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WidgetConfig(
      widgetId: serializer.fromJson<int>(json['widgetId']),
      kind: serializer.fromJson<String>(json['kind']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'widgetId': serializer.toJson<int>(widgetId),
      'kind': serializer.toJson<String>(kind),
    };
  }

  WidgetConfig copyWith({int? widgetId, String? kind}) => WidgetConfig(
    widgetId: widgetId ?? this.widgetId,
    kind: kind ?? this.kind,
  );
  WidgetConfig copyWithCompanion(WidgetConfigsCompanion data) {
    return WidgetConfig(
      widgetId: data.widgetId.present ? data.widgetId.value : this.widgetId,
      kind: data.kind.present ? data.kind.value : this.kind,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WidgetConfig(')
          ..write('widgetId: $widgetId, ')
          ..write('kind: $kind')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(widgetId, kind);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WidgetConfig &&
          other.widgetId == this.widgetId &&
          other.kind == this.kind);
}

class WidgetConfigsCompanion extends UpdateCompanion<WidgetConfig> {
  final Value<int> widgetId;
  final Value<String> kind;
  const WidgetConfigsCompanion({
    this.widgetId = const Value.absent(),
    this.kind = const Value.absent(),
  });
  WidgetConfigsCompanion.insert({
    this.widgetId = const Value.absent(),
    required String kind,
  }) : kind = Value(kind);
  static Insertable<WidgetConfig> custom({
    Expression<int>? widgetId,
    Expression<String>? kind,
  }) {
    return RawValuesInsertable({
      if (widgetId != null) 'widget_id': widgetId,
      if (kind != null) 'kind': kind,
    });
  }

  WidgetConfigsCompanion copyWith({Value<int>? widgetId, Value<String>? kind}) {
    return WidgetConfigsCompanion(
      widgetId: widgetId ?? this.widgetId,
      kind: kind ?? this.kind,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (widgetId.present) {
      map['widget_id'] = Variable<int>(widgetId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WidgetConfigsCompanion(')
          ..write('widgetId: $widgetId, ')
          ..write('kind: $kind')
          ..write(')'))
        .toString();
  }
}

class $InjuriesTable extends Injuries with TableInfo<$InjuriesTable, Injury> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InjuriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _zoneMeta = const VerificationMeta('zone');
  @override
  late final GeneratedColumn<String> zone = GeneratedColumn<String>(
    'zone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _severityMeta = const VerificationMeta(
    'severity',
  );
  @override
  late final GeneratedColumn<String> severity = GeneratedColumn<String>(
    'severity',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('leve'),
  );
  static const VerificationMeta _chronicMeta = const VerificationMeta(
    'chronic',
  );
  @override
  late final GeneratedColumn<bool> chronic = GeneratedColumn<bool>(
    'chronic',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("chronic" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [zone, severity, chronic, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'injuries';
  @override
  VerificationContext validateIntegrity(
    Insertable<Injury> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('zone')) {
      context.handle(
        _zoneMeta,
        zone.isAcceptableOrUnknown(data['zone']!, _zoneMeta),
      );
    } else if (isInserting) {
      context.missing(_zoneMeta);
    }
    if (data.containsKey('severity')) {
      context.handle(
        _severityMeta,
        severity.isAcceptableOrUnknown(data['severity']!, _severityMeta),
      );
    }
    if (data.containsKey('chronic')) {
      context.handle(
        _chronicMeta,
        chronic.isAcceptableOrUnknown(data['chronic']!, _chronicMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {zone};
  @override
  Injury map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Injury(
      zone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}zone'],
      )!,
      severity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}severity'],
      )!,
      chronic: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}chronic'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $InjuriesTable createAlias(String alias) {
    return $InjuriesTable(attachedDatabase, alias);
  }
}

class Injury extends DataClass implements Insertable<Injury> {
  final String zone;

  /// leve · moderada · fuerte
  final String severity;

  /// true = crónica (+6 semanas) · false = aguda/reciente.
  final bool chronic;
  final DateTime createdAt;
  const Injury({
    required this.zone,
    required this.severity,
    required this.chronic,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['zone'] = Variable<String>(zone);
    map['severity'] = Variable<String>(severity);
    map['chronic'] = Variable<bool>(chronic);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  InjuriesCompanion toCompanion(bool nullToAbsent) {
    return InjuriesCompanion(
      zone: Value(zone),
      severity: Value(severity),
      chronic: Value(chronic),
      createdAt: Value(createdAt),
    );
  }

  factory Injury.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Injury(
      zone: serializer.fromJson<String>(json['zone']),
      severity: serializer.fromJson<String>(json['severity']),
      chronic: serializer.fromJson<bool>(json['chronic']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'zone': serializer.toJson<String>(zone),
      'severity': serializer.toJson<String>(severity),
      'chronic': serializer.toJson<bool>(chronic),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Injury copyWith({
    String? zone,
    String? severity,
    bool? chronic,
    DateTime? createdAt,
  }) => Injury(
    zone: zone ?? this.zone,
    severity: severity ?? this.severity,
    chronic: chronic ?? this.chronic,
    createdAt: createdAt ?? this.createdAt,
  );
  Injury copyWithCompanion(InjuriesCompanion data) {
    return Injury(
      zone: data.zone.present ? data.zone.value : this.zone,
      severity: data.severity.present ? data.severity.value : this.severity,
      chronic: data.chronic.present ? data.chronic.value : this.chronic,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Injury(')
          ..write('zone: $zone, ')
          ..write('severity: $severity, ')
          ..write('chronic: $chronic, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(zone, severity, chronic, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Injury &&
          other.zone == this.zone &&
          other.severity == this.severity &&
          other.chronic == this.chronic &&
          other.createdAt == this.createdAt);
}

class InjuriesCompanion extends UpdateCompanion<Injury> {
  final Value<String> zone;
  final Value<String> severity;
  final Value<bool> chronic;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const InjuriesCompanion({
    this.zone = const Value.absent(),
    this.severity = const Value.absent(),
    this.chronic = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InjuriesCompanion.insert({
    required String zone,
    this.severity = const Value.absent(),
    this.chronic = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : zone = Value(zone);
  static Insertable<Injury> custom({
    Expression<String>? zone,
    Expression<String>? severity,
    Expression<bool>? chronic,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (zone != null) 'zone': zone,
      if (severity != null) 'severity': severity,
      if (chronic != null) 'chronic': chronic,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InjuriesCompanion copyWith({
    Value<String>? zone,
    Value<String>? severity,
    Value<bool>? chronic,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return InjuriesCompanion(
      zone: zone ?? this.zone,
      severity: severity ?? this.severity,
      chronic: chronic ?? this.chronic,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (zone.present) {
      map['zone'] = Variable<String>(zone.value);
    }
    if (severity.present) {
      map['severity'] = Variable<String>(severity.value);
    }
    if (chronic.present) {
      map['chronic'] = Variable<bool>(chronic.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InjuriesCompanion(')
          ..write('zone: $zone, ')
          ..write('severity: $severity, ')
          ..write('chronic: $chronic, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UserProfileTableTable userProfileTable = $UserProfileTableTable(
    this,
  );
  late final $SettingsTableTable settingsTable = $SettingsTableTable(this);
  late final $AppMetaTableTable appMetaTable = $AppMetaTableTable(this);
  late final $ExercisesTable exercises = $ExercisesTable(this);
  late final $ExerciseContentsTable exerciseContents = $ExerciseContentsTable(
    this,
  );
  late final $ExerciseMusclesTable exerciseMuscles = $ExerciseMusclesTable(
    this,
  );
  late final $RoutinesTable routines = $RoutinesTable(this);
  late final $RoutineExercisesTable routineExercises = $RoutineExercisesTable(
    this,
  );
  late final $WeekPlanDaysTable weekPlanDays = $WeekPlanDaysTable(this);
  late final $TemplatesTable templates = $TemplatesTable(this);
  late final $PlansTable plans = $PlansTable(this);
  late final $PlanWeeksTable planWeeks = $PlanWeeksTable(this);
  late final $PlanSessionsTable planSessions = $PlanSessionsTable(this);
  late final $ImportJobsTable importJobs = $ImportJobsTable(this);
  late final $SessionsTable sessions = $SessionsTable(this);
  late final $SetLogsTable setLogs = $SetLogsTable(this);
  late final $PersonalRecordsTable personalRecords = $PersonalRecordsTable(
    this,
  );
  late final $AchievementsTable achievements = $AchievementsTable(this);
  late final $StreakFreezesTable streakFreezes = $StreakFreezesTable(this);
  late final $BodyWeightsTable bodyWeights = $BodyWeightsTable(this);
  late final $MeasurementsTable measurements = $MeasurementsTable(this);
  late final $ProgressPhotosTable progressPhotos = $ProgressPhotosTable(this);
  late final $NotificationPrefsTableTable notificationPrefsTable =
      $NotificationPrefsTableTable(this);
  late final $PlanEnrollmentsTable planEnrollments = $PlanEnrollmentsTable(
    this,
  );
  late final $GymModeSettingsTableTable gymModeSettingsTable =
      $GymModeSettingsTableTable(this);
  late final $SharePrefsTableTable sharePrefsTable = $SharePrefsTableTable(
    this,
  );
  late final $SleepLogsTable sleepLogs = $SleepLogsTable(this);
  late final $EnergyCheckinsTable energyCheckins = $EnergyCheckinsTable(this);
  late final $WidgetConfigsTable widgetConfigs = $WidgetConfigsTable(this);
  late final $InjuriesTable injuries = $InjuriesTable(this);
  late final Index idxExercisesFavorite = Index(
    'idx_exercises_favorite',
    'CREATE INDEX idx_exercises_favorite ON exercises (is_favorite)',
  );
  late final Index idxExerciseMusclesMuscle = Index(
    'idx_exercise_muscles_muscle',
    'CREATE INDEX idx_exercise_muscles_muscle ON exercise_muscles (muscle)',
  );
  late final Index idxRoutineExercisesPos = Index(
    'idx_routine_exercises_pos',
    'CREATE INDEX idx_routine_exercises_pos ON routine_exercises (routine_id, position)',
  );
  late final Index idxSessionsStarted = Index(
    'idx_sessions_started',
    'CREATE INDEX idx_sessions_started ON sessions (started_at)',
  );
  late final Index idxSetLogsExerciseDone = Index(
    'idx_set_logs_exercise_done',
    'CREATE INDEX idx_set_logs_exercise_done ON set_logs (exercise_id, done_at)',
  );
  late final Index idxSetLogsSession = Index(
    'idx_set_logs_session',
    'CREATE INDEX idx_set_logs_session ON set_logs (session_id)',
  );
  late final Index idxMeasurementsPartDate = Index(
    'idx_measurements_part_date',
    'CREATE INDEX idx_measurements_part_date ON measurements (part, date)',
  );
  late final Index idxPlanEnrollmentsActive = Index(
    'idx_plan_enrollments_active',
    'CREATE UNIQUE INDEX idx_plan_enrollments_active ON plan_enrollments (active) WHERE active = 1',
  );
  late final ProfileDao profileDao = ProfileDao(this as AppDatabase);
  late final ExercisesDao exercisesDao = ExercisesDao(this as AppDatabase);
  late final RoutinesDao routinesDao = RoutinesDao(this as AppDatabase);
  late final SessionsDao sessionsDao = SessionsDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    userProfileTable,
    settingsTable,
    appMetaTable,
    exercises,
    exerciseContents,
    exerciseMuscles,
    routines,
    routineExercises,
    weekPlanDays,
    templates,
    plans,
    planWeeks,
    planSessions,
    importJobs,
    sessions,
    setLogs,
    personalRecords,
    achievements,
    streakFreezes,
    bodyWeights,
    measurements,
    progressPhotos,
    notificationPrefsTable,
    planEnrollments,
    gymModeSettingsTable,
    sharePrefsTable,
    sleepLogs,
    energyCheckins,
    widgetConfigs,
    injuries,
    idxExercisesFavorite,
    idxExerciseMusclesMuscle,
    idxRoutineExercisesPos,
    idxSessionsStarted,
    idxSetLogsExerciseDone,
    idxSetLogsSession,
    idxMeasurementsPartDate,
    idxPlanEnrollmentsActive,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'exercises',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('exercise_content', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'exercises',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('exercise_muscles', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'routines',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('routine_exercises', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'routines',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('week_plan_days', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'plans',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('plan_weeks', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'plan_weeks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('plan_sessions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'routines',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('plan_sessions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'routines',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('sessions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'plan_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('sessions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'import_jobs',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('sessions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('set_logs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'set_logs',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('personal_records', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'plans',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('plan_enrollments', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$UserProfileTableTableCreateCompanionBuilder =
    UserProfileTableCompanion Function({
      Value<String> id,
      Value<String?> name,
      Value<String> goal,
      Value<String> level,
      Value<int> daysPerWeek,
      Value<String> units,
      Value<double?> bodyweightKg,
      Value<int?> ageYears,
      Value<String?> gender,
      Value<double?> heightCm,
      Value<bool> tutorialDone,
      Value<bool> onboardingDone,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$UserProfileTableTableUpdateCompanionBuilder =
    UserProfileTableCompanion Function({
      Value<String> id,
      Value<String?> name,
      Value<String> goal,
      Value<String> level,
      Value<int> daysPerWeek,
      Value<String> units,
      Value<double?> bodyweightKg,
      Value<int?> ageYears,
      Value<String?> gender,
      Value<double?> heightCm,
      Value<bool> tutorialDone,
      Value<bool> onboardingDone,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$UserProfileTableTableFilterComposer
    extends Composer<_$AppDatabase, $UserProfileTableTable> {
  $$UserProfileTableTableFilterComposer({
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

  ColumnFilters<String> get goal => $composableBuilder(
    column: $table.goal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get daysPerWeek => $composableBuilder(
    column: $table.daysPerWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get units => $composableBuilder(
    column: $table.units,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bodyweightKg => $composableBuilder(
    column: $table.bodyweightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ageYears => $composableBuilder(
    column: $table.ageYears,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get heightCm => $composableBuilder(
    column: $table.heightCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get tutorialDone => $composableBuilder(
    column: $table.tutorialDone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get onboardingDone => $composableBuilder(
    column: $table.onboardingDone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserProfileTableTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProfileTableTable> {
  $$UserProfileTableTableOrderingComposer({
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

  ColumnOrderings<String> get goal => $composableBuilder(
    column: $table.goal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get daysPerWeek => $composableBuilder(
    column: $table.daysPerWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get units => $composableBuilder(
    column: $table.units,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bodyweightKg => $composableBuilder(
    column: $table.bodyweightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ageYears => $composableBuilder(
    column: $table.ageYears,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get heightCm => $composableBuilder(
    column: $table.heightCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get tutorialDone => $composableBuilder(
    column: $table.tutorialDone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get onboardingDone => $composableBuilder(
    column: $table.onboardingDone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserProfileTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProfileTableTable> {
  $$UserProfileTableTableAnnotationComposer({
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

  GeneratedColumn<String> get goal =>
      $composableBuilder(column: $table.goal, builder: (column) => column);

  GeneratedColumn<String> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<int> get daysPerWeek => $composableBuilder(
    column: $table.daysPerWeek,
    builder: (column) => column,
  );

  GeneratedColumn<String> get units =>
      $composableBuilder(column: $table.units, builder: (column) => column);

  GeneratedColumn<double> get bodyweightKg => $composableBuilder(
    column: $table.bodyweightKg,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ageYears =>
      $composableBuilder(column: $table.ageYears, builder: (column) => column);

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<double> get heightCm =>
      $composableBuilder(column: $table.heightCm, builder: (column) => column);

  GeneratedColumn<bool> get tutorialDone => $composableBuilder(
    column: $table.tutorialDone,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get onboardingDone => $composableBuilder(
    column: $table.onboardingDone,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UserProfileTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserProfileTableTable,
          UserProfile,
          $$UserProfileTableTableFilterComposer,
          $$UserProfileTableTableOrderingComposer,
          $$UserProfileTableTableAnnotationComposer,
          $$UserProfileTableTableCreateCompanionBuilder,
          $$UserProfileTableTableUpdateCompanionBuilder,
          (
            UserProfile,
            BaseReferences<_$AppDatabase, $UserProfileTableTable, UserProfile>,
          ),
          UserProfile,
          PrefetchHooks Function()
        > {
  $$UserProfileTableTableTableManager(
    _$AppDatabase db,
    $UserProfileTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProfileTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProfileTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProfileTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<String> goal = const Value.absent(),
                Value<String> level = const Value.absent(),
                Value<int> daysPerWeek = const Value.absent(),
                Value<String> units = const Value.absent(),
                Value<double?> bodyweightKg = const Value.absent(),
                Value<int?> ageYears = const Value.absent(),
                Value<String?> gender = const Value.absent(),
                Value<double?> heightCm = const Value.absent(),
                Value<bool> tutorialDone = const Value.absent(),
                Value<bool> onboardingDone = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserProfileTableCompanion(
                id: id,
                name: name,
                goal: goal,
                level: level,
                daysPerWeek: daysPerWeek,
                units: units,
                bodyweightKg: bodyweightKg,
                ageYears: ageYears,
                gender: gender,
                heightCm: heightCm,
                tutorialDone: tutorialDone,
                onboardingDone: onboardingDone,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<String> goal = const Value.absent(),
                Value<String> level = const Value.absent(),
                Value<int> daysPerWeek = const Value.absent(),
                Value<String> units = const Value.absent(),
                Value<double?> bodyweightKg = const Value.absent(),
                Value<int?> ageYears = const Value.absent(),
                Value<String?> gender = const Value.absent(),
                Value<double?> heightCm = const Value.absent(),
                Value<bool> tutorialDone = const Value.absent(),
                Value<bool> onboardingDone = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserProfileTableCompanion.insert(
                id: id,
                name: name,
                goal: goal,
                level: level,
                daysPerWeek: daysPerWeek,
                units: units,
                bodyweightKg: bodyweightKg,
                ageYears: ageYears,
                gender: gender,
                heightCm: heightCm,
                tutorialDone: tutorialDone,
                onboardingDone: onboardingDone,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserProfileTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserProfileTableTable,
      UserProfile,
      $$UserProfileTableTableFilterComposer,
      $$UserProfileTableTableOrderingComposer,
      $$UserProfileTableTableAnnotationComposer,
      $$UserProfileTableTableCreateCompanionBuilder,
      $$UserProfileTableTableUpdateCompanionBuilder,
      (
        UserProfile,
        BaseReferences<_$AppDatabase, $UserProfileTableTable, UserProfile>,
      ),
      UserProfile,
      PrefetchHooks Function()
    >;
typedef $$SettingsTableTableCreateCompanionBuilder =
    SettingsTableCompanion Function({
      Value<String> id,
      Value<int> defaultSets,
      Value<int> defaultReps,
      Value<int> defaultRestSec,
      Value<double> barKg,
      Value<String> platesJson,
      Value<String> theme,
      Value<String?> locale,
      Value<int> streakFreezesMonth,
      Value<bool> showRir,
      Value<bool> suggestProgression,
      Value<String> accent,
      Value<bool> followSystemTheme,
      Value<bool> autoBackup,
      Value<DateTime?> lastBackupAt,
      Value<String?> lastBackupName,
      Value<int?> lastBackupBytes,
      Value<String> progressionRule,
      Value<double> incUpperKg,
      Value<double> incLowerKg,
      Value<double> incDumbbellKg,
      Value<bool> deloadAfterFails,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$SettingsTableTableUpdateCompanionBuilder =
    SettingsTableCompanion Function({
      Value<String> id,
      Value<int> defaultSets,
      Value<int> defaultReps,
      Value<int> defaultRestSec,
      Value<double> barKg,
      Value<String> platesJson,
      Value<String> theme,
      Value<String?> locale,
      Value<int> streakFreezesMonth,
      Value<bool> showRir,
      Value<bool> suggestProgression,
      Value<String> accent,
      Value<bool> followSystemTheme,
      Value<bool> autoBackup,
      Value<DateTime?> lastBackupAt,
      Value<String?> lastBackupName,
      Value<int?> lastBackupBytes,
      Value<String> progressionRule,
      Value<double> incUpperKg,
      Value<double> incLowerKg,
      Value<double> incDumbbellKg,
      Value<bool> deloadAfterFails,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$SettingsTableTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTableTable> {
  $$SettingsTableTableFilterComposer({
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

  ColumnFilters<int> get defaultSets => $composableBuilder(
    column: $table.defaultSets,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultReps => $composableBuilder(
    column: $table.defaultReps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultRestSec => $composableBuilder(
    column: $table.defaultRestSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get barKg => $composableBuilder(
    column: $table.barKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get platesJson => $composableBuilder(
    column: $table.platesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get theme => $composableBuilder(
    column: $table.theme,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get locale => $composableBuilder(
    column: $table.locale,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get streakFreezesMonth => $composableBuilder(
    column: $table.streakFreezesMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get showRir => $composableBuilder(
    column: $table.showRir,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get suggestProgression => $composableBuilder(
    column: $table.suggestProgression,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accent => $composableBuilder(
    column: $table.accent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get followSystemTheme => $composableBuilder(
    column: $table.followSystemTheme,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get autoBackup => $composableBuilder(
    column: $table.autoBackup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastBackupName => $composableBuilder(
    column: $table.lastBackupName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastBackupBytes => $composableBuilder(
    column: $table.lastBackupBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get progressionRule => $composableBuilder(
    column: $table.progressionRule,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get incUpperKg => $composableBuilder(
    column: $table.incUpperKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get incLowerKg => $composableBuilder(
    column: $table.incLowerKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get incDumbbellKg => $composableBuilder(
    column: $table.incDumbbellKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deloadAfterFails => $composableBuilder(
    column: $table.deloadAfterFails,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettingsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTableTable> {
  $$SettingsTableTableOrderingComposer({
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

  ColumnOrderings<int> get defaultSets => $composableBuilder(
    column: $table.defaultSets,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultReps => $composableBuilder(
    column: $table.defaultReps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultRestSec => $composableBuilder(
    column: $table.defaultRestSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get barKg => $composableBuilder(
    column: $table.barKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get platesJson => $composableBuilder(
    column: $table.platesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get theme => $composableBuilder(
    column: $table.theme,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get locale => $composableBuilder(
    column: $table.locale,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get streakFreezesMonth => $composableBuilder(
    column: $table.streakFreezesMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get showRir => $composableBuilder(
    column: $table.showRir,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get suggestProgression => $composableBuilder(
    column: $table.suggestProgression,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accent => $composableBuilder(
    column: $table.accent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get followSystemTheme => $composableBuilder(
    column: $table.followSystemTheme,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get autoBackup => $composableBuilder(
    column: $table.autoBackup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastBackupName => $composableBuilder(
    column: $table.lastBackupName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastBackupBytes => $composableBuilder(
    column: $table.lastBackupBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get progressionRule => $composableBuilder(
    column: $table.progressionRule,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get incUpperKg => $composableBuilder(
    column: $table.incUpperKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get incLowerKg => $composableBuilder(
    column: $table.incLowerKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get incDumbbellKg => $composableBuilder(
    column: $table.incDumbbellKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deloadAfterFails => $composableBuilder(
    column: $table.deloadAfterFails,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTableTable> {
  $$SettingsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get defaultSets => $composableBuilder(
    column: $table.defaultSets,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultReps => $composableBuilder(
    column: $table.defaultReps,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultRestSec => $composableBuilder(
    column: $table.defaultRestSec,
    builder: (column) => column,
  );

  GeneratedColumn<double> get barKg =>
      $composableBuilder(column: $table.barKg, builder: (column) => column);

  GeneratedColumn<String> get platesJson => $composableBuilder(
    column: $table.platesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get theme =>
      $composableBuilder(column: $table.theme, builder: (column) => column);

  GeneratedColumn<String> get locale =>
      $composableBuilder(column: $table.locale, builder: (column) => column);

  GeneratedColumn<int> get streakFreezesMonth => $composableBuilder(
    column: $table.streakFreezesMonth,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get showRir =>
      $composableBuilder(column: $table.showRir, builder: (column) => column);

  GeneratedColumn<bool> get suggestProgression => $composableBuilder(
    column: $table.suggestProgression,
    builder: (column) => column,
  );

  GeneratedColumn<String> get accent =>
      $composableBuilder(column: $table.accent, builder: (column) => column);

  GeneratedColumn<bool> get followSystemTheme => $composableBuilder(
    column: $table.followSystemTheme,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get autoBackup => $composableBuilder(
    column: $table.autoBackup,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastBackupName => $composableBuilder(
    column: $table.lastBackupName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastBackupBytes => $composableBuilder(
    column: $table.lastBackupBytes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get progressionRule => $composableBuilder(
    column: $table.progressionRule,
    builder: (column) => column,
  );

  GeneratedColumn<double> get incUpperKg => $composableBuilder(
    column: $table.incUpperKg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get incLowerKg => $composableBuilder(
    column: $table.incLowerKg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get incDumbbellKg => $composableBuilder(
    column: $table.incDumbbellKg,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deloadAfterFails => $composableBuilder(
    column: $table.deloadAfterFails,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SettingsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsTableTable,
          AppSettings,
          $$SettingsTableTableFilterComposer,
          $$SettingsTableTableOrderingComposer,
          $$SettingsTableTableAnnotationComposer,
          $$SettingsTableTableCreateCompanionBuilder,
          $$SettingsTableTableUpdateCompanionBuilder,
          (
            AppSettings,
            BaseReferences<_$AppDatabase, $SettingsTableTable, AppSettings>,
          ),
          AppSettings,
          PrefetchHooks Function()
        > {
  $$SettingsTableTableTableManager(_$AppDatabase db, $SettingsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> defaultSets = const Value.absent(),
                Value<int> defaultReps = const Value.absent(),
                Value<int> defaultRestSec = const Value.absent(),
                Value<double> barKg = const Value.absent(),
                Value<String> platesJson = const Value.absent(),
                Value<String> theme = const Value.absent(),
                Value<String?> locale = const Value.absent(),
                Value<int> streakFreezesMonth = const Value.absent(),
                Value<bool> showRir = const Value.absent(),
                Value<bool> suggestProgression = const Value.absent(),
                Value<String> accent = const Value.absent(),
                Value<bool> followSystemTheme = const Value.absent(),
                Value<bool> autoBackup = const Value.absent(),
                Value<DateTime?> lastBackupAt = const Value.absent(),
                Value<String?> lastBackupName = const Value.absent(),
                Value<int?> lastBackupBytes = const Value.absent(),
                Value<String> progressionRule = const Value.absent(),
                Value<double> incUpperKg = const Value.absent(),
                Value<double> incLowerKg = const Value.absent(),
                Value<double> incDumbbellKg = const Value.absent(),
                Value<bool> deloadAfterFails = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SettingsTableCompanion(
                id: id,
                defaultSets: defaultSets,
                defaultReps: defaultReps,
                defaultRestSec: defaultRestSec,
                barKg: barKg,
                platesJson: platesJson,
                theme: theme,
                locale: locale,
                streakFreezesMonth: streakFreezesMonth,
                showRir: showRir,
                suggestProgression: suggestProgression,
                accent: accent,
                followSystemTheme: followSystemTheme,
                autoBackup: autoBackup,
                lastBackupAt: lastBackupAt,
                lastBackupName: lastBackupName,
                lastBackupBytes: lastBackupBytes,
                progressionRule: progressionRule,
                incUpperKg: incUpperKg,
                incLowerKg: incLowerKg,
                incDumbbellKg: incDumbbellKg,
                deloadAfterFails: deloadAfterFails,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> defaultSets = const Value.absent(),
                Value<int> defaultReps = const Value.absent(),
                Value<int> defaultRestSec = const Value.absent(),
                Value<double> barKg = const Value.absent(),
                Value<String> platesJson = const Value.absent(),
                Value<String> theme = const Value.absent(),
                Value<String?> locale = const Value.absent(),
                Value<int> streakFreezesMonth = const Value.absent(),
                Value<bool> showRir = const Value.absent(),
                Value<bool> suggestProgression = const Value.absent(),
                Value<String> accent = const Value.absent(),
                Value<bool> followSystemTheme = const Value.absent(),
                Value<bool> autoBackup = const Value.absent(),
                Value<DateTime?> lastBackupAt = const Value.absent(),
                Value<String?> lastBackupName = const Value.absent(),
                Value<int?> lastBackupBytes = const Value.absent(),
                Value<String> progressionRule = const Value.absent(),
                Value<double> incUpperKg = const Value.absent(),
                Value<double> incLowerKg = const Value.absent(),
                Value<double> incDumbbellKg = const Value.absent(),
                Value<bool> deloadAfterFails = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SettingsTableCompanion.insert(
                id: id,
                defaultSets: defaultSets,
                defaultReps: defaultReps,
                defaultRestSec: defaultRestSec,
                barKg: barKg,
                platesJson: platesJson,
                theme: theme,
                locale: locale,
                streakFreezesMonth: streakFreezesMonth,
                showRir: showRir,
                suggestProgression: suggestProgression,
                accent: accent,
                followSystemTheme: followSystemTheme,
                autoBackup: autoBackup,
                lastBackupAt: lastBackupAt,
                lastBackupName: lastBackupName,
                lastBackupBytes: lastBackupBytes,
                progressionRule: progressionRule,
                incUpperKg: incUpperKg,
                incLowerKg: incLowerKg,
                incDumbbellKg: incDumbbellKg,
                deloadAfterFails: deloadAfterFails,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsTableTable,
      AppSettings,
      $$SettingsTableTableFilterComposer,
      $$SettingsTableTableOrderingComposer,
      $$SettingsTableTableAnnotationComposer,
      $$SettingsTableTableCreateCompanionBuilder,
      $$SettingsTableTableUpdateCompanionBuilder,
      (
        AppSettings,
        BaseReferences<_$AppDatabase, $SettingsTableTable, AppSettings>,
      ),
      AppSettings,
      PrefetchHooks Function()
    >;
typedef $$AppMetaTableTableCreateCompanionBuilder =
    AppMetaTableCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$AppMetaTableTableUpdateCompanionBuilder =
    AppMetaTableCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$AppMetaTableTableFilterComposer
    extends Composer<_$AppDatabase, $AppMetaTableTable> {
  $$AppMetaTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppMetaTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AppMetaTableTable> {
  $$AppMetaTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppMetaTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppMetaTableTable> {
  $$AppMetaTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$AppMetaTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppMetaTableTable,
          AppMetaEntry,
          $$AppMetaTableTableFilterComposer,
          $$AppMetaTableTableOrderingComposer,
          $$AppMetaTableTableAnnotationComposer,
          $$AppMetaTableTableCreateCompanionBuilder,
          $$AppMetaTableTableUpdateCompanionBuilder,
          (
            AppMetaEntry,
            BaseReferences<_$AppDatabase, $AppMetaTableTable, AppMetaEntry>,
          ),
          AppMetaEntry,
          PrefetchHooks Function()
        > {
  $$AppMetaTableTableTableManager(_$AppDatabase db, $AppMetaTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppMetaTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppMetaTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppMetaTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppMetaTableCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => AppMetaTableCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppMetaTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppMetaTableTable,
      AppMetaEntry,
      $$AppMetaTableTableFilterComposer,
      $$AppMetaTableTableOrderingComposer,
      $$AppMetaTableTableAnnotationComposer,
      $$AppMetaTableTableCreateCompanionBuilder,
      $$AppMetaTableTableUpdateCompanionBuilder,
      (
        AppMetaEntry,
        BaseReferences<_$AppDatabase, $AppMetaTableTable, AppMetaEntry>,
      ),
      AppMetaEntry,
      PrefetchHooks Function()
    >;
typedef $$ExercisesTableCreateCompanionBuilder =
    ExercisesCompanion Function({
      required String id,
      required String nameEs,
      required String nameEn,
      required String slug,
      required String type,
      Value<String> logType,
      Value<List<String>> equipmentJson,
      Value<int> difficulty,
      Value<bool> isCustom,
      Value<bool> isFavorite,
      Value<int> contentVersion,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$ExercisesTableUpdateCompanionBuilder =
    ExercisesCompanion Function({
      Value<String> id,
      Value<String> nameEs,
      Value<String> nameEn,
      Value<String> slug,
      Value<String> type,
      Value<String> logType,
      Value<List<String>> equipmentJson,
      Value<int> difficulty,
      Value<bool> isCustom,
      Value<bool> isFavorite,
      Value<int> contentVersion,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$ExercisesTableReferences
    extends BaseReferences<_$AppDatabase, $ExercisesTable, Exercise> {
  $$ExercisesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ExerciseContentsTable, List<ExerciseContent>>
  _exerciseContentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.exerciseContents,
    aliasName: $_aliasNameGenerator(
      db.exercises.id,
      db.exerciseContents.exerciseId,
    ),
  );

  $$ExerciseContentsTableProcessedTableManager get exerciseContentsRefs {
    final manager = $$ExerciseContentsTableTableManager(
      $_db,
      $_db.exerciseContents,
    ).filter((f) => f.exerciseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _exerciseContentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ExerciseMusclesTable, List<ExerciseMuscle>>
  _exerciseMusclesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.exerciseMuscles,
    aliasName: $_aliasNameGenerator(
      db.exercises.id,
      db.exerciseMuscles.exerciseId,
    ),
  );

  $$ExerciseMusclesTableProcessedTableManager get exerciseMusclesRefs {
    final manager = $$ExerciseMusclesTableTableManager(
      $_db,
      $_db.exerciseMuscles,
    ).filter((f) => f.exerciseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _exerciseMusclesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RoutineExercisesTable, List<RoutineExercise>>
  _routineExercisesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.routineExercises,
    aliasName: $_aliasNameGenerator(
      db.exercises.id,
      db.routineExercises.exerciseId,
    ),
  );

  $$RoutineExercisesTableProcessedTableManager get routineExercisesRefs {
    final manager = $$RoutineExercisesTableTableManager(
      $_db,
      $_db.routineExercises,
    ).filter((f) => f.exerciseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _routineExercisesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SetLogsTable, List<SetLog>> _setLogsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.setLogs,
    aliasName: $_aliasNameGenerator(db.exercises.id, db.setLogs.exerciseId),
  );

  $$SetLogsTableProcessedTableManager get setLogsRefs {
    final manager = $$SetLogsTableTableManager(
      $_db,
      $_db.setLogs,
    ).filter((f) => f.exerciseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_setLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PersonalRecordsTable, List<PersonalRecord>>
  _personalRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.personalRecords,
    aliasName: $_aliasNameGenerator(
      db.exercises.id,
      db.personalRecords.exerciseId,
    ),
  );

  $$PersonalRecordsTableProcessedTableManager get personalRecordsRefs {
    final manager = $$PersonalRecordsTableTableManager(
      $_db,
      $_db.personalRecords,
    ).filter((f) => f.exerciseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _personalRecordsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ExercisesTableFilterComposer
    extends Composer<_$AppDatabase, $ExercisesTable> {
  $$ExercisesTableFilterComposer({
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

  ColumnFilters<String> get nameEs => $composableBuilder(
    column: $table.nameEs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logType => $composableBuilder(
    column: $table.logType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get equipmentJson => $composableBuilder(
    column: $table.equipmentJson,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> exerciseContentsRefs(
    Expression<bool> Function($$ExerciseContentsTableFilterComposer f) f,
  ) {
    final $$ExerciseContentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.exerciseContents,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExerciseContentsTableFilterComposer(
            $db: $db,
            $table: $db.exerciseContents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> exerciseMusclesRefs(
    Expression<bool> Function($$ExerciseMusclesTableFilterComposer f) f,
  ) {
    final $$ExerciseMusclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.exerciseMuscles,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExerciseMusclesTableFilterComposer(
            $db: $db,
            $table: $db.exerciseMuscles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> routineExercisesRefs(
    Expression<bool> Function($$RoutineExercisesTableFilterComposer f) f,
  ) {
    final $$RoutineExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routineExercises,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutineExercisesTableFilterComposer(
            $db: $db,
            $table: $db.routineExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> setLogsRefs(
    Expression<bool> Function($$SetLogsTableFilterComposer f) f,
  ) {
    final $$SetLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.setLogs,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SetLogsTableFilterComposer(
            $db: $db,
            $table: $db.setLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> personalRecordsRefs(
    Expression<bool> Function($$PersonalRecordsTableFilterComposer f) f,
  ) {
    final $$PersonalRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.personalRecords,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PersonalRecordsTableFilterComposer(
            $db: $db,
            $table: $db.personalRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExercisesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExercisesTable> {
  $$ExercisesTableOrderingComposer({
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

  ColumnOrderings<String> get nameEs => $composableBuilder(
    column: $table.nameEs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logType => $composableBuilder(
    column: $table.logType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get equipmentJson => $composableBuilder(
    column: $table.equipmentJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExercisesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExercisesTable> {
  $$ExercisesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nameEs =>
      $composableBuilder(column: $table.nameEs, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get logType =>
      $composableBuilder(column: $table.logType, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get equipmentJson =>
      $composableBuilder(
        column: $table.equipmentJson,
        builder: (column) => column,
      );

  GeneratedColumn<int> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCustom =>
      $composableBuilder(column: $table.isCustom, builder: (column) => column);

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => column,
  );

  GeneratedColumn<int> get contentVersion => $composableBuilder(
    column: $table.contentVersion,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  Expression<T> exerciseContentsRefs<T extends Object>(
    Expression<T> Function($$ExerciseContentsTableAnnotationComposer a) f,
  ) {
    final $$ExerciseContentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.exerciseContents,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExerciseContentsTableAnnotationComposer(
            $db: $db,
            $table: $db.exerciseContents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> exerciseMusclesRefs<T extends Object>(
    Expression<T> Function($$ExerciseMusclesTableAnnotationComposer a) f,
  ) {
    final $$ExerciseMusclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.exerciseMuscles,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExerciseMusclesTableAnnotationComposer(
            $db: $db,
            $table: $db.exerciseMuscles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> routineExercisesRefs<T extends Object>(
    Expression<T> Function($$RoutineExercisesTableAnnotationComposer a) f,
  ) {
    final $$RoutineExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routineExercises,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutineExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.routineExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> setLogsRefs<T extends Object>(
    Expression<T> Function($$SetLogsTableAnnotationComposer a) f,
  ) {
    final $$SetLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.setLogs,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SetLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.setLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> personalRecordsRefs<T extends Object>(
    Expression<T> Function($$PersonalRecordsTableAnnotationComposer a) f,
  ) {
    final $$PersonalRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.personalRecords,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PersonalRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.personalRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExercisesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExercisesTable,
          Exercise,
          $$ExercisesTableFilterComposer,
          $$ExercisesTableOrderingComposer,
          $$ExercisesTableAnnotationComposer,
          $$ExercisesTableCreateCompanionBuilder,
          $$ExercisesTableUpdateCompanionBuilder,
          (Exercise, $$ExercisesTableReferences),
          Exercise,
          PrefetchHooks Function({
            bool exerciseContentsRefs,
            bool exerciseMusclesRefs,
            bool routineExercisesRefs,
            bool setLogsRefs,
            bool personalRecordsRefs,
          })
        > {
  $$ExercisesTableTableManager(_$AppDatabase db, $ExercisesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExercisesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExercisesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExercisesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> nameEs = const Value.absent(),
                Value<String> nameEn = const Value.absent(),
                Value<String> slug = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> logType = const Value.absent(),
                Value<List<String>> equipmentJson = const Value.absent(),
                Value<int> difficulty = const Value.absent(),
                Value<bool> isCustom = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExercisesCompanion(
                id: id,
                nameEs: nameEs,
                nameEn: nameEn,
                slug: slug,
                type: type,
                logType: logType,
                equipmentJson: equipmentJson,
                difficulty: difficulty,
                isCustom: isCustom,
                isFavorite: isFavorite,
                contentVersion: contentVersion,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String nameEs,
                required String nameEn,
                required String slug,
                required String type,
                Value<String> logType = const Value.absent(),
                Value<List<String>> equipmentJson = const Value.absent(),
                Value<int> difficulty = const Value.absent(),
                Value<bool> isCustom = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<int> contentVersion = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExercisesCompanion.insert(
                id: id,
                nameEs: nameEs,
                nameEn: nameEn,
                slug: slug,
                type: type,
                logType: logType,
                equipmentJson: equipmentJson,
                difficulty: difficulty,
                isCustom: isCustom,
                isFavorite: isFavorite,
                contentVersion: contentVersion,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ExercisesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                exerciseContentsRefs = false,
                exerciseMusclesRefs = false,
                routineExercisesRefs = false,
                setLogsRefs = false,
                personalRecordsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (exerciseContentsRefs) db.exerciseContents,
                    if (exerciseMusclesRefs) db.exerciseMuscles,
                    if (routineExercisesRefs) db.routineExercises,
                    if (setLogsRefs) db.setLogs,
                    if (personalRecordsRefs) db.personalRecords,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (exerciseContentsRefs)
                        await $_getPrefetchedData<
                          Exercise,
                          $ExercisesTable,
                          ExerciseContent
                        >(
                          currentTable: table,
                          referencedTable: $$ExercisesTableReferences
                              ._exerciseContentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExercisesTableReferences(
                                db,
                                table,
                                p0,
                              ).exerciseContentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.exerciseId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (exerciseMusclesRefs)
                        await $_getPrefetchedData<
                          Exercise,
                          $ExercisesTable,
                          ExerciseMuscle
                        >(
                          currentTable: table,
                          referencedTable: $$ExercisesTableReferences
                              ._exerciseMusclesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExercisesTableReferences(
                                db,
                                table,
                                p0,
                              ).exerciseMusclesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.exerciseId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (routineExercisesRefs)
                        await $_getPrefetchedData<
                          Exercise,
                          $ExercisesTable,
                          RoutineExercise
                        >(
                          currentTable: table,
                          referencedTable: $$ExercisesTableReferences
                              ._routineExercisesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExercisesTableReferences(
                                db,
                                table,
                                p0,
                              ).routineExercisesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.exerciseId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (setLogsRefs)
                        await $_getPrefetchedData<
                          Exercise,
                          $ExercisesTable,
                          SetLog
                        >(
                          currentTable: table,
                          referencedTable: $$ExercisesTableReferences
                              ._setLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExercisesTableReferences(
                                db,
                                table,
                                p0,
                              ).setLogsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.exerciseId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (personalRecordsRefs)
                        await $_getPrefetchedData<
                          Exercise,
                          $ExercisesTable,
                          PersonalRecord
                        >(
                          currentTable: table,
                          referencedTable: $$ExercisesTableReferences
                              ._personalRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExercisesTableReferences(
                                db,
                                table,
                                p0,
                              ).personalRecordsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.exerciseId == item.id,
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

typedef $$ExercisesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExercisesTable,
      Exercise,
      $$ExercisesTableFilterComposer,
      $$ExercisesTableOrderingComposer,
      $$ExercisesTableAnnotationComposer,
      $$ExercisesTableCreateCompanionBuilder,
      $$ExercisesTableUpdateCompanionBuilder,
      (Exercise, $$ExercisesTableReferences),
      Exercise,
      PrefetchHooks Function({
        bool exerciseContentsRefs,
        bool exerciseMusclesRefs,
        bool routineExercisesRefs,
        bool setLogsRefs,
        bool personalRecordsRefs,
      })
    >;
typedef $$ExerciseContentsTableCreateCompanionBuilder =
    ExerciseContentsCompanion Function({
      required String exerciseId,
      required String descriptionEs,
      Value<String?> descriptionEn,
      required String purposeEs,
      Value<String?> purposeEn,
      required List<String> stepsJson,
      required List<String> benefitsJson,
      required String mistakesJson,
      Value<String> demoFramesJson,
      Value<String?> breathingEs,
      Value<String?> videoUrl,
      Value<String?> extrasJson,
      Value<String?> contentEnJson,
      Value<int> rowid,
    });
typedef $$ExerciseContentsTableUpdateCompanionBuilder =
    ExerciseContentsCompanion Function({
      Value<String> exerciseId,
      Value<String> descriptionEs,
      Value<String?> descriptionEn,
      Value<String> purposeEs,
      Value<String?> purposeEn,
      Value<List<String>> stepsJson,
      Value<List<String>> benefitsJson,
      Value<String> mistakesJson,
      Value<String> demoFramesJson,
      Value<String?> breathingEs,
      Value<String?> videoUrl,
      Value<String?> extrasJson,
      Value<String?> contentEnJson,
      Value<int> rowid,
    });

final class $$ExerciseContentsTableReferences
    extends
        BaseReferences<_$AppDatabase, $ExerciseContentsTable, ExerciseContent> {
  $$ExerciseContentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ExercisesTable _exerciseIdTable(_$AppDatabase db) =>
      db.exercises.createAlias(
        $_aliasNameGenerator(db.exerciseContents.exerciseId, db.exercises.id),
      );

  $$ExercisesTableProcessedTableManager get exerciseId {
    final $_column = $_itemColumn<String>('exercise_id')!;

    final manager = $$ExercisesTableTableManager(
      $_db,
      $_db.exercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ExerciseContentsTableFilterComposer
    extends Composer<_$AppDatabase, $ExerciseContentsTable> {
  $$ExerciseContentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get descriptionEs => $composableBuilder(
    column: $table.descriptionEs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descriptionEn => $composableBuilder(
    column: $table.descriptionEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get purposeEs => $composableBuilder(
    column: $table.purposeEs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get purposeEn => $composableBuilder(
    column: $table.purposeEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get stepsJson => $composableBuilder(
    column: $table.stepsJson,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get benefitsJson => $composableBuilder(
    column: $table.benefitsJson,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get mistakesJson => $composableBuilder(
    column: $table.mistakesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get demoFramesJson => $composableBuilder(
    column: $table.demoFramesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get breathingEs => $composableBuilder(
    column: $table.breathingEs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get videoUrl => $composableBuilder(
    column: $table.videoUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get extrasJson => $composableBuilder(
    column: $table.extrasJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contentEnJson => $composableBuilder(
    column: $table.contentEnJson,
    builder: (column) => ColumnFilters(column),
  );

  $$ExercisesTableFilterComposer get exerciseId {
    final $$ExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableFilterComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExerciseContentsTableOrderingComposer
    extends Composer<_$AppDatabase, $ExerciseContentsTable> {
  $$ExerciseContentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get descriptionEs => $composableBuilder(
    column: $table.descriptionEs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descriptionEn => $composableBuilder(
    column: $table.descriptionEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get purposeEs => $composableBuilder(
    column: $table.purposeEs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get purposeEn => $composableBuilder(
    column: $table.purposeEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stepsJson => $composableBuilder(
    column: $table.stepsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get benefitsJson => $composableBuilder(
    column: $table.benefitsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mistakesJson => $composableBuilder(
    column: $table.mistakesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get demoFramesJson => $composableBuilder(
    column: $table.demoFramesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get breathingEs => $composableBuilder(
    column: $table.breathingEs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get videoUrl => $composableBuilder(
    column: $table.videoUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get extrasJson => $composableBuilder(
    column: $table.extrasJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contentEnJson => $composableBuilder(
    column: $table.contentEnJson,
    builder: (column) => ColumnOrderings(column),
  );

  $$ExercisesTableOrderingComposer get exerciseId {
    final $$ExercisesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableOrderingComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExerciseContentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExerciseContentsTable> {
  $$ExerciseContentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get descriptionEs => $composableBuilder(
    column: $table.descriptionEs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get descriptionEn => $composableBuilder(
    column: $table.descriptionEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get purposeEs =>
      $composableBuilder(column: $table.purposeEs, builder: (column) => column);

  GeneratedColumn<String> get purposeEn =>
      $composableBuilder(column: $table.purposeEn, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get stepsJson =>
      $composableBuilder(column: $table.stepsJson, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get benefitsJson =>
      $composableBuilder(
        column: $table.benefitsJson,
        builder: (column) => column,
      );

  GeneratedColumn<String> get mistakesJson => $composableBuilder(
    column: $table.mistakesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get demoFramesJson => $composableBuilder(
    column: $table.demoFramesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get breathingEs => $composableBuilder(
    column: $table.breathingEs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get videoUrl =>
      $composableBuilder(column: $table.videoUrl, builder: (column) => column);

  GeneratedColumn<String> get extrasJson => $composableBuilder(
    column: $table.extrasJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contentEnJson => $composableBuilder(
    column: $table.contentEnJson,
    builder: (column) => column,
  );

  $$ExercisesTableAnnotationComposer get exerciseId {
    final $$ExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExerciseContentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExerciseContentsTable,
          ExerciseContent,
          $$ExerciseContentsTableFilterComposer,
          $$ExerciseContentsTableOrderingComposer,
          $$ExerciseContentsTableAnnotationComposer,
          $$ExerciseContentsTableCreateCompanionBuilder,
          $$ExerciseContentsTableUpdateCompanionBuilder,
          (ExerciseContent, $$ExerciseContentsTableReferences),
          ExerciseContent,
          PrefetchHooks Function({bool exerciseId})
        > {
  $$ExerciseContentsTableTableManager(
    _$AppDatabase db,
    $ExerciseContentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExerciseContentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExerciseContentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExerciseContentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> exerciseId = const Value.absent(),
                Value<String> descriptionEs = const Value.absent(),
                Value<String?> descriptionEn = const Value.absent(),
                Value<String> purposeEs = const Value.absent(),
                Value<String?> purposeEn = const Value.absent(),
                Value<List<String>> stepsJson = const Value.absent(),
                Value<List<String>> benefitsJson = const Value.absent(),
                Value<String> mistakesJson = const Value.absent(),
                Value<String> demoFramesJson = const Value.absent(),
                Value<String?> breathingEs = const Value.absent(),
                Value<String?> videoUrl = const Value.absent(),
                Value<String?> extrasJson = const Value.absent(),
                Value<String?> contentEnJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExerciseContentsCompanion(
                exerciseId: exerciseId,
                descriptionEs: descriptionEs,
                descriptionEn: descriptionEn,
                purposeEs: purposeEs,
                purposeEn: purposeEn,
                stepsJson: stepsJson,
                benefitsJson: benefitsJson,
                mistakesJson: mistakesJson,
                demoFramesJson: demoFramesJson,
                breathingEs: breathingEs,
                videoUrl: videoUrl,
                extrasJson: extrasJson,
                contentEnJson: contentEnJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String exerciseId,
                required String descriptionEs,
                Value<String?> descriptionEn = const Value.absent(),
                required String purposeEs,
                Value<String?> purposeEn = const Value.absent(),
                required List<String> stepsJson,
                required List<String> benefitsJson,
                required String mistakesJson,
                Value<String> demoFramesJson = const Value.absent(),
                Value<String?> breathingEs = const Value.absent(),
                Value<String?> videoUrl = const Value.absent(),
                Value<String?> extrasJson = const Value.absent(),
                Value<String?> contentEnJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExerciseContentsCompanion.insert(
                exerciseId: exerciseId,
                descriptionEs: descriptionEs,
                descriptionEn: descriptionEn,
                purposeEs: purposeEs,
                purposeEn: purposeEn,
                stepsJson: stepsJson,
                benefitsJson: benefitsJson,
                mistakesJson: mistakesJson,
                demoFramesJson: demoFramesJson,
                breathingEs: breathingEs,
                videoUrl: videoUrl,
                extrasJson: extrasJson,
                contentEnJson: contentEnJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ExerciseContentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({exerciseId = false}) {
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
                    if (exerciseId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.exerciseId,
                                referencedTable:
                                    $$ExerciseContentsTableReferences
                                        ._exerciseIdTable(db),
                                referencedColumn:
                                    $$ExerciseContentsTableReferences
                                        ._exerciseIdTable(db)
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

typedef $$ExerciseContentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExerciseContentsTable,
      ExerciseContent,
      $$ExerciseContentsTableFilterComposer,
      $$ExerciseContentsTableOrderingComposer,
      $$ExerciseContentsTableAnnotationComposer,
      $$ExerciseContentsTableCreateCompanionBuilder,
      $$ExerciseContentsTableUpdateCompanionBuilder,
      (ExerciseContent, $$ExerciseContentsTableReferences),
      ExerciseContent,
      PrefetchHooks Function({bool exerciseId})
    >;
typedef $$ExerciseMusclesTableCreateCompanionBuilder =
    ExerciseMusclesCompanion Function({
      required String exerciseId,
      required String muscle,
      required String role,
      Value<int> pct,
      Value<int> rowid,
    });
typedef $$ExerciseMusclesTableUpdateCompanionBuilder =
    ExerciseMusclesCompanion Function({
      Value<String> exerciseId,
      Value<String> muscle,
      Value<String> role,
      Value<int> pct,
      Value<int> rowid,
    });

final class $$ExerciseMusclesTableReferences
    extends
        BaseReferences<_$AppDatabase, $ExerciseMusclesTable, ExerciseMuscle> {
  $$ExerciseMusclesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ExercisesTable _exerciseIdTable(_$AppDatabase db) =>
      db.exercises.createAlias(
        $_aliasNameGenerator(db.exerciseMuscles.exerciseId, db.exercises.id),
      );

  $$ExercisesTableProcessedTableManager get exerciseId {
    final $_column = $_itemColumn<String>('exercise_id')!;

    final manager = $$ExercisesTableTableManager(
      $_db,
      $_db.exercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ExerciseMusclesTableFilterComposer
    extends Composer<_$AppDatabase, $ExerciseMusclesTable> {
  $$ExerciseMusclesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get muscle => $composableBuilder(
    column: $table.muscle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pct => $composableBuilder(
    column: $table.pct,
    builder: (column) => ColumnFilters(column),
  );

  $$ExercisesTableFilterComposer get exerciseId {
    final $$ExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableFilterComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExerciseMusclesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExerciseMusclesTable> {
  $$ExerciseMusclesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get muscle => $composableBuilder(
    column: $table.muscle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pct => $composableBuilder(
    column: $table.pct,
    builder: (column) => ColumnOrderings(column),
  );

  $$ExercisesTableOrderingComposer get exerciseId {
    final $$ExercisesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableOrderingComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExerciseMusclesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExerciseMusclesTable> {
  $$ExerciseMusclesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get muscle =>
      $composableBuilder(column: $table.muscle, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<int> get pct =>
      $composableBuilder(column: $table.pct, builder: (column) => column);

  $$ExercisesTableAnnotationComposer get exerciseId {
    final $$ExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExerciseMusclesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExerciseMusclesTable,
          ExerciseMuscle,
          $$ExerciseMusclesTableFilterComposer,
          $$ExerciseMusclesTableOrderingComposer,
          $$ExerciseMusclesTableAnnotationComposer,
          $$ExerciseMusclesTableCreateCompanionBuilder,
          $$ExerciseMusclesTableUpdateCompanionBuilder,
          (ExerciseMuscle, $$ExerciseMusclesTableReferences),
          ExerciseMuscle,
          PrefetchHooks Function({bool exerciseId})
        > {
  $$ExerciseMusclesTableTableManager(
    _$AppDatabase db,
    $ExerciseMusclesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExerciseMusclesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExerciseMusclesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExerciseMusclesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> exerciseId = const Value.absent(),
                Value<String> muscle = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<int> pct = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExerciseMusclesCompanion(
                exerciseId: exerciseId,
                muscle: muscle,
                role: role,
                pct: pct,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String exerciseId,
                required String muscle,
                required String role,
                Value<int> pct = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExerciseMusclesCompanion.insert(
                exerciseId: exerciseId,
                muscle: muscle,
                role: role,
                pct: pct,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ExerciseMusclesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({exerciseId = false}) {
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
                    if (exerciseId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.exerciseId,
                                referencedTable:
                                    $$ExerciseMusclesTableReferences
                                        ._exerciseIdTable(db),
                                referencedColumn:
                                    $$ExerciseMusclesTableReferences
                                        ._exerciseIdTable(db)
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

typedef $$ExerciseMusclesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExerciseMusclesTable,
      ExerciseMuscle,
      $$ExerciseMusclesTableFilterComposer,
      $$ExerciseMusclesTableOrderingComposer,
      $$ExerciseMusclesTableAnnotationComposer,
      $$ExerciseMusclesTableCreateCompanionBuilder,
      $$ExerciseMusclesTableUpdateCompanionBuilder,
      (ExerciseMuscle, $$ExerciseMusclesTableReferences),
      ExerciseMuscle,
      PrefetchHooks Function({bool exerciseId})
    >;
typedef $$RoutinesTableCreateCompanionBuilder =
    RoutinesCompanion Function({
      required String id,
      required String name,
      Value<String?> color,
      Value<String?> notes,
      Value<String?> sourceTemplateId,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$RoutinesTableUpdateCompanionBuilder =
    RoutinesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String?> color,
      Value<String?> notes,
      Value<String?> sourceTemplateId,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$RoutinesTableReferences
    extends BaseReferences<_$AppDatabase, $RoutinesTable, Routine> {
  $$RoutinesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$RoutineExercisesTable, List<RoutineExercise>>
  _routineExercisesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.routineExercises,
    aliasName: $_aliasNameGenerator(
      db.routines.id,
      db.routineExercises.routineId,
    ),
  );

  $$RoutineExercisesTableProcessedTableManager get routineExercisesRefs {
    final manager = $$RoutineExercisesTableTableManager(
      $_db,
      $_db.routineExercises,
    ).filter((f) => f.routineId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _routineExercisesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$WeekPlanDaysTable, List<WeekPlanDay>>
  _weekPlanDaysRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.weekPlanDays,
    aliasName: $_aliasNameGenerator(db.routines.id, db.weekPlanDays.routineId),
  );

  $$WeekPlanDaysTableProcessedTableManager get weekPlanDaysRefs {
    final manager = $$WeekPlanDaysTableTableManager(
      $_db,
      $_db.weekPlanDays,
    ).filter((f) => f.routineId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_weekPlanDaysRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PlanSessionsTable, List<PlanSession>>
  _planSessionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.planSessions,
    aliasName: $_aliasNameGenerator(db.routines.id, db.planSessions.routineId),
  );

  $$PlanSessionsTableProcessedTableManager get planSessionsRefs {
    final manager = $$PlanSessionsTableTableManager(
      $_db,
      $_db.planSessions,
    ).filter((f) => f.routineId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_planSessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SessionsTable, List<Session>> _sessionsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.sessions,
    aliasName: $_aliasNameGenerator(db.routines.id, db.sessions.routineId),
  );

  $$SessionsTableProcessedTableManager get sessionsRefs {
    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.routineId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_sessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RoutinesTableFilterComposer
    extends Composer<_$AppDatabase, $RoutinesTable> {
  $$RoutinesTableFilterComposer({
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

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceTemplateId => $composableBuilder(
    column: $table.sourceTemplateId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> routineExercisesRefs(
    Expression<bool> Function($$RoutineExercisesTableFilterComposer f) f,
  ) {
    final $$RoutineExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routineExercises,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutineExercisesTableFilterComposer(
            $db: $db,
            $table: $db.routineExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> weekPlanDaysRefs(
    Expression<bool> Function($$WeekPlanDaysTableFilterComposer f) f,
  ) {
    final $$WeekPlanDaysTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.weekPlanDays,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WeekPlanDaysTableFilterComposer(
            $db: $db,
            $table: $db.weekPlanDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> planSessionsRefs(
    Expression<bool> Function($$PlanSessionsTableFilterComposer f) f,
  ) {
    final $$PlanSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.planSessions,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanSessionsTableFilterComposer(
            $db: $db,
            $table: $db.planSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> sessionsRefs(
    Expression<bool> Function($$SessionsTableFilterComposer f) f,
  ) {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableFilterComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RoutinesTableOrderingComposer
    extends Composer<_$AppDatabase, $RoutinesTable> {
  $$RoutinesTableOrderingComposer({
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

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceTemplateId => $composableBuilder(
    column: $table.sourceTemplateId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RoutinesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RoutinesTable> {
  $$RoutinesTableAnnotationComposer({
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

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get sourceTemplateId => $composableBuilder(
    column: $table.sourceTemplateId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  Expression<T> routineExercisesRefs<T extends Object>(
    Expression<T> Function($$RoutineExercisesTableAnnotationComposer a) f,
  ) {
    final $$RoutineExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routineExercises,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutineExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.routineExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> weekPlanDaysRefs<T extends Object>(
    Expression<T> Function($$WeekPlanDaysTableAnnotationComposer a) f,
  ) {
    final $$WeekPlanDaysTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.weekPlanDays,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WeekPlanDaysTableAnnotationComposer(
            $db: $db,
            $table: $db.weekPlanDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> planSessionsRefs<T extends Object>(
    Expression<T> Function($$PlanSessionsTableAnnotationComposer a) f,
  ) {
    final $$PlanSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.planSessions,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.planSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> sessionsRefs<T extends Object>(
    Expression<T> Function($$SessionsTableAnnotationComposer a) f,
  ) {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RoutinesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RoutinesTable,
          Routine,
          $$RoutinesTableFilterComposer,
          $$RoutinesTableOrderingComposer,
          $$RoutinesTableAnnotationComposer,
          $$RoutinesTableCreateCompanionBuilder,
          $$RoutinesTableUpdateCompanionBuilder,
          (Routine, $$RoutinesTableReferences),
          Routine,
          PrefetchHooks Function({
            bool routineExercisesRefs,
            bool weekPlanDaysRefs,
            bool planSessionsRefs,
            bool sessionsRefs,
          })
        > {
  $$RoutinesTableTableManager(_$AppDatabase db, $RoutinesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoutinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoutinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoutinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> color = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> sourceTemplateId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoutinesCompanion(
                id: id,
                name: name,
                color: color,
                notes: notes,
                sourceTemplateId: sourceTemplateId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String?> color = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> sourceTemplateId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoutinesCompanion.insert(
                id: id,
                name: name,
                color: color,
                notes: notes,
                sourceTemplateId: sourceTemplateId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RoutinesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                routineExercisesRefs = false,
                weekPlanDaysRefs = false,
                planSessionsRefs = false,
                sessionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (routineExercisesRefs) db.routineExercises,
                    if (weekPlanDaysRefs) db.weekPlanDays,
                    if (planSessionsRefs) db.planSessions,
                    if (sessionsRefs) db.sessions,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (routineExercisesRefs)
                        await $_getPrefetchedData<
                          Routine,
                          $RoutinesTable,
                          RoutineExercise
                        >(
                          currentTable: table,
                          referencedTable: $$RoutinesTableReferences
                              ._routineExercisesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoutinesTableReferences(
                                db,
                                table,
                                p0,
                              ).routineExercisesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.routineId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (weekPlanDaysRefs)
                        await $_getPrefetchedData<
                          Routine,
                          $RoutinesTable,
                          WeekPlanDay
                        >(
                          currentTable: table,
                          referencedTable: $$RoutinesTableReferences
                              ._weekPlanDaysRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoutinesTableReferences(
                                db,
                                table,
                                p0,
                              ).weekPlanDaysRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.routineId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (planSessionsRefs)
                        await $_getPrefetchedData<
                          Routine,
                          $RoutinesTable,
                          PlanSession
                        >(
                          currentTable: table,
                          referencedTable: $$RoutinesTableReferences
                              ._planSessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoutinesTableReferences(
                                db,
                                table,
                                p0,
                              ).planSessionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.routineId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (sessionsRefs)
                        await $_getPrefetchedData<
                          Routine,
                          $RoutinesTable,
                          Session
                        >(
                          currentTable: table,
                          referencedTable: $$RoutinesTableReferences
                              ._sessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoutinesTableReferences(
                                db,
                                table,
                                p0,
                              ).sessionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.routineId == item.id,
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

typedef $$RoutinesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RoutinesTable,
      Routine,
      $$RoutinesTableFilterComposer,
      $$RoutinesTableOrderingComposer,
      $$RoutinesTableAnnotationComposer,
      $$RoutinesTableCreateCompanionBuilder,
      $$RoutinesTableUpdateCompanionBuilder,
      (Routine, $$RoutinesTableReferences),
      Routine,
      PrefetchHooks Function({
        bool routineExercisesRefs,
        bool weekPlanDaysRefs,
        bool planSessionsRefs,
        bool sessionsRefs,
      })
    >;
typedef $$RoutineExercisesTableCreateCompanionBuilder =
    RoutineExercisesCompanion Function({
      required String id,
      required String routineId,
      required String exerciseId,
      required int position,
      Value<int> sets,
      Value<int> reps,
      Value<int?> repMin,
      Value<int?> repMax,
      Value<double?> weightKg,
      Value<int> restSec,
      Value<int?> supersetGroup,
      Value<String?> notes,
      Value<bool> autoProgress,
      Value<int> rowid,
    });
typedef $$RoutineExercisesTableUpdateCompanionBuilder =
    RoutineExercisesCompanion Function({
      Value<String> id,
      Value<String> routineId,
      Value<String> exerciseId,
      Value<int> position,
      Value<int> sets,
      Value<int> reps,
      Value<int?> repMin,
      Value<int?> repMax,
      Value<double?> weightKg,
      Value<int> restSec,
      Value<int?> supersetGroup,
      Value<String?> notes,
      Value<bool> autoProgress,
      Value<int> rowid,
    });

final class $$RoutineExercisesTableReferences
    extends
        BaseReferences<_$AppDatabase, $RoutineExercisesTable, RoutineExercise> {
  $$RoutineExercisesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $RoutinesTable _routineIdTable(_$AppDatabase db) =>
      db.routines.createAlias(
        $_aliasNameGenerator(db.routineExercises.routineId, db.routines.id),
      );

  $$RoutinesTableProcessedTableManager get routineId {
    final $_column = $_itemColumn<String>('routine_id')!;

    final manager = $$RoutinesTableTableManager(
      $_db,
      $_db.routines,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_routineIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ExercisesTable _exerciseIdTable(_$AppDatabase db) =>
      db.exercises.createAlias(
        $_aliasNameGenerator(db.routineExercises.exerciseId, db.exercises.id),
      );

  $$ExercisesTableProcessedTableManager get exerciseId {
    final $_column = $_itemColumn<String>('exercise_id')!;

    final manager = $$ExercisesTableTableManager(
      $_db,
      $_db.exercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RoutineExercisesTableFilterComposer
    extends Composer<_$AppDatabase, $RoutineExercisesTable> {
  $$RoutineExercisesTableFilterComposer({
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

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sets => $composableBuilder(
    column: $table.sets,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repMin => $composableBuilder(
    column: $table.repMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repMax => $composableBuilder(
    column: $table.repMax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get restSec => $composableBuilder(
    column: $table.restSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get supersetGroup => $composableBuilder(
    column: $table.supersetGroup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get autoProgress => $composableBuilder(
    column: $table.autoProgress,
    builder: (column) => ColumnFilters(column),
  );

  $$RoutinesTableFilterComposer get routineId {
    final $$RoutinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableFilterComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableFilterComposer get exerciseId {
    final $$ExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableFilterComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoutineExercisesTableOrderingComposer
    extends Composer<_$AppDatabase, $RoutineExercisesTable> {
  $$RoutineExercisesTableOrderingComposer({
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

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sets => $composableBuilder(
    column: $table.sets,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repMin => $composableBuilder(
    column: $table.repMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repMax => $composableBuilder(
    column: $table.repMax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get restSec => $composableBuilder(
    column: $table.restSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get supersetGroup => $composableBuilder(
    column: $table.supersetGroup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get autoProgress => $composableBuilder(
    column: $table.autoProgress,
    builder: (column) => ColumnOrderings(column),
  );

  $$RoutinesTableOrderingComposer get routineId {
    final $$RoutinesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableOrderingComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableOrderingComposer get exerciseId {
    final $$ExercisesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableOrderingComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoutineExercisesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RoutineExercisesTable> {
  $$RoutineExercisesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<int> get sets =>
      $composableBuilder(column: $table.sets, builder: (column) => column);

  GeneratedColumn<int> get reps =>
      $composableBuilder(column: $table.reps, builder: (column) => column);

  GeneratedColumn<int> get repMin =>
      $composableBuilder(column: $table.repMin, builder: (column) => column);

  GeneratedColumn<int> get repMax =>
      $composableBuilder(column: $table.repMax, builder: (column) => column);

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<int> get restSec =>
      $composableBuilder(column: $table.restSec, builder: (column) => column);

  GeneratedColumn<int> get supersetGroup => $composableBuilder(
    column: $table.supersetGroup,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get autoProgress => $composableBuilder(
    column: $table.autoProgress,
    builder: (column) => column,
  );

  $$RoutinesTableAnnotationComposer get routineId {
    final $$RoutinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableAnnotationComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableAnnotationComposer get exerciseId {
    final $$ExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoutineExercisesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RoutineExercisesTable,
          RoutineExercise,
          $$RoutineExercisesTableFilterComposer,
          $$RoutineExercisesTableOrderingComposer,
          $$RoutineExercisesTableAnnotationComposer,
          $$RoutineExercisesTableCreateCompanionBuilder,
          $$RoutineExercisesTableUpdateCompanionBuilder,
          (RoutineExercise, $$RoutineExercisesTableReferences),
          RoutineExercise,
          PrefetchHooks Function({bool routineId, bool exerciseId})
        > {
  $$RoutineExercisesTableTableManager(
    _$AppDatabase db,
    $RoutineExercisesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoutineExercisesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoutineExercisesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoutineExercisesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> routineId = const Value.absent(),
                Value<String> exerciseId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> sets = const Value.absent(),
                Value<int> reps = const Value.absent(),
                Value<int?> repMin = const Value.absent(),
                Value<int?> repMax = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
                Value<int> restSec = const Value.absent(),
                Value<int?> supersetGroup = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> autoProgress = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoutineExercisesCompanion(
                id: id,
                routineId: routineId,
                exerciseId: exerciseId,
                position: position,
                sets: sets,
                reps: reps,
                repMin: repMin,
                repMax: repMax,
                weightKg: weightKg,
                restSec: restSec,
                supersetGroup: supersetGroup,
                notes: notes,
                autoProgress: autoProgress,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String routineId,
                required String exerciseId,
                required int position,
                Value<int> sets = const Value.absent(),
                Value<int> reps = const Value.absent(),
                Value<int?> repMin = const Value.absent(),
                Value<int?> repMax = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
                Value<int> restSec = const Value.absent(),
                Value<int?> supersetGroup = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> autoProgress = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoutineExercisesCompanion.insert(
                id: id,
                routineId: routineId,
                exerciseId: exerciseId,
                position: position,
                sets: sets,
                reps: reps,
                repMin: repMin,
                repMax: repMax,
                weightKg: weightKg,
                restSec: restSec,
                supersetGroup: supersetGroup,
                notes: notes,
                autoProgress: autoProgress,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RoutineExercisesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({routineId = false, exerciseId = false}) {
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
                    if (routineId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.routineId,
                                referencedTable:
                                    $$RoutineExercisesTableReferences
                                        ._routineIdTable(db),
                                referencedColumn:
                                    $$RoutineExercisesTableReferences
                                        ._routineIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (exerciseId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.exerciseId,
                                referencedTable:
                                    $$RoutineExercisesTableReferences
                                        ._exerciseIdTable(db),
                                referencedColumn:
                                    $$RoutineExercisesTableReferences
                                        ._exerciseIdTable(db)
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

typedef $$RoutineExercisesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RoutineExercisesTable,
      RoutineExercise,
      $$RoutineExercisesTableFilterComposer,
      $$RoutineExercisesTableOrderingComposer,
      $$RoutineExercisesTableAnnotationComposer,
      $$RoutineExercisesTableCreateCompanionBuilder,
      $$RoutineExercisesTableUpdateCompanionBuilder,
      (RoutineExercise, $$RoutineExercisesTableReferences),
      RoutineExercise,
      PrefetchHooks Function({bool routineId, bool exerciseId})
    >;
typedef $$WeekPlanDaysTableCreateCompanionBuilder =
    WeekPlanDaysCompanion Function({
      Value<int> weekday,
      Value<String?> routineId,
      Value<bool> isRest,
    });
typedef $$WeekPlanDaysTableUpdateCompanionBuilder =
    WeekPlanDaysCompanion Function({
      Value<int> weekday,
      Value<String?> routineId,
      Value<bool> isRest,
    });

final class $$WeekPlanDaysTableReferences
    extends BaseReferences<_$AppDatabase, $WeekPlanDaysTable, WeekPlanDay> {
  $$WeekPlanDaysTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RoutinesTable _routineIdTable(_$AppDatabase db) =>
      db.routines.createAlias(
        $_aliasNameGenerator(db.weekPlanDays.routineId, db.routines.id),
      );

  $$RoutinesTableProcessedTableManager? get routineId {
    final $_column = $_itemColumn<String>('routine_id');
    if ($_column == null) return null;
    final manager = $$RoutinesTableTableManager(
      $_db,
      $_db.routines,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_routineIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$WeekPlanDaysTableFilterComposer
    extends Composer<_$AppDatabase, $WeekPlanDaysTable> {
  $$WeekPlanDaysTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRest => $composableBuilder(
    column: $table.isRest,
    builder: (column) => ColumnFilters(column),
  );

  $$RoutinesTableFilterComposer get routineId {
    final $$RoutinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableFilterComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WeekPlanDaysTableOrderingComposer
    extends Composer<_$AppDatabase, $WeekPlanDaysTable> {
  $$WeekPlanDaysTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRest => $composableBuilder(
    column: $table.isRest,
    builder: (column) => ColumnOrderings(column),
  );

  $$RoutinesTableOrderingComposer get routineId {
    final $$RoutinesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableOrderingComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WeekPlanDaysTableAnnotationComposer
    extends Composer<_$AppDatabase, $WeekPlanDaysTable> {
  $$WeekPlanDaysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get weekday =>
      $composableBuilder(column: $table.weekday, builder: (column) => column);

  GeneratedColumn<bool> get isRest =>
      $composableBuilder(column: $table.isRest, builder: (column) => column);

  $$RoutinesTableAnnotationComposer get routineId {
    final $$RoutinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableAnnotationComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WeekPlanDaysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WeekPlanDaysTable,
          WeekPlanDay,
          $$WeekPlanDaysTableFilterComposer,
          $$WeekPlanDaysTableOrderingComposer,
          $$WeekPlanDaysTableAnnotationComposer,
          $$WeekPlanDaysTableCreateCompanionBuilder,
          $$WeekPlanDaysTableUpdateCompanionBuilder,
          (WeekPlanDay, $$WeekPlanDaysTableReferences),
          WeekPlanDay,
          PrefetchHooks Function({bool routineId})
        > {
  $$WeekPlanDaysTableTableManager(_$AppDatabase db, $WeekPlanDaysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WeekPlanDaysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WeekPlanDaysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WeekPlanDaysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> weekday = const Value.absent(),
                Value<String?> routineId = const Value.absent(),
                Value<bool> isRest = const Value.absent(),
              }) => WeekPlanDaysCompanion(
                weekday: weekday,
                routineId: routineId,
                isRest: isRest,
              ),
          createCompanionCallback:
              ({
                Value<int> weekday = const Value.absent(),
                Value<String?> routineId = const Value.absent(),
                Value<bool> isRest = const Value.absent(),
              }) => WeekPlanDaysCompanion.insert(
                weekday: weekday,
                routineId: routineId,
                isRest: isRest,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$WeekPlanDaysTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({routineId = false}) {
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
                    if (routineId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.routineId,
                                referencedTable: $$WeekPlanDaysTableReferences
                                    ._routineIdTable(db),
                                referencedColumn: $$WeekPlanDaysTableReferences
                                    ._routineIdTable(db)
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

typedef $$WeekPlanDaysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WeekPlanDaysTable,
      WeekPlanDay,
      $$WeekPlanDaysTableFilterComposer,
      $$WeekPlanDaysTableOrderingComposer,
      $$WeekPlanDaysTableAnnotationComposer,
      $$WeekPlanDaysTableCreateCompanionBuilder,
      $$WeekPlanDaysTableUpdateCompanionBuilder,
      (WeekPlanDay, $$WeekPlanDaysTableReferences),
      WeekPlanDay,
      PrefetchHooks Function({bool routineId})
    >;
typedef $$TemplatesTableCreateCompanionBuilder =
    TemplatesCompanion Function({
      required String id,
      required String nameEs,
      required String nameEn,
      required int daysPerWeek,
      required String goal,
      required String payloadJson,
      Value<int> rowid,
    });
typedef $$TemplatesTableUpdateCompanionBuilder =
    TemplatesCompanion Function({
      Value<String> id,
      Value<String> nameEs,
      Value<String> nameEn,
      Value<int> daysPerWeek,
      Value<String> goal,
      Value<String> payloadJson,
      Value<int> rowid,
    });

class $$TemplatesTableFilterComposer
    extends Composer<_$AppDatabase, $TemplatesTable> {
  $$TemplatesTableFilterComposer({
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

  ColumnFilters<String> get nameEs => $composableBuilder(
    column: $table.nameEs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get daysPerWeek => $composableBuilder(
    column: $table.daysPerWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get goal => $composableBuilder(
    column: $table.goal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TemplatesTableOrderingComposer
    extends Composer<_$AppDatabase, $TemplatesTable> {
  $$TemplatesTableOrderingComposer({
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

  ColumnOrderings<String> get nameEs => $composableBuilder(
    column: $table.nameEs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get daysPerWeek => $composableBuilder(
    column: $table.daysPerWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get goal => $composableBuilder(
    column: $table.goal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TemplatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TemplatesTable> {
  $$TemplatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nameEs =>
      $composableBuilder(column: $table.nameEs, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<int> get daysPerWeek => $composableBuilder(
    column: $table.daysPerWeek,
    builder: (column) => column,
  );

  GeneratedColumn<String> get goal =>
      $composableBuilder(column: $table.goal, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );
}

class $$TemplatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TemplatesTable,
          Template,
          $$TemplatesTableFilterComposer,
          $$TemplatesTableOrderingComposer,
          $$TemplatesTableAnnotationComposer,
          $$TemplatesTableCreateCompanionBuilder,
          $$TemplatesTableUpdateCompanionBuilder,
          (Template, BaseReferences<_$AppDatabase, $TemplatesTable, Template>),
          Template,
          PrefetchHooks Function()
        > {
  $$TemplatesTableTableManager(_$AppDatabase db, $TemplatesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TemplatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TemplatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TemplatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> nameEs = const Value.absent(),
                Value<String> nameEn = const Value.absent(),
                Value<int> daysPerWeek = const Value.absent(),
                Value<String> goal = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TemplatesCompanion(
                id: id,
                nameEs: nameEs,
                nameEn: nameEn,
                daysPerWeek: daysPerWeek,
                goal: goal,
                payloadJson: payloadJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String nameEs,
                required String nameEn,
                required int daysPerWeek,
                required String goal,
                required String payloadJson,
                Value<int> rowid = const Value.absent(),
              }) => TemplatesCompanion.insert(
                id: id,
                nameEs: nameEs,
                nameEn: nameEn,
                daysPerWeek: daysPerWeek,
                goal: goal,
                payloadJson: payloadJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TemplatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TemplatesTable,
      Template,
      $$TemplatesTableFilterComposer,
      $$TemplatesTableOrderingComposer,
      $$TemplatesTableAnnotationComposer,
      $$TemplatesTableCreateCompanionBuilder,
      $$TemplatesTableUpdateCompanionBuilder,
      (Template, BaseReferences<_$AppDatabase, $TemplatesTable, Template>),
      Template,
      PrefetchHooks Function()
    >;
typedef $$PlansTableCreateCompanionBuilder =
    PlansCompanion Function({
      required String id,
      required String name,
      required int weeks,
      required int daysPerWeek,
      required String progressionJson,
      Value<bool> isSeed,
      Value<String?> tag,
      Value<int> position,
      Value<int> rowid,
    });
typedef $$PlansTableUpdateCompanionBuilder =
    PlansCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<int> weeks,
      Value<int> daysPerWeek,
      Value<String> progressionJson,
      Value<bool> isSeed,
      Value<String?> tag,
      Value<int> position,
      Value<int> rowid,
    });

final class $$PlansTableReferences
    extends BaseReferences<_$AppDatabase, $PlansTable, Plan> {
  $$PlansTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PlanWeeksTable, List<PlanWeek>>
  _planWeeksRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.planWeeks,
    aliasName: $_aliasNameGenerator(db.plans.id, db.planWeeks.planId),
  );

  $$PlanWeeksTableProcessedTableManager get planWeeksRefs {
    final manager = $$PlanWeeksTableTableManager(
      $_db,
      $_db.planWeeks,
    ).filter((f) => f.planId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_planWeeksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PlanEnrollmentsTable, List<PlanEnrollment>>
  _planEnrollmentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.planEnrollments,
    aliasName: $_aliasNameGenerator(db.plans.id, db.planEnrollments.planId),
  );

  $$PlanEnrollmentsTableProcessedTableManager get planEnrollmentsRefs {
    final manager = $$PlanEnrollmentsTableTableManager(
      $_db,
      $_db.planEnrollments,
    ).filter((f) => f.planId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _planEnrollmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PlansTableFilterComposer extends Composer<_$AppDatabase, $PlansTable> {
  $$PlansTableFilterComposer({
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

  ColumnFilters<int> get weeks => $composableBuilder(
    column: $table.weeks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get daysPerWeek => $composableBuilder(
    column: $table.daysPerWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get progressionJson => $composableBuilder(
    column: $table.progressionJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSeed => $composableBuilder(
    column: $table.isSeed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tag => $composableBuilder(
    column: $table.tag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> planWeeksRefs(
    Expression<bool> Function($$PlanWeeksTableFilterComposer f) f,
  ) {
    final $$PlanWeeksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.planWeeks,
      getReferencedColumn: (t) => t.planId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanWeeksTableFilterComposer(
            $db: $db,
            $table: $db.planWeeks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> planEnrollmentsRefs(
    Expression<bool> Function($$PlanEnrollmentsTableFilterComposer f) f,
  ) {
    final $$PlanEnrollmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.planEnrollments,
      getReferencedColumn: (t) => t.planId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanEnrollmentsTableFilterComposer(
            $db: $db,
            $table: $db.planEnrollments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PlansTableOrderingComposer
    extends Composer<_$AppDatabase, $PlansTable> {
  $$PlansTableOrderingComposer({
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

  ColumnOrderings<int> get weeks => $composableBuilder(
    column: $table.weeks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get daysPerWeek => $composableBuilder(
    column: $table.daysPerWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get progressionJson => $composableBuilder(
    column: $table.progressionJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSeed => $composableBuilder(
    column: $table.isSeed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tag => $composableBuilder(
    column: $table.tag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlansTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlansTable> {
  $$PlansTableAnnotationComposer({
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

  GeneratedColumn<int> get weeks =>
      $composableBuilder(column: $table.weeks, builder: (column) => column);

  GeneratedColumn<int> get daysPerWeek => $composableBuilder(
    column: $table.daysPerWeek,
    builder: (column) => column,
  );

  GeneratedColumn<String> get progressionJson => $composableBuilder(
    column: $table.progressionJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isSeed =>
      $composableBuilder(column: $table.isSeed, builder: (column) => column);

  GeneratedColumn<String> get tag =>
      $composableBuilder(column: $table.tag, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  Expression<T> planWeeksRefs<T extends Object>(
    Expression<T> Function($$PlanWeeksTableAnnotationComposer a) f,
  ) {
    final $$PlanWeeksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.planWeeks,
      getReferencedColumn: (t) => t.planId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanWeeksTableAnnotationComposer(
            $db: $db,
            $table: $db.planWeeks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> planEnrollmentsRefs<T extends Object>(
    Expression<T> Function($$PlanEnrollmentsTableAnnotationComposer a) f,
  ) {
    final $$PlanEnrollmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.planEnrollments,
      getReferencedColumn: (t) => t.planId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanEnrollmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.planEnrollments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PlansTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlansTable,
          Plan,
          $$PlansTableFilterComposer,
          $$PlansTableOrderingComposer,
          $$PlansTableAnnotationComposer,
          $$PlansTableCreateCompanionBuilder,
          $$PlansTableUpdateCompanionBuilder,
          (Plan, $$PlansTableReferences),
          Plan,
          PrefetchHooks Function({bool planWeeksRefs, bool planEnrollmentsRefs})
        > {
  $$PlansTableTableManager(_$AppDatabase db, $PlansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> weeks = const Value.absent(),
                Value<int> daysPerWeek = const Value.absent(),
                Value<String> progressionJson = const Value.absent(),
                Value<bool> isSeed = const Value.absent(),
                Value<String?> tag = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlansCompanion(
                id: id,
                name: name,
                weeks: weeks,
                daysPerWeek: daysPerWeek,
                progressionJson: progressionJson,
                isSeed: isSeed,
                tag: tag,
                position: position,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required int weeks,
                required int daysPerWeek,
                required String progressionJson,
                Value<bool> isSeed = const Value.absent(),
                Value<String?> tag = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlansCompanion.insert(
                id: id,
                name: name,
                weeks: weeks,
                daysPerWeek: daysPerWeek,
                progressionJson: progressionJson,
                isSeed: isSeed,
                tag: tag,
                position: position,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$PlansTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({planWeeksRefs = false, planEnrollmentsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (planWeeksRefs) db.planWeeks,
                    if (planEnrollmentsRefs) db.planEnrollments,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (planWeeksRefs)
                        await $_getPrefetchedData<Plan, $PlansTable, PlanWeek>(
                          currentTable: table,
                          referencedTable: $$PlansTableReferences
                              ._planWeeksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PlansTableReferences(
                                db,
                                table,
                                p0,
                              ).planWeeksRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.planId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (planEnrollmentsRefs)
                        await $_getPrefetchedData<
                          Plan,
                          $PlansTable,
                          PlanEnrollment
                        >(
                          currentTable: table,
                          referencedTable: $$PlansTableReferences
                              ._planEnrollmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PlansTableReferences(
                                db,
                                table,
                                p0,
                              ).planEnrollmentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.planId == item.id,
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

typedef $$PlansTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlansTable,
      Plan,
      $$PlansTableFilterComposer,
      $$PlansTableOrderingComposer,
      $$PlansTableAnnotationComposer,
      $$PlansTableCreateCompanionBuilder,
      $$PlansTableUpdateCompanionBuilder,
      (Plan, $$PlansTableReferences),
      Plan,
      PrefetchHooks Function({bool planWeeksRefs, bool planEnrollmentsRefs})
    >;
typedef $$PlanWeeksTableCreateCompanionBuilder =
    PlanWeeksCompanion Function({
      required String id,
      required String planId,
      required int idx,
      Value<double> loadPct,
      Value<bool> isDeload,
      Value<int> rowid,
    });
typedef $$PlanWeeksTableUpdateCompanionBuilder =
    PlanWeeksCompanion Function({
      Value<String> id,
      Value<String> planId,
      Value<int> idx,
      Value<double> loadPct,
      Value<bool> isDeload,
      Value<int> rowid,
    });

final class $$PlanWeeksTableReferences
    extends BaseReferences<_$AppDatabase, $PlanWeeksTable, PlanWeek> {
  $$PlanWeeksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PlansTable _planIdTable(_$AppDatabase db) => db.plans.createAlias(
    $_aliasNameGenerator(db.planWeeks.planId, db.plans.id),
  );

  $$PlansTableProcessedTableManager get planId {
    final $_column = $_itemColumn<String>('plan_id')!;

    final manager = $$PlansTableTableManager(
      $_db,
      $_db.plans,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_planIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PlanSessionsTable, List<PlanSession>>
  _planSessionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.planSessions,
    aliasName: $_aliasNameGenerator(
      db.planWeeks.id,
      db.planSessions.planWeekId,
    ),
  );

  $$PlanSessionsTableProcessedTableManager get planSessionsRefs {
    final manager = $$PlanSessionsTableTableManager(
      $_db,
      $_db.planSessions,
    ).filter((f) => f.planWeekId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_planSessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PlanWeeksTableFilterComposer
    extends Composer<_$AppDatabase, $PlanWeeksTable> {
  $$PlanWeeksTableFilterComposer({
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

  ColumnFilters<int> get idx => $composableBuilder(
    column: $table.idx,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get loadPct => $composableBuilder(
    column: $table.loadPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeload => $composableBuilder(
    column: $table.isDeload,
    builder: (column) => ColumnFilters(column),
  );

  $$PlansTableFilterComposer get planId {
    final $$PlansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planId,
      referencedTable: $db.plans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlansTableFilterComposer(
            $db: $db,
            $table: $db.plans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> planSessionsRefs(
    Expression<bool> Function($$PlanSessionsTableFilterComposer f) f,
  ) {
    final $$PlanSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.planSessions,
      getReferencedColumn: (t) => t.planWeekId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanSessionsTableFilterComposer(
            $db: $db,
            $table: $db.planSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PlanWeeksTableOrderingComposer
    extends Composer<_$AppDatabase, $PlanWeeksTable> {
  $$PlanWeeksTableOrderingComposer({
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

  ColumnOrderings<int> get idx => $composableBuilder(
    column: $table.idx,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get loadPct => $composableBuilder(
    column: $table.loadPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeload => $composableBuilder(
    column: $table.isDeload,
    builder: (column) => ColumnOrderings(column),
  );

  $$PlansTableOrderingComposer get planId {
    final $$PlansTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planId,
      referencedTable: $db.plans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlansTableOrderingComposer(
            $db: $db,
            $table: $db.plans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlanWeeksTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlanWeeksTable> {
  $$PlanWeeksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get idx =>
      $composableBuilder(column: $table.idx, builder: (column) => column);

  GeneratedColumn<double> get loadPct =>
      $composableBuilder(column: $table.loadPct, builder: (column) => column);

  GeneratedColumn<bool> get isDeload =>
      $composableBuilder(column: $table.isDeload, builder: (column) => column);

  $$PlansTableAnnotationComposer get planId {
    final $$PlansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planId,
      referencedTable: $db.plans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlansTableAnnotationComposer(
            $db: $db,
            $table: $db.plans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> planSessionsRefs<T extends Object>(
    Expression<T> Function($$PlanSessionsTableAnnotationComposer a) f,
  ) {
    final $$PlanSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.planSessions,
      getReferencedColumn: (t) => t.planWeekId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.planSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PlanWeeksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlanWeeksTable,
          PlanWeek,
          $$PlanWeeksTableFilterComposer,
          $$PlanWeeksTableOrderingComposer,
          $$PlanWeeksTableAnnotationComposer,
          $$PlanWeeksTableCreateCompanionBuilder,
          $$PlanWeeksTableUpdateCompanionBuilder,
          (PlanWeek, $$PlanWeeksTableReferences),
          PlanWeek,
          PrefetchHooks Function({bool planId, bool planSessionsRefs})
        > {
  $$PlanWeeksTableTableManager(_$AppDatabase db, $PlanWeeksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlanWeeksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlanWeeksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlanWeeksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> planId = const Value.absent(),
                Value<int> idx = const Value.absent(),
                Value<double> loadPct = const Value.absent(),
                Value<bool> isDeload = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlanWeeksCompanion(
                id: id,
                planId: planId,
                idx: idx,
                loadPct: loadPct,
                isDeload: isDeload,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String planId,
                required int idx,
                Value<double> loadPct = const Value.absent(),
                Value<bool> isDeload = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlanWeeksCompanion.insert(
                id: id,
                planId: planId,
                idx: idx,
                loadPct: loadPct,
                isDeload: isDeload,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PlanWeeksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({planId = false, planSessionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (planSessionsRefs) db.planSessions],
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
                    if (planId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.planId,
                                referencedTable: $$PlanWeeksTableReferences
                                    ._planIdTable(db),
                                referencedColumn: $$PlanWeeksTableReferences
                                    ._planIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (planSessionsRefs)
                    await $_getPrefetchedData<
                      PlanWeek,
                      $PlanWeeksTable,
                      PlanSession
                    >(
                      currentTable: table,
                      referencedTable: $$PlanWeeksTableReferences
                          ._planSessionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$PlanWeeksTableReferences(
                            db,
                            table,
                            p0,
                          ).planSessionsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.planWeekId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PlanWeeksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlanWeeksTable,
      PlanWeek,
      $$PlanWeeksTableFilterComposer,
      $$PlanWeeksTableOrderingComposer,
      $$PlanWeeksTableAnnotationComposer,
      $$PlanWeeksTableCreateCompanionBuilder,
      $$PlanWeeksTableUpdateCompanionBuilder,
      (PlanWeek, $$PlanWeeksTableReferences),
      PlanWeek,
      PrefetchHooks Function({bool planId, bool planSessionsRefs})
    >;
typedef $$PlanSessionsTableCreateCompanionBuilder =
    PlanSessionsCompanion Function({
      required String id,
      required String planWeekId,
      required int weekday,
      required String name,
      required String payloadJson,
      Value<String?> routineId,
      Value<int> rowid,
    });
typedef $$PlanSessionsTableUpdateCompanionBuilder =
    PlanSessionsCompanion Function({
      Value<String> id,
      Value<String> planWeekId,
      Value<int> weekday,
      Value<String> name,
      Value<String> payloadJson,
      Value<String?> routineId,
      Value<int> rowid,
    });

final class $$PlanSessionsTableReferences
    extends BaseReferences<_$AppDatabase, $PlanSessionsTable, PlanSession> {
  $$PlanSessionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PlanWeeksTable _planWeekIdTable(_$AppDatabase db) =>
      db.planWeeks.createAlias(
        $_aliasNameGenerator(db.planSessions.planWeekId, db.planWeeks.id),
      );

  $$PlanWeeksTableProcessedTableManager get planWeekId {
    final $_column = $_itemColumn<String>('plan_week_id')!;

    final manager = $$PlanWeeksTableTableManager(
      $_db,
      $_db.planWeeks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_planWeekIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $RoutinesTable _routineIdTable(_$AppDatabase db) =>
      db.routines.createAlias(
        $_aliasNameGenerator(db.planSessions.routineId, db.routines.id),
      );

  $$RoutinesTableProcessedTableManager? get routineId {
    final $_column = $_itemColumn<String>('routine_id');
    if ($_column == null) return null;
    final manager = $$RoutinesTableTableManager(
      $_db,
      $_db.routines,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_routineIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SessionsTable, List<Session>> _sessionsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.sessions,
    aliasName: $_aliasNameGenerator(
      db.planSessions.id,
      db.sessions.planSessionId,
    ),
  );

  $$SessionsTableProcessedTableManager get sessionsRefs {
    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.planSessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_sessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PlanSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $PlanSessionsTable> {
  $$PlanSessionsTableFilterComposer({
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

  ColumnFilters<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  $$PlanWeeksTableFilterComposer get planWeekId {
    final $$PlanWeeksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planWeekId,
      referencedTable: $db.planWeeks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanWeeksTableFilterComposer(
            $db: $db,
            $table: $db.planWeeks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoutinesTableFilterComposer get routineId {
    final $$RoutinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableFilterComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> sessionsRefs(
    Expression<bool> Function($$SessionsTableFilterComposer f) f,
  ) {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.planSessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableFilterComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PlanSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $PlanSessionsTable> {
  $$PlanSessionsTableOrderingComposer({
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

  ColumnOrderings<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  $$PlanWeeksTableOrderingComposer get planWeekId {
    final $$PlanWeeksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planWeekId,
      referencedTable: $db.planWeeks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanWeeksTableOrderingComposer(
            $db: $db,
            $table: $db.planWeeks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoutinesTableOrderingComposer get routineId {
    final $$RoutinesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableOrderingComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlanSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlanSessionsTable> {
  $$PlanSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get weekday =>
      $composableBuilder(column: $table.weekday, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  $$PlanWeeksTableAnnotationComposer get planWeekId {
    final $$PlanWeeksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planWeekId,
      referencedTable: $db.planWeeks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanWeeksTableAnnotationComposer(
            $db: $db,
            $table: $db.planWeeks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoutinesTableAnnotationComposer get routineId {
    final $$RoutinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableAnnotationComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> sessionsRefs<T extends Object>(
    Expression<T> Function($$SessionsTableAnnotationComposer a) f,
  ) {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.planSessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PlanSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlanSessionsTable,
          PlanSession,
          $$PlanSessionsTableFilterComposer,
          $$PlanSessionsTableOrderingComposer,
          $$PlanSessionsTableAnnotationComposer,
          $$PlanSessionsTableCreateCompanionBuilder,
          $$PlanSessionsTableUpdateCompanionBuilder,
          (PlanSession, $$PlanSessionsTableReferences),
          PlanSession,
          PrefetchHooks Function({
            bool planWeekId,
            bool routineId,
            bool sessionsRefs,
          })
        > {
  $$PlanSessionsTableTableManager(_$AppDatabase db, $PlanSessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlanSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlanSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlanSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> planWeekId = const Value.absent(),
                Value<int> weekday = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<String?> routineId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlanSessionsCompanion(
                id: id,
                planWeekId: planWeekId,
                weekday: weekday,
                name: name,
                payloadJson: payloadJson,
                routineId: routineId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String planWeekId,
                required int weekday,
                required String name,
                required String payloadJson,
                Value<String?> routineId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlanSessionsCompanion.insert(
                id: id,
                planWeekId: planWeekId,
                weekday: weekday,
                name: name,
                payloadJson: payloadJson,
                routineId: routineId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PlanSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({planWeekId = false, routineId = false, sessionsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [if (sessionsRefs) db.sessions],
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
                        if (planWeekId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.planWeekId,
                                    referencedTable:
                                        $$PlanSessionsTableReferences
                                            ._planWeekIdTable(db),
                                    referencedColumn:
                                        $$PlanSessionsTableReferences
                                            ._planWeekIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (routineId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.routineId,
                                    referencedTable:
                                        $$PlanSessionsTableReferences
                                            ._routineIdTable(db),
                                    referencedColumn:
                                        $$PlanSessionsTableReferences
                                            ._routineIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (sessionsRefs)
                        await $_getPrefetchedData<
                          PlanSession,
                          $PlanSessionsTable,
                          Session
                        >(
                          currentTable: table,
                          referencedTable: $$PlanSessionsTableReferences
                              ._sessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PlanSessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).sessionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.planSessionId == item.id,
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

typedef $$PlanSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlanSessionsTable,
      PlanSession,
      $$PlanSessionsTableFilterComposer,
      $$PlanSessionsTableOrderingComposer,
      $$PlanSessionsTableAnnotationComposer,
      $$PlanSessionsTableCreateCompanionBuilder,
      $$PlanSessionsTableUpdateCompanionBuilder,
      (PlanSession, $$PlanSessionsTableReferences),
      PlanSession,
      PrefetchHooks Function({
        bool planWeekId,
        bool routineId,
        bool sessionsRefs,
      })
    >;
typedef $$ImportJobsTableCreateCompanionBuilder =
    ImportJobsCompanion Function({
      required String id,
      required String source,
      required String fileName,
      required DateTime createdAt,
      Value<String> status,
      Value<String> mappingJson,
      Value<int> sessions,
      Value<int> sets,
      Value<int> rowid,
    });
typedef $$ImportJobsTableUpdateCompanionBuilder =
    ImportJobsCompanion Function({
      Value<String> id,
      Value<String> source,
      Value<String> fileName,
      Value<DateTime> createdAt,
      Value<String> status,
      Value<String> mappingJson,
      Value<int> sessions,
      Value<int> sets,
      Value<int> rowid,
    });

final class $$ImportJobsTableReferences
    extends BaseReferences<_$AppDatabase, $ImportJobsTable, ImportJob> {
  $$ImportJobsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SessionsTable, List<Session>> _sessionsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.sessions,
    aliasName: $_aliasNameGenerator(db.importJobs.id, db.sessions.importJobId),
  );

  $$SessionsTableProcessedTableManager get sessionsRefs {
    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.importJobId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_sessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ImportJobsTableFilterComposer
    extends Composer<_$AppDatabase, $ImportJobsTable> {
  $$ImportJobsTableFilterComposer({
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

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mappingJson => $composableBuilder(
    column: $table.mappingJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sessions => $composableBuilder(
    column: $table.sessions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sets => $composableBuilder(
    column: $table.sets,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> sessionsRefs(
    Expression<bool> Function($$SessionsTableFilterComposer f) f,
  ) {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.importJobId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableFilterComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ImportJobsTableOrderingComposer
    extends Composer<_$AppDatabase, $ImportJobsTable> {
  $$ImportJobsTableOrderingComposer({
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

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mappingJson => $composableBuilder(
    column: $table.mappingJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sessions => $composableBuilder(
    column: $table.sessions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sets => $composableBuilder(
    column: $table.sets,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ImportJobsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ImportJobsTable> {
  $$ImportJobsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get mappingJson => $composableBuilder(
    column: $table.mappingJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sessions =>
      $composableBuilder(column: $table.sessions, builder: (column) => column);

  GeneratedColumn<int> get sets =>
      $composableBuilder(column: $table.sets, builder: (column) => column);

  Expression<T> sessionsRefs<T extends Object>(
    Expression<T> Function($$SessionsTableAnnotationComposer a) f,
  ) {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.importJobId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ImportJobsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ImportJobsTable,
          ImportJob,
          $$ImportJobsTableFilterComposer,
          $$ImportJobsTableOrderingComposer,
          $$ImportJobsTableAnnotationComposer,
          $$ImportJobsTableCreateCompanionBuilder,
          $$ImportJobsTableUpdateCompanionBuilder,
          (ImportJob, $$ImportJobsTableReferences),
          ImportJob,
          PrefetchHooks Function({bool sessionsRefs})
        > {
  $$ImportJobsTableTableManager(_$AppDatabase db, $ImportJobsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ImportJobsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ImportJobsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ImportJobsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String> fileName = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> mappingJson = const Value.absent(),
                Value<int> sessions = const Value.absent(),
                Value<int> sets = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ImportJobsCompanion(
                id: id,
                source: source,
                fileName: fileName,
                createdAt: createdAt,
                status: status,
                mappingJson: mappingJson,
                sessions: sessions,
                sets: sets,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String source,
                required String fileName,
                required DateTime createdAt,
                Value<String> status = const Value.absent(),
                Value<String> mappingJson = const Value.absent(),
                Value<int> sessions = const Value.absent(),
                Value<int> sets = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ImportJobsCompanion.insert(
                id: id,
                source: source,
                fileName: fileName,
                createdAt: createdAt,
                status: status,
                mappingJson: mappingJson,
                sessions: sessions,
                sets: sets,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ImportJobsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sessionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (sessionsRefs) db.sessions],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (sessionsRefs)
                    await $_getPrefetchedData<
                      ImportJob,
                      $ImportJobsTable,
                      Session
                    >(
                      currentTable: table,
                      referencedTable: $$ImportJobsTableReferences
                          ._sessionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ImportJobsTableReferences(
                            db,
                            table,
                            p0,
                          ).sessionsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.importJobId == item.id,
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

typedef $$ImportJobsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ImportJobsTable,
      ImportJob,
      $$ImportJobsTableFilterComposer,
      $$ImportJobsTableOrderingComposer,
      $$ImportJobsTableAnnotationComposer,
      $$ImportJobsTableCreateCompanionBuilder,
      $$ImportJobsTableUpdateCompanionBuilder,
      (ImportJob, $$ImportJobsTableReferences),
      ImportJob,
      PrefetchHooks Function({bool sessionsRefs})
    >;
typedef $$SessionsTableCreateCompanionBuilder =
    SessionsCompanion Function({
      required String id,
      Value<String?> routineId,
      required DateTime startedAt,
      Value<DateTime?> endedAt,
      Value<String?> notes,
      Value<double> volumeKg,
      Value<bool> gymMode,
      Value<String?> planSessionId,
      Value<String?> importJobId,
      Value<int> rowid,
    });
typedef $$SessionsTableUpdateCompanionBuilder =
    SessionsCompanion Function({
      Value<String> id,
      Value<String?> routineId,
      Value<DateTime> startedAt,
      Value<DateTime?> endedAt,
      Value<String?> notes,
      Value<double> volumeKg,
      Value<bool> gymMode,
      Value<String?> planSessionId,
      Value<String?> importJobId,
      Value<int> rowid,
    });

final class $$SessionsTableReferences
    extends BaseReferences<_$AppDatabase, $SessionsTable, Session> {
  $$SessionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RoutinesTable _routineIdTable(_$AppDatabase db) => db.routines
      .createAlias($_aliasNameGenerator(db.sessions.routineId, db.routines.id));

  $$RoutinesTableProcessedTableManager? get routineId {
    final $_column = $_itemColumn<String>('routine_id');
    if ($_column == null) return null;
    final manager = $$RoutinesTableTableManager(
      $_db,
      $_db.routines,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_routineIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PlanSessionsTable _planSessionIdTable(_$AppDatabase db) =>
      db.planSessions.createAlias(
        $_aliasNameGenerator(db.sessions.planSessionId, db.planSessions.id),
      );

  $$PlanSessionsTableProcessedTableManager? get planSessionId {
    final $_column = $_itemColumn<String>('plan_session_id');
    if ($_column == null) return null;
    final manager = $$PlanSessionsTableTableManager(
      $_db,
      $_db.planSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_planSessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ImportJobsTable _importJobIdTable(_$AppDatabase db) =>
      db.importJobs.createAlias(
        $_aliasNameGenerator(db.sessions.importJobId, db.importJobs.id),
      );

  $$ImportJobsTableProcessedTableManager? get importJobId {
    final $_column = $_itemColumn<String>('import_job_id');
    if ($_column == null) return null;
    final manager = $$ImportJobsTableTableManager(
      $_db,
      $_db.importJobs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_importJobIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SetLogsTable, List<SetLog>> _setLogsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.setLogs,
    aliasName: $_aliasNameGenerator(db.sessions.id, db.setLogs.sessionId),
  );

  $$SetLogsTableProcessedTableManager get setLogsRefs {
    final manager = $$SetLogsTableTableManager(
      $_db,
      $_db.setLogs,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_setLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SessionsTableFilterComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableFilterComposer({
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

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get volumeKg => $composableBuilder(
    column: $table.volumeKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get gymMode => $composableBuilder(
    column: $table.gymMode,
    builder: (column) => ColumnFilters(column),
  );

  $$RoutinesTableFilterComposer get routineId {
    final $$RoutinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableFilterComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PlanSessionsTableFilterComposer get planSessionId {
    final $$PlanSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planSessionId,
      referencedTable: $db.planSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanSessionsTableFilterComposer(
            $db: $db,
            $table: $db.planSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ImportJobsTableFilterComposer get importJobId {
    final $$ImportJobsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.importJobId,
      referencedTable: $db.importJobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ImportJobsTableFilterComposer(
            $db: $db,
            $table: $db.importJobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> setLogsRefs(
    Expression<bool> Function($$SetLogsTableFilterComposer f) f,
  ) {
    final $$SetLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.setLogs,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SetLogsTableFilterComposer(
            $db: $db,
            $table: $db.setLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get volumeKg => $composableBuilder(
    column: $table.volumeKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get gymMode => $composableBuilder(
    column: $table.gymMode,
    builder: (column) => ColumnOrderings(column),
  );

  $$RoutinesTableOrderingComposer get routineId {
    final $$RoutinesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableOrderingComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PlanSessionsTableOrderingComposer get planSessionId {
    final $$PlanSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planSessionId,
      referencedTable: $db.planSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.planSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ImportJobsTableOrderingComposer get importJobId {
    final $$ImportJobsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.importJobId,
      referencedTable: $db.importJobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ImportJobsTableOrderingComposer(
            $db: $db,
            $table: $db.importJobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<double> get volumeKg =>
      $composableBuilder(column: $table.volumeKg, builder: (column) => column);

  GeneratedColumn<bool> get gymMode =>
      $composableBuilder(column: $table.gymMode, builder: (column) => column);

  $$RoutinesTableAnnotationComposer get routineId {
    final $$RoutinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableAnnotationComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PlanSessionsTableAnnotationComposer get planSessionId {
    final $$PlanSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planSessionId,
      referencedTable: $db.planSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.planSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ImportJobsTableAnnotationComposer get importJobId {
    final $$ImportJobsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.importJobId,
      referencedTable: $db.importJobs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ImportJobsTableAnnotationComposer(
            $db: $db,
            $table: $db.importJobs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> setLogsRefs<T extends Object>(
    Expression<T> Function($$SetLogsTableAnnotationComposer a) f,
  ) {
    final $$SetLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.setLogs,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SetLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.setLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SessionsTable,
          Session,
          $$SessionsTableFilterComposer,
          $$SessionsTableOrderingComposer,
          $$SessionsTableAnnotationComposer,
          $$SessionsTableCreateCompanionBuilder,
          $$SessionsTableUpdateCompanionBuilder,
          (Session, $$SessionsTableReferences),
          Session,
          PrefetchHooks Function({
            bool routineId,
            bool planSessionId,
            bool importJobId,
            bool setLogsRefs,
          })
        > {
  $$SessionsTableTableManager(_$AppDatabase db, $SessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> routineId = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<double> volumeKg = const Value.absent(),
                Value<bool> gymMode = const Value.absent(),
                Value<String?> planSessionId = const Value.absent(),
                Value<String?> importJobId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionsCompanion(
                id: id,
                routineId: routineId,
                startedAt: startedAt,
                endedAt: endedAt,
                notes: notes,
                volumeKg: volumeKg,
                gymMode: gymMode,
                planSessionId: planSessionId,
                importJobId: importJobId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> routineId = const Value.absent(),
                required DateTime startedAt,
                Value<DateTime?> endedAt = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<double> volumeKg = const Value.absent(),
                Value<bool> gymMode = const Value.absent(),
                Value<String?> planSessionId = const Value.absent(),
                Value<String?> importJobId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionsCompanion.insert(
                id: id,
                routineId: routineId,
                startedAt: startedAt,
                endedAt: endedAt,
                notes: notes,
                volumeKg: volumeKg,
                gymMode: gymMode,
                planSessionId: planSessionId,
                importJobId: importJobId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                routineId = false,
                planSessionId = false,
                importJobId = false,
                setLogsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [if (setLogsRefs) db.setLogs],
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
                        if (routineId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.routineId,
                                    referencedTable: $$SessionsTableReferences
                                        ._routineIdTable(db),
                                    referencedColumn: $$SessionsTableReferences
                                        ._routineIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (planSessionId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.planSessionId,
                                    referencedTable: $$SessionsTableReferences
                                        ._planSessionIdTable(db),
                                    referencedColumn: $$SessionsTableReferences
                                        ._planSessionIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (importJobId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.importJobId,
                                    referencedTable: $$SessionsTableReferences
                                        ._importJobIdTable(db),
                                    referencedColumn: $$SessionsTableReferences
                                        ._importJobIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (setLogsRefs)
                        await $_getPrefetchedData<
                          Session,
                          $SessionsTable,
                          SetLog
                        >(
                          currentTable: table,
                          referencedTable: $$SessionsTableReferences
                              ._setLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).setLogsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sessionId == item.id,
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

typedef $$SessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SessionsTable,
      Session,
      $$SessionsTableFilterComposer,
      $$SessionsTableOrderingComposer,
      $$SessionsTableAnnotationComposer,
      $$SessionsTableCreateCompanionBuilder,
      $$SessionsTableUpdateCompanionBuilder,
      (Session, $$SessionsTableReferences),
      Session,
      PrefetchHooks Function({
        bool routineId,
        bool planSessionId,
        bool importJobId,
        bool setLogsRefs,
      })
    >;
typedef $$SetLogsTableCreateCompanionBuilder =
    SetLogsCompanion Function({
      required String id,
      required String sessionId,
      required String exerciseId,
      required int setIndex,
      required double kg,
      required int reps,
      Value<int?> seconds,
      Value<double?> rpe,
      Value<String> setType,
      Value<int?> rir,
      Value<String?> swappedFromExerciseId,
      Value<bool> isPr,
      Value<double> e1rm,
      Value<int?> restTakenSec,
      Value<int?> supersetGroup,
      required DateTime doneAt,
      Value<int> rowid,
    });
typedef $$SetLogsTableUpdateCompanionBuilder =
    SetLogsCompanion Function({
      Value<String> id,
      Value<String> sessionId,
      Value<String> exerciseId,
      Value<int> setIndex,
      Value<double> kg,
      Value<int> reps,
      Value<int?> seconds,
      Value<double?> rpe,
      Value<String> setType,
      Value<int?> rir,
      Value<String?> swappedFromExerciseId,
      Value<bool> isPr,
      Value<double> e1rm,
      Value<int?> restTakenSec,
      Value<int?> supersetGroup,
      Value<DateTime> doneAt,
      Value<int> rowid,
    });

final class $$SetLogsTableReferences
    extends BaseReferences<_$AppDatabase, $SetLogsTable, SetLog> {
  $$SetLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SessionsTable _sessionIdTable(_$AppDatabase db) => db.sessions
      .createAlias($_aliasNameGenerator(db.setLogs.sessionId, db.sessions.id));

  $$SessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ExercisesTable _exerciseIdTable(_$AppDatabase db) =>
      db.exercises.createAlias(
        $_aliasNameGenerator(db.setLogs.exerciseId, db.exercises.id),
      );

  $$ExercisesTableProcessedTableManager get exerciseId {
    final $_column = $_itemColumn<String>('exercise_id')!;

    final manager = $$ExercisesTableTableManager(
      $_db,
      $_db.exercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PersonalRecordsTable, List<PersonalRecord>>
  _personalRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.personalRecords,
    aliasName: $_aliasNameGenerator(db.setLogs.id, db.personalRecords.setLogId),
  );

  $$PersonalRecordsTableProcessedTableManager get personalRecordsRefs {
    final manager = $$PersonalRecordsTableTableManager(
      $_db,
      $_db.personalRecords,
    ).filter((f) => f.setLogId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _personalRecordsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SetLogsTableFilterComposer
    extends Composer<_$AppDatabase, $SetLogsTable> {
  $$SetLogsTableFilterComposer({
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

  ColumnFilters<int> get setIndex => $composableBuilder(
    column: $table.setIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kg => $composableBuilder(
    column: $table.kg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seconds => $composableBuilder(
    column: $table.seconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rpe => $composableBuilder(
    column: $table.rpe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get setType => $composableBuilder(
    column: $table.setType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rir => $composableBuilder(
    column: $table.rir,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get swappedFromExerciseId => $composableBuilder(
    column: $table.swappedFromExerciseId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPr => $composableBuilder(
    column: $table.isPr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get e1rm => $composableBuilder(
    column: $table.e1rm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get restTakenSec => $composableBuilder(
    column: $table.restTakenSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get supersetGroup => $composableBuilder(
    column: $table.supersetGroup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get doneAt => $composableBuilder(
    column: $table.doneAt,
    builder: (column) => ColumnFilters(column),
  );

  $$SessionsTableFilterComposer get sessionId {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableFilterComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableFilterComposer get exerciseId {
    final $$ExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableFilterComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> personalRecordsRefs(
    Expression<bool> Function($$PersonalRecordsTableFilterComposer f) f,
  ) {
    final $$PersonalRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.personalRecords,
      getReferencedColumn: (t) => t.setLogId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PersonalRecordsTableFilterComposer(
            $db: $db,
            $table: $db.personalRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SetLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $SetLogsTable> {
  $$SetLogsTableOrderingComposer({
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

  ColumnOrderings<int> get setIndex => $composableBuilder(
    column: $table.setIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kg => $composableBuilder(
    column: $table.kg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seconds => $composableBuilder(
    column: $table.seconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rpe => $composableBuilder(
    column: $table.rpe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get setType => $composableBuilder(
    column: $table.setType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rir => $composableBuilder(
    column: $table.rir,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get swappedFromExerciseId => $composableBuilder(
    column: $table.swappedFromExerciseId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPr => $composableBuilder(
    column: $table.isPr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get e1rm => $composableBuilder(
    column: $table.e1rm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get restTakenSec => $composableBuilder(
    column: $table.restTakenSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get supersetGroup => $composableBuilder(
    column: $table.supersetGroup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get doneAt => $composableBuilder(
    column: $table.doneAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$SessionsTableOrderingComposer get sessionId {
    final $$SessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableOrderingComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableOrderingComposer get exerciseId {
    final $$ExercisesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableOrderingComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SetLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SetLogsTable> {
  $$SetLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get setIndex =>
      $composableBuilder(column: $table.setIndex, builder: (column) => column);

  GeneratedColumn<double> get kg =>
      $composableBuilder(column: $table.kg, builder: (column) => column);

  GeneratedColumn<int> get reps =>
      $composableBuilder(column: $table.reps, builder: (column) => column);

  GeneratedColumn<int> get seconds =>
      $composableBuilder(column: $table.seconds, builder: (column) => column);

  GeneratedColumn<double> get rpe =>
      $composableBuilder(column: $table.rpe, builder: (column) => column);

  GeneratedColumn<String> get setType =>
      $composableBuilder(column: $table.setType, builder: (column) => column);

  GeneratedColumn<int> get rir =>
      $composableBuilder(column: $table.rir, builder: (column) => column);

  GeneratedColumn<String> get swappedFromExerciseId => $composableBuilder(
    column: $table.swappedFromExerciseId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isPr =>
      $composableBuilder(column: $table.isPr, builder: (column) => column);

  GeneratedColumn<double> get e1rm =>
      $composableBuilder(column: $table.e1rm, builder: (column) => column);

  GeneratedColumn<int> get restTakenSec => $composableBuilder(
    column: $table.restTakenSec,
    builder: (column) => column,
  );

  GeneratedColumn<int> get supersetGroup => $composableBuilder(
    column: $table.supersetGroup,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get doneAt =>
      $composableBuilder(column: $table.doneAt, builder: (column) => column);

  $$SessionsTableAnnotationComposer get sessionId {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableAnnotationComposer get exerciseId {
    final $$ExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> personalRecordsRefs<T extends Object>(
    Expression<T> Function($$PersonalRecordsTableAnnotationComposer a) f,
  ) {
    final $$PersonalRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.personalRecords,
      getReferencedColumn: (t) => t.setLogId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PersonalRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.personalRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SetLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SetLogsTable,
          SetLog,
          $$SetLogsTableFilterComposer,
          $$SetLogsTableOrderingComposer,
          $$SetLogsTableAnnotationComposer,
          $$SetLogsTableCreateCompanionBuilder,
          $$SetLogsTableUpdateCompanionBuilder,
          (SetLog, $$SetLogsTableReferences),
          SetLog,
          PrefetchHooks Function({
            bool sessionId,
            bool exerciseId,
            bool personalRecordsRefs,
          })
        > {
  $$SetLogsTableTableManager(_$AppDatabase db, $SetLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SetLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SetLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SetLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> exerciseId = const Value.absent(),
                Value<int> setIndex = const Value.absent(),
                Value<double> kg = const Value.absent(),
                Value<int> reps = const Value.absent(),
                Value<int?> seconds = const Value.absent(),
                Value<double?> rpe = const Value.absent(),
                Value<String> setType = const Value.absent(),
                Value<int?> rir = const Value.absent(),
                Value<String?> swappedFromExerciseId = const Value.absent(),
                Value<bool> isPr = const Value.absent(),
                Value<double> e1rm = const Value.absent(),
                Value<int?> restTakenSec = const Value.absent(),
                Value<int?> supersetGroup = const Value.absent(),
                Value<DateTime> doneAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SetLogsCompanion(
                id: id,
                sessionId: sessionId,
                exerciseId: exerciseId,
                setIndex: setIndex,
                kg: kg,
                reps: reps,
                seconds: seconds,
                rpe: rpe,
                setType: setType,
                rir: rir,
                swappedFromExerciseId: swappedFromExerciseId,
                isPr: isPr,
                e1rm: e1rm,
                restTakenSec: restTakenSec,
                supersetGroup: supersetGroup,
                doneAt: doneAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String sessionId,
                required String exerciseId,
                required int setIndex,
                required double kg,
                required int reps,
                Value<int?> seconds = const Value.absent(),
                Value<double?> rpe = const Value.absent(),
                Value<String> setType = const Value.absent(),
                Value<int?> rir = const Value.absent(),
                Value<String?> swappedFromExerciseId = const Value.absent(),
                Value<bool> isPr = const Value.absent(),
                Value<double> e1rm = const Value.absent(),
                Value<int?> restTakenSec = const Value.absent(),
                Value<int?> supersetGroup = const Value.absent(),
                required DateTime doneAt,
                Value<int> rowid = const Value.absent(),
              }) => SetLogsCompanion.insert(
                id: id,
                sessionId: sessionId,
                exerciseId: exerciseId,
                setIndex: setIndex,
                kg: kg,
                reps: reps,
                seconds: seconds,
                rpe: rpe,
                setType: setType,
                rir: rir,
                swappedFromExerciseId: swappedFromExerciseId,
                isPr: isPr,
                e1rm: e1rm,
                restTakenSec: restTakenSec,
                supersetGroup: supersetGroup,
                doneAt: doneAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SetLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                sessionId = false,
                exerciseId = false,
                personalRecordsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (personalRecordsRefs) db.personalRecords,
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
                        if (sessionId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.sessionId,
                                    referencedTable: $$SetLogsTableReferences
                                        ._sessionIdTable(db),
                                    referencedColumn: $$SetLogsTableReferences
                                        ._sessionIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (exerciseId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.exerciseId,
                                    referencedTable: $$SetLogsTableReferences
                                        ._exerciseIdTable(db),
                                    referencedColumn: $$SetLogsTableReferences
                                        ._exerciseIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (personalRecordsRefs)
                        await $_getPrefetchedData<
                          SetLog,
                          $SetLogsTable,
                          PersonalRecord
                        >(
                          currentTable: table,
                          referencedTable: $$SetLogsTableReferences
                              ._personalRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SetLogsTableReferences(
                                db,
                                table,
                                p0,
                              ).personalRecordsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.setLogId == item.id,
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

typedef $$SetLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SetLogsTable,
      SetLog,
      $$SetLogsTableFilterComposer,
      $$SetLogsTableOrderingComposer,
      $$SetLogsTableAnnotationComposer,
      $$SetLogsTableCreateCompanionBuilder,
      $$SetLogsTableUpdateCompanionBuilder,
      (SetLog, $$SetLogsTableReferences),
      SetLog,
      PrefetchHooks Function({
        bool sessionId,
        bool exerciseId,
        bool personalRecordsRefs,
      })
    >;
typedef $$PersonalRecordsTableCreateCompanionBuilder =
    PersonalRecordsCompanion Function({
      required String id,
      required String exerciseId,
      required String kind,
      required double value,
      Value<double?> kg,
      Value<String?> setLogId,
      required DateTime achievedAt,
      Value<int> rowid,
    });
typedef $$PersonalRecordsTableUpdateCompanionBuilder =
    PersonalRecordsCompanion Function({
      Value<String> id,
      Value<String> exerciseId,
      Value<String> kind,
      Value<double> value,
      Value<double?> kg,
      Value<String?> setLogId,
      Value<DateTime> achievedAt,
      Value<int> rowid,
    });

final class $$PersonalRecordsTableReferences
    extends
        BaseReferences<_$AppDatabase, $PersonalRecordsTable, PersonalRecord> {
  $$PersonalRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ExercisesTable _exerciseIdTable(_$AppDatabase db) =>
      db.exercises.createAlias(
        $_aliasNameGenerator(db.personalRecords.exerciseId, db.exercises.id),
      );

  $$ExercisesTableProcessedTableManager get exerciseId {
    final $_column = $_itemColumn<String>('exercise_id')!;

    final manager = $$ExercisesTableTableManager(
      $_db,
      $_db.exercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SetLogsTable _setLogIdTable(_$AppDatabase db) =>
      db.setLogs.createAlias(
        $_aliasNameGenerator(db.personalRecords.setLogId, db.setLogs.id),
      );

  $$SetLogsTableProcessedTableManager? get setLogId {
    final $_column = $_itemColumn<String>('set_log_id');
    if ($_column == null) return null;
    final manager = $$SetLogsTableTableManager(
      $_db,
      $_db.setLogs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_setLogIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PersonalRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $PersonalRecordsTable> {
  $$PersonalRecordsTableFilterComposer({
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

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kg => $composableBuilder(
    column: $table.kg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get achievedAt => $composableBuilder(
    column: $table.achievedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ExercisesTableFilterComposer get exerciseId {
    final $$ExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableFilterComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SetLogsTableFilterComposer get setLogId {
    final $$SetLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.setLogId,
      referencedTable: $db.setLogs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SetLogsTableFilterComposer(
            $db: $db,
            $table: $db.setLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PersonalRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $PersonalRecordsTable> {
  $$PersonalRecordsTableOrderingComposer({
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

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kg => $composableBuilder(
    column: $table.kg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get achievedAt => $composableBuilder(
    column: $table.achievedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ExercisesTableOrderingComposer get exerciseId {
    final $$ExercisesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableOrderingComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SetLogsTableOrderingComposer get setLogId {
    final $$SetLogsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.setLogId,
      referencedTable: $db.setLogs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SetLogsTableOrderingComposer(
            $db: $db,
            $table: $db.setLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PersonalRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PersonalRecordsTable> {
  $$PersonalRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<double> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<double> get kg =>
      $composableBuilder(column: $table.kg, builder: (column) => column);

  GeneratedColumn<DateTime> get achievedAt => $composableBuilder(
    column: $table.achievedAt,
    builder: (column) => column,
  );

  $$ExercisesTableAnnotationComposer get exerciseId {
    final $$ExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SetLogsTableAnnotationComposer get setLogId {
    final $$SetLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.setLogId,
      referencedTable: $db.setLogs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SetLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.setLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PersonalRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PersonalRecordsTable,
          PersonalRecord,
          $$PersonalRecordsTableFilterComposer,
          $$PersonalRecordsTableOrderingComposer,
          $$PersonalRecordsTableAnnotationComposer,
          $$PersonalRecordsTableCreateCompanionBuilder,
          $$PersonalRecordsTableUpdateCompanionBuilder,
          (PersonalRecord, $$PersonalRecordsTableReferences),
          PersonalRecord,
          PrefetchHooks Function({bool exerciseId, bool setLogId})
        > {
  $$PersonalRecordsTableTableManager(
    _$AppDatabase db,
    $PersonalRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PersonalRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PersonalRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PersonalRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> exerciseId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<double> value = const Value.absent(),
                Value<double?> kg = const Value.absent(),
                Value<String?> setLogId = const Value.absent(),
                Value<DateTime> achievedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PersonalRecordsCompanion(
                id: id,
                exerciseId: exerciseId,
                kind: kind,
                value: value,
                kg: kg,
                setLogId: setLogId,
                achievedAt: achievedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String exerciseId,
                required String kind,
                required double value,
                Value<double?> kg = const Value.absent(),
                Value<String?> setLogId = const Value.absent(),
                required DateTime achievedAt,
                Value<int> rowid = const Value.absent(),
              }) => PersonalRecordsCompanion.insert(
                id: id,
                exerciseId: exerciseId,
                kind: kind,
                value: value,
                kg: kg,
                setLogId: setLogId,
                achievedAt: achievedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PersonalRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({exerciseId = false, setLogId = false}) {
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
                    if (exerciseId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.exerciseId,
                                referencedTable:
                                    $$PersonalRecordsTableReferences
                                        ._exerciseIdTable(db),
                                referencedColumn:
                                    $$PersonalRecordsTableReferences
                                        ._exerciseIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (setLogId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.setLogId,
                                referencedTable:
                                    $$PersonalRecordsTableReferences
                                        ._setLogIdTable(db),
                                referencedColumn:
                                    $$PersonalRecordsTableReferences
                                        ._setLogIdTable(db)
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

typedef $$PersonalRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PersonalRecordsTable,
      PersonalRecord,
      $$PersonalRecordsTableFilterComposer,
      $$PersonalRecordsTableOrderingComposer,
      $$PersonalRecordsTableAnnotationComposer,
      $$PersonalRecordsTableCreateCompanionBuilder,
      $$PersonalRecordsTableUpdateCompanionBuilder,
      (PersonalRecord, $$PersonalRecordsTableReferences),
      PersonalRecord,
      PrefetchHooks Function({bool exerciseId, bool setLogId})
    >;
typedef $$AchievementsTableCreateCompanionBuilder =
    AchievementsCompanion Function({
      required String id,
      required DateTime unlockedAt,
      Value<bool> seen,
      Value<int> rowid,
    });
typedef $$AchievementsTableUpdateCompanionBuilder =
    AchievementsCompanion Function({
      Value<String> id,
      Value<DateTime> unlockedAt,
      Value<bool> seen,
      Value<int> rowid,
    });

class $$AchievementsTableFilterComposer
    extends Composer<_$AppDatabase, $AchievementsTable> {
  $$AchievementsTableFilterComposer({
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

  ColumnFilters<DateTime> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get seen => $composableBuilder(
    column: $table.seen,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AchievementsTableOrderingComposer
    extends Composer<_$AppDatabase, $AchievementsTable> {
  $$AchievementsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get seen => $composableBuilder(
    column: $table.seen,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AchievementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AchievementsTable> {
  $$AchievementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get seen =>
      $composableBuilder(column: $table.seen, builder: (column) => column);
}

class $$AchievementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AchievementsTable,
          AchievementRow,
          $$AchievementsTableFilterComposer,
          $$AchievementsTableOrderingComposer,
          $$AchievementsTableAnnotationComposer,
          $$AchievementsTableCreateCompanionBuilder,
          $$AchievementsTableUpdateCompanionBuilder,
          (
            AchievementRow,
            BaseReferences<_$AppDatabase, $AchievementsTable, AchievementRow>,
          ),
          AchievementRow,
          PrefetchHooks Function()
        > {
  $$AchievementsTableTableManager(_$AppDatabase db, $AchievementsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AchievementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AchievementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AchievementsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> unlockedAt = const Value.absent(),
                Value<bool> seen = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AchievementsCompanion(
                id: id,
                unlockedAt: unlockedAt,
                seen: seen,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime unlockedAt,
                Value<bool> seen = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AchievementsCompanion.insert(
                id: id,
                unlockedAt: unlockedAt,
                seen: seen,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AchievementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AchievementsTable,
      AchievementRow,
      $$AchievementsTableFilterComposer,
      $$AchievementsTableOrderingComposer,
      $$AchievementsTableAnnotationComposer,
      $$AchievementsTableCreateCompanionBuilder,
      $$AchievementsTableUpdateCompanionBuilder,
      (
        AchievementRow,
        BaseReferences<_$AppDatabase, $AchievementsTable, AchievementRow>,
      ),
      AchievementRow,
      PrefetchHooks Function()
    >;
typedef $$StreakFreezesTableCreateCompanionBuilder =
    StreakFreezesCompanion Function({
      required String month,
      required String date,
      Value<int> rowid,
    });
typedef $$StreakFreezesTableUpdateCompanionBuilder =
    StreakFreezesCompanion Function({
      Value<String> month,
      Value<String> date,
      Value<int> rowid,
    });

class $$StreakFreezesTableFilterComposer
    extends Composer<_$AppDatabase, $StreakFreezesTable> {
  $$StreakFreezesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StreakFreezesTableOrderingComposer
    extends Composer<_$AppDatabase, $StreakFreezesTable> {
  $$StreakFreezesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StreakFreezesTableAnnotationComposer
    extends Composer<_$AppDatabase, $StreakFreezesTable> {
  $$StreakFreezesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get month =>
      $composableBuilder(column: $table.month, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);
}

class $$StreakFreezesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StreakFreezesTable,
          StreakFreeze,
          $$StreakFreezesTableFilterComposer,
          $$StreakFreezesTableOrderingComposer,
          $$StreakFreezesTableAnnotationComposer,
          $$StreakFreezesTableCreateCompanionBuilder,
          $$StreakFreezesTableUpdateCompanionBuilder,
          (
            StreakFreeze,
            BaseReferences<_$AppDatabase, $StreakFreezesTable, StreakFreeze>,
          ),
          StreakFreeze,
          PrefetchHooks Function()
        > {
  $$StreakFreezesTableTableManager(_$AppDatabase db, $StreakFreezesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StreakFreezesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StreakFreezesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StreakFreezesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> month = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StreakFreezesCompanion(
                month: month,
                date: date,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String month,
                required String date,
                Value<int> rowid = const Value.absent(),
              }) => StreakFreezesCompanion.insert(
                month: month,
                date: date,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StreakFreezesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StreakFreezesTable,
      StreakFreeze,
      $$StreakFreezesTableFilterComposer,
      $$StreakFreezesTableOrderingComposer,
      $$StreakFreezesTableAnnotationComposer,
      $$StreakFreezesTableCreateCompanionBuilder,
      $$StreakFreezesTableUpdateCompanionBuilder,
      (
        StreakFreeze,
        BaseReferences<_$AppDatabase, $StreakFreezesTable, StreakFreeze>,
      ),
      StreakFreeze,
      PrefetchHooks Function()
    >;
typedef $$BodyWeightsTableCreateCompanionBuilder =
    BodyWeightsCompanion Function({
      required String date,
      required double kg,
      Value<int> rowid,
    });
typedef $$BodyWeightsTableUpdateCompanionBuilder =
    BodyWeightsCompanion Function({
      Value<String> date,
      Value<double> kg,
      Value<int> rowid,
    });

class $$BodyWeightsTableFilterComposer
    extends Composer<_$AppDatabase, $BodyWeightsTable> {
  $$BodyWeightsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kg => $composableBuilder(
    column: $table.kg,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BodyWeightsTableOrderingComposer
    extends Composer<_$AppDatabase, $BodyWeightsTable> {
  $$BodyWeightsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kg => $composableBuilder(
    column: $table.kg,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BodyWeightsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BodyWeightsTable> {
  $$BodyWeightsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<double> get kg =>
      $composableBuilder(column: $table.kg, builder: (column) => column);
}

class $$BodyWeightsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BodyWeightsTable,
          BodyWeight,
          $$BodyWeightsTableFilterComposer,
          $$BodyWeightsTableOrderingComposer,
          $$BodyWeightsTableAnnotationComposer,
          $$BodyWeightsTableCreateCompanionBuilder,
          $$BodyWeightsTableUpdateCompanionBuilder,
          (
            BodyWeight,
            BaseReferences<_$AppDatabase, $BodyWeightsTable, BodyWeight>,
          ),
          BodyWeight,
          PrefetchHooks Function()
        > {
  $$BodyWeightsTableTableManager(_$AppDatabase db, $BodyWeightsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BodyWeightsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BodyWeightsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BodyWeightsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> date = const Value.absent(),
                Value<double> kg = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BodyWeightsCompanion(date: date, kg: kg, rowid: rowid),
          createCompanionCallback:
              ({
                required String date,
                required double kg,
                Value<int> rowid = const Value.absent(),
              }) =>
                  BodyWeightsCompanion.insert(date: date, kg: kg, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BodyWeightsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BodyWeightsTable,
      BodyWeight,
      $$BodyWeightsTableFilterComposer,
      $$BodyWeightsTableOrderingComposer,
      $$BodyWeightsTableAnnotationComposer,
      $$BodyWeightsTableCreateCompanionBuilder,
      $$BodyWeightsTableUpdateCompanionBuilder,
      (
        BodyWeight,
        BaseReferences<_$AppDatabase, $BodyWeightsTable, BodyWeight>,
      ),
      BodyWeight,
      PrefetchHooks Function()
    >;
typedef $$MeasurementsTableCreateCompanionBuilder =
    MeasurementsCompanion Function({
      required String date,
      required String part,
      required double cm,
      Value<int> rowid,
    });
typedef $$MeasurementsTableUpdateCompanionBuilder =
    MeasurementsCompanion Function({
      Value<String> date,
      Value<String> part,
      Value<double> cm,
      Value<int> rowid,
    });

class $$MeasurementsTableFilterComposer
    extends Composer<_$AppDatabase, $MeasurementsTable> {
  $$MeasurementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get part => $composableBuilder(
    column: $table.part,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cm => $composableBuilder(
    column: $table.cm,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MeasurementsTableOrderingComposer
    extends Composer<_$AppDatabase, $MeasurementsTable> {
  $$MeasurementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get part => $composableBuilder(
    column: $table.part,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cm => $composableBuilder(
    column: $table.cm,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MeasurementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MeasurementsTable> {
  $$MeasurementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get part =>
      $composableBuilder(column: $table.part, builder: (column) => column);

  GeneratedColumn<double> get cm =>
      $composableBuilder(column: $table.cm, builder: (column) => column);
}

class $$MeasurementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MeasurementsTable,
          Measurement,
          $$MeasurementsTableFilterComposer,
          $$MeasurementsTableOrderingComposer,
          $$MeasurementsTableAnnotationComposer,
          $$MeasurementsTableCreateCompanionBuilder,
          $$MeasurementsTableUpdateCompanionBuilder,
          (
            Measurement,
            BaseReferences<_$AppDatabase, $MeasurementsTable, Measurement>,
          ),
          Measurement,
          PrefetchHooks Function()
        > {
  $$MeasurementsTableTableManager(_$AppDatabase db, $MeasurementsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MeasurementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MeasurementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MeasurementsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> date = const Value.absent(),
                Value<String> part = const Value.absent(),
                Value<double> cm = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MeasurementsCompanion(
                date: date,
                part: part,
                cm: cm,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String date,
                required String part,
                required double cm,
                Value<int> rowid = const Value.absent(),
              }) => MeasurementsCompanion.insert(
                date: date,
                part: part,
                cm: cm,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MeasurementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MeasurementsTable,
      Measurement,
      $$MeasurementsTableFilterComposer,
      $$MeasurementsTableOrderingComposer,
      $$MeasurementsTableAnnotationComposer,
      $$MeasurementsTableCreateCompanionBuilder,
      $$MeasurementsTableUpdateCompanionBuilder,
      (
        Measurement,
        BaseReferences<_$AppDatabase, $MeasurementsTable, Measurement>,
      ),
      Measurement,
      PrefetchHooks Function()
    >;
typedef $$ProgressPhotosTableCreateCompanionBuilder =
    ProgressPhotosCompanion Function({
      required String id,
      required String date,
      required String fileName,
      Value<String?> pose,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$ProgressPhotosTableUpdateCompanionBuilder =
    ProgressPhotosCompanion Function({
      Value<String> id,
      Value<String> date,
      Value<String> fileName,
      Value<String?> pose,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$ProgressPhotosTableFilterComposer
    extends Composer<_$AppDatabase, $ProgressPhotosTable> {
  $$ProgressPhotosTableFilterComposer({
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

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pose => $composableBuilder(
    column: $table.pose,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProgressPhotosTableOrderingComposer
    extends Composer<_$AppDatabase, $ProgressPhotosTable> {
  $$ProgressPhotosTableOrderingComposer({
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

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pose => $composableBuilder(
    column: $table.pose,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProgressPhotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProgressPhotosTable> {
  $$ProgressPhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);

  GeneratedColumn<String> get pose =>
      $composableBuilder(column: $table.pose, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ProgressPhotosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProgressPhotosTable,
          ProgressPhoto,
          $$ProgressPhotosTableFilterComposer,
          $$ProgressPhotosTableOrderingComposer,
          $$ProgressPhotosTableAnnotationComposer,
          $$ProgressPhotosTableCreateCompanionBuilder,
          $$ProgressPhotosTableUpdateCompanionBuilder,
          (
            ProgressPhoto,
            BaseReferences<_$AppDatabase, $ProgressPhotosTable, ProgressPhoto>,
          ),
          ProgressPhoto,
          PrefetchHooks Function()
        > {
  $$ProgressPhotosTableTableManager(
    _$AppDatabase db,
    $ProgressPhotosTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProgressPhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProgressPhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProgressPhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<String> fileName = const Value.absent(),
                Value<String?> pose = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProgressPhotosCompanion(
                id: id,
                date: date,
                fileName: fileName,
                pose: pose,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String date,
                required String fileName,
                Value<String?> pose = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProgressPhotosCompanion.insert(
                id: id,
                date: date,
                fileName: fileName,
                pose: pose,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProgressPhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProgressPhotosTable,
      ProgressPhoto,
      $$ProgressPhotosTableFilterComposer,
      $$ProgressPhotosTableOrderingComposer,
      $$ProgressPhotosTableAnnotationComposer,
      $$ProgressPhotosTableCreateCompanionBuilder,
      $$ProgressPhotosTableUpdateCompanionBuilder,
      (
        ProgressPhoto,
        BaseReferences<_$AppDatabase, $ProgressPhotosTable, ProgressPhoto>,
      ),
      ProgressPhoto,
      PrefetchHooks Function()
    >;
typedef $$NotificationPrefsTableTableCreateCompanionBuilder =
    NotificationPrefsTableCompanion Function({
      Value<String> id,
      Value<String> preset,
      Value<String> typesJson,
      Value<String> reminderDaysJson,
      Value<String> reminderTime,
      Value<bool> quietEnabled,
      Value<String> quietStart,
      Value<String> quietEnd,
      Value<int> rowid,
    });
typedef $$NotificationPrefsTableTableUpdateCompanionBuilder =
    NotificationPrefsTableCompanion Function({
      Value<String> id,
      Value<String> preset,
      Value<String> typesJson,
      Value<String> reminderDaysJson,
      Value<String> reminderTime,
      Value<bool> quietEnabled,
      Value<String> quietStart,
      Value<String> quietEnd,
      Value<int> rowid,
    });

class $$NotificationPrefsTableTableFilterComposer
    extends Composer<_$AppDatabase, $NotificationPrefsTableTable> {
  $$NotificationPrefsTableTableFilterComposer({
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

  ColumnFilters<String> get preset => $composableBuilder(
    column: $table.preset,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get typesJson => $composableBuilder(
    column: $table.typesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reminderDaysJson => $composableBuilder(
    column: $table.reminderDaysJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get quietEnabled => $composableBuilder(
    column: $table.quietEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get quietStart => $composableBuilder(
    column: $table.quietStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get quietEnd => $composableBuilder(
    column: $table.quietEnd,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NotificationPrefsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $NotificationPrefsTableTable> {
  $$NotificationPrefsTableTableOrderingComposer({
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

  ColumnOrderings<String> get preset => $composableBuilder(
    column: $table.preset,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get typesJson => $composableBuilder(
    column: $table.typesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reminderDaysJson => $composableBuilder(
    column: $table.reminderDaysJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get quietEnabled => $composableBuilder(
    column: $table.quietEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get quietStart => $composableBuilder(
    column: $table.quietStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get quietEnd => $composableBuilder(
    column: $table.quietEnd,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NotificationPrefsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $NotificationPrefsTableTable> {
  $$NotificationPrefsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get preset =>
      $composableBuilder(column: $table.preset, builder: (column) => column);

  GeneratedColumn<String> get typesJson =>
      $composableBuilder(column: $table.typesJson, builder: (column) => column);

  GeneratedColumn<String> get reminderDaysJson => $composableBuilder(
    column: $table.reminderDaysJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get quietEnabled => $composableBuilder(
    column: $table.quietEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get quietStart => $composableBuilder(
    column: $table.quietStart,
    builder: (column) => column,
  );

  GeneratedColumn<String> get quietEnd =>
      $composableBuilder(column: $table.quietEnd, builder: (column) => column);
}

class $$NotificationPrefsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NotificationPrefsTableTable,
          NotificationPrefs,
          $$NotificationPrefsTableTableFilterComposer,
          $$NotificationPrefsTableTableOrderingComposer,
          $$NotificationPrefsTableTableAnnotationComposer,
          $$NotificationPrefsTableTableCreateCompanionBuilder,
          $$NotificationPrefsTableTableUpdateCompanionBuilder,
          (
            NotificationPrefs,
            BaseReferences<
              _$AppDatabase,
              $NotificationPrefsTableTable,
              NotificationPrefs
            >,
          ),
          NotificationPrefs,
          PrefetchHooks Function()
        > {
  $$NotificationPrefsTableTableTableManager(
    _$AppDatabase db,
    $NotificationPrefsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NotificationPrefsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$NotificationPrefsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$NotificationPrefsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> preset = const Value.absent(),
                Value<String> typesJson = const Value.absent(),
                Value<String> reminderDaysJson = const Value.absent(),
                Value<String> reminderTime = const Value.absent(),
                Value<bool> quietEnabled = const Value.absent(),
                Value<String> quietStart = const Value.absent(),
                Value<String> quietEnd = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NotificationPrefsTableCompanion(
                id: id,
                preset: preset,
                typesJson: typesJson,
                reminderDaysJson: reminderDaysJson,
                reminderTime: reminderTime,
                quietEnabled: quietEnabled,
                quietStart: quietStart,
                quietEnd: quietEnd,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> preset = const Value.absent(),
                Value<String> typesJson = const Value.absent(),
                Value<String> reminderDaysJson = const Value.absent(),
                Value<String> reminderTime = const Value.absent(),
                Value<bool> quietEnabled = const Value.absent(),
                Value<String> quietStart = const Value.absent(),
                Value<String> quietEnd = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NotificationPrefsTableCompanion.insert(
                id: id,
                preset: preset,
                typesJson: typesJson,
                reminderDaysJson: reminderDaysJson,
                reminderTime: reminderTime,
                quietEnabled: quietEnabled,
                quietStart: quietStart,
                quietEnd: quietEnd,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NotificationPrefsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NotificationPrefsTableTable,
      NotificationPrefs,
      $$NotificationPrefsTableTableFilterComposer,
      $$NotificationPrefsTableTableOrderingComposer,
      $$NotificationPrefsTableTableAnnotationComposer,
      $$NotificationPrefsTableTableCreateCompanionBuilder,
      $$NotificationPrefsTableTableUpdateCompanionBuilder,
      (
        NotificationPrefs,
        BaseReferences<
          _$AppDatabase,
          $NotificationPrefsTableTable,
          NotificationPrefs
        >,
      ),
      NotificationPrefs,
      PrefetchHooks Function()
    >;
typedef $$PlanEnrollmentsTableCreateCompanionBuilder =
    PlanEnrollmentsCompanion Function({
      required String id,
      required String planId,
      required String startDate,
      Value<int> currentWeek,
      Value<bool> active,
      Value<DateTime?> endedAt,
      Value<String?> previousPlanJson,
      Value<String?> lastProgressJson,
      Value<int> rowid,
    });
typedef $$PlanEnrollmentsTableUpdateCompanionBuilder =
    PlanEnrollmentsCompanion Function({
      Value<String> id,
      Value<String> planId,
      Value<String> startDate,
      Value<int> currentWeek,
      Value<bool> active,
      Value<DateTime?> endedAt,
      Value<String?> previousPlanJson,
      Value<String?> lastProgressJson,
      Value<int> rowid,
    });

final class $$PlanEnrollmentsTableReferences
    extends
        BaseReferences<_$AppDatabase, $PlanEnrollmentsTable, PlanEnrollment> {
  $$PlanEnrollmentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PlansTable _planIdTable(_$AppDatabase db) => db.plans.createAlias(
    $_aliasNameGenerator(db.planEnrollments.planId, db.plans.id),
  );

  $$PlansTableProcessedTableManager get planId {
    final $_column = $_itemColumn<String>('plan_id')!;

    final manager = $$PlansTableTableManager(
      $_db,
      $_db.plans,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_planIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PlanEnrollmentsTableFilterComposer
    extends Composer<_$AppDatabase, $PlanEnrollmentsTable> {
  $$PlanEnrollmentsTableFilterComposer({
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

  ColumnFilters<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentWeek => $composableBuilder(
    column: $table.currentWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get previousPlanJson => $composableBuilder(
    column: $table.previousPlanJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastProgressJson => $composableBuilder(
    column: $table.lastProgressJson,
    builder: (column) => ColumnFilters(column),
  );

  $$PlansTableFilterComposer get planId {
    final $$PlansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planId,
      referencedTable: $db.plans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlansTableFilterComposer(
            $db: $db,
            $table: $db.plans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlanEnrollmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $PlanEnrollmentsTable> {
  $$PlanEnrollmentsTableOrderingComposer({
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

  ColumnOrderings<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentWeek => $composableBuilder(
    column: $table.currentWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get previousPlanJson => $composableBuilder(
    column: $table.previousPlanJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastProgressJson => $composableBuilder(
    column: $table.lastProgressJson,
    builder: (column) => ColumnOrderings(column),
  );

  $$PlansTableOrderingComposer get planId {
    final $$PlansTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planId,
      referencedTable: $db.plans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlansTableOrderingComposer(
            $db: $db,
            $table: $db.plans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlanEnrollmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlanEnrollmentsTable> {
  $$PlanEnrollmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<int> get currentWeek => $composableBuilder(
    column: $table.currentWeek,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<String> get previousPlanJson => $composableBuilder(
    column: $table.previousPlanJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastProgressJson => $composableBuilder(
    column: $table.lastProgressJson,
    builder: (column) => column,
  );

  $$PlansTableAnnotationComposer get planId {
    final $$PlansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planId,
      referencedTable: $db.plans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlansTableAnnotationComposer(
            $db: $db,
            $table: $db.plans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlanEnrollmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlanEnrollmentsTable,
          PlanEnrollment,
          $$PlanEnrollmentsTableFilterComposer,
          $$PlanEnrollmentsTableOrderingComposer,
          $$PlanEnrollmentsTableAnnotationComposer,
          $$PlanEnrollmentsTableCreateCompanionBuilder,
          $$PlanEnrollmentsTableUpdateCompanionBuilder,
          (PlanEnrollment, $$PlanEnrollmentsTableReferences),
          PlanEnrollment,
          PrefetchHooks Function({bool planId})
        > {
  $$PlanEnrollmentsTableTableManager(
    _$AppDatabase db,
    $PlanEnrollmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlanEnrollmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlanEnrollmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlanEnrollmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> planId = const Value.absent(),
                Value<String> startDate = const Value.absent(),
                Value<int> currentWeek = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<String?> previousPlanJson = const Value.absent(),
                Value<String?> lastProgressJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlanEnrollmentsCompanion(
                id: id,
                planId: planId,
                startDate: startDate,
                currentWeek: currentWeek,
                active: active,
                endedAt: endedAt,
                previousPlanJson: previousPlanJson,
                lastProgressJson: lastProgressJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String planId,
                required String startDate,
                Value<int> currentWeek = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<String?> previousPlanJson = const Value.absent(),
                Value<String?> lastProgressJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlanEnrollmentsCompanion.insert(
                id: id,
                planId: planId,
                startDate: startDate,
                currentWeek: currentWeek,
                active: active,
                endedAt: endedAt,
                previousPlanJson: previousPlanJson,
                lastProgressJson: lastProgressJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PlanEnrollmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({planId = false}) {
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
                    if (planId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.planId,
                                referencedTable:
                                    $$PlanEnrollmentsTableReferences
                                        ._planIdTable(db),
                                referencedColumn:
                                    $$PlanEnrollmentsTableReferences
                                        ._planIdTable(db)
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

typedef $$PlanEnrollmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlanEnrollmentsTable,
      PlanEnrollment,
      $$PlanEnrollmentsTableFilterComposer,
      $$PlanEnrollmentsTableOrderingComposer,
      $$PlanEnrollmentsTableAnnotationComposer,
      $$PlanEnrollmentsTableCreateCompanionBuilder,
      $$PlanEnrollmentsTableUpdateCompanionBuilder,
      (PlanEnrollment, $$PlanEnrollmentsTableReferences),
      PlanEnrollment,
      PrefetchHooks Function({bool planId})
    >;
typedef $$GymModeSettingsTableTableCreateCompanionBuilder =
    GymModeSettingsTableCompanion Function({
      Value<String> id,
      Value<bool> keepScreenOn,
      Value<bool> haptics,
      Value<bool> sound,
      Value<bool> autoLock,
      Value<String> hand,
      Value<int> rowid,
    });
typedef $$GymModeSettingsTableTableUpdateCompanionBuilder =
    GymModeSettingsTableCompanion Function({
      Value<String> id,
      Value<bool> keepScreenOn,
      Value<bool> haptics,
      Value<bool> sound,
      Value<bool> autoLock,
      Value<String> hand,
      Value<int> rowid,
    });

class $$GymModeSettingsTableTableFilterComposer
    extends Composer<_$AppDatabase, $GymModeSettingsTableTable> {
  $$GymModeSettingsTableTableFilterComposer({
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

  ColumnFilters<bool> get keepScreenOn => $composableBuilder(
    column: $table.keepScreenOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get haptics => $composableBuilder(
    column: $table.haptics,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sound => $composableBuilder(
    column: $table.sound,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get autoLock => $composableBuilder(
    column: $table.autoLock,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hand => $composableBuilder(
    column: $table.hand,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GymModeSettingsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $GymModeSettingsTableTable> {
  $$GymModeSettingsTableTableOrderingComposer({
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

  ColumnOrderings<bool> get keepScreenOn => $composableBuilder(
    column: $table.keepScreenOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get haptics => $composableBuilder(
    column: $table.haptics,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sound => $composableBuilder(
    column: $table.sound,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get autoLock => $composableBuilder(
    column: $table.autoLock,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hand => $composableBuilder(
    column: $table.hand,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GymModeSettingsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $GymModeSettingsTableTable> {
  $$GymModeSettingsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get keepScreenOn => $composableBuilder(
    column: $table.keepScreenOn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get haptics =>
      $composableBuilder(column: $table.haptics, builder: (column) => column);

  GeneratedColumn<bool> get sound =>
      $composableBuilder(column: $table.sound, builder: (column) => column);

  GeneratedColumn<bool> get autoLock =>
      $composableBuilder(column: $table.autoLock, builder: (column) => column);

  GeneratedColumn<String> get hand =>
      $composableBuilder(column: $table.hand, builder: (column) => column);
}

class $$GymModeSettingsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GymModeSettingsTableTable,
          GymModeSettings,
          $$GymModeSettingsTableTableFilterComposer,
          $$GymModeSettingsTableTableOrderingComposer,
          $$GymModeSettingsTableTableAnnotationComposer,
          $$GymModeSettingsTableTableCreateCompanionBuilder,
          $$GymModeSettingsTableTableUpdateCompanionBuilder,
          (
            GymModeSettings,
            BaseReferences<
              _$AppDatabase,
              $GymModeSettingsTableTable,
              GymModeSettings
            >,
          ),
          GymModeSettings,
          PrefetchHooks Function()
        > {
  $$GymModeSettingsTableTableTableManager(
    _$AppDatabase db,
    $GymModeSettingsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GymModeSettingsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GymModeSettingsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$GymModeSettingsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<bool> keepScreenOn = const Value.absent(),
                Value<bool> haptics = const Value.absent(),
                Value<bool> sound = const Value.absent(),
                Value<bool> autoLock = const Value.absent(),
                Value<String> hand = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GymModeSettingsTableCompanion(
                id: id,
                keepScreenOn: keepScreenOn,
                haptics: haptics,
                sound: sound,
                autoLock: autoLock,
                hand: hand,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<bool> keepScreenOn = const Value.absent(),
                Value<bool> haptics = const Value.absent(),
                Value<bool> sound = const Value.absent(),
                Value<bool> autoLock = const Value.absent(),
                Value<String> hand = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GymModeSettingsTableCompanion.insert(
                id: id,
                keepScreenOn: keepScreenOn,
                haptics: haptics,
                sound: sound,
                autoLock: autoLock,
                hand: hand,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GymModeSettingsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GymModeSettingsTableTable,
      GymModeSettings,
      $$GymModeSettingsTableTableFilterComposer,
      $$GymModeSettingsTableTableOrderingComposer,
      $$GymModeSettingsTableTableAnnotationComposer,
      $$GymModeSettingsTableTableCreateCompanionBuilder,
      $$GymModeSettingsTableTableUpdateCompanionBuilder,
      (
        GymModeSettings,
        BaseReferences<
          _$AppDatabase,
          $GymModeSettingsTableTable,
          GymModeSettings
        >,
      ),
      GymModeSettings,
      PrefetchHooks Function()
    >;
typedef $$SharePrefsTableTableCreateCompanionBuilder =
    SharePrefsTableCompanion Function({
      Value<String> id,
      Value<String> template,
      Value<String> format,
      Value<bool> showWeight,
      Value<String> background,
      Value<bool> prBadge,
      Value<String> inkColor,
      Value<int> rowid,
    });
typedef $$SharePrefsTableTableUpdateCompanionBuilder =
    SharePrefsTableCompanion Function({
      Value<String> id,
      Value<String> template,
      Value<String> format,
      Value<bool> showWeight,
      Value<String> background,
      Value<bool> prBadge,
      Value<String> inkColor,
      Value<int> rowid,
    });

class $$SharePrefsTableTableFilterComposer
    extends Composer<_$AppDatabase, $SharePrefsTableTable> {
  $$SharePrefsTableTableFilterComposer({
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

  ColumnFilters<String> get template => $composableBuilder(
    column: $table.template,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get format => $composableBuilder(
    column: $table.format,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get showWeight => $composableBuilder(
    column: $table.showWeight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get background => $composableBuilder(
    column: $table.background,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get prBadge => $composableBuilder(
    column: $table.prBadge,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get inkColor => $composableBuilder(
    column: $table.inkColor,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SharePrefsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SharePrefsTableTable> {
  $$SharePrefsTableTableOrderingComposer({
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

  ColumnOrderings<String> get template => $composableBuilder(
    column: $table.template,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get format => $composableBuilder(
    column: $table.format,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get showWeight => $composableBuilder(
    column: $table.showWeight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get background => $composableBuilder(
    column: $table.background,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get prBadge => $composableBuilder(
    column: $table.prBadge,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get inkColor => $composableBuilder(
    column: $table.inkColor,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SharePrefsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SharePrefsTableTable> {
  $$SharePrefsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get template =>
      $composableBuilder(column: $table.template, builder: (column) => column);

  GeneratedColumn<String> get format =>
      $composableBuilder(column: $table.format, builder: (column) => column);

  GeneratedColumn<bool> get showWeight => $composableBuilder(
    column: $table.showWeight,
    builder: (column) => column,
  );

  GeneratedColumn<String> get background => $composableBuilder(
    column: $table.background,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get prBadge =>
      $composableBuilder(column: $table.prBadge, builder: (column) => column);

  GeneratedColumn<String> get inkColor =>
      $composableBuilder(column: $table.inkColor, builder: (column) => column);
}

class $$SharePrefsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SharePrefsTableTable,
          SharePrefs,
          $$SharePrefsTableTableFilterComposer,
          $$SharePrefsTableTableOrderingComposer,
          $$SharePrefsTableTableAnnotationComposer,
          $$SharePrefsTableTableCreateCompanionBuilder,
          $$SharePrefsTableTableUpdateCompanionBuilder,
          (
            SharePrefs,
            BaseReferences<_$AppDatabase, $SharePrefsTableTable, SharePrefs>,
          ),
          SharePrefs,
          PrefetchHooks Function()
        > {
  $$SharePrefsTableTableTableManager(
    _$AppDatabase db,
    $SharePrefsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SharePrefsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SharePrefsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SharePrefsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> template = const Value.absent(),
                Value<String> format = const Value.absent(),
                Value<bool> showWeight = const Value.absent(),
                Value<String> background = const Value.absent(),
                Value<bool> prBadge = const Value.absent(),
                Value<String> inkColor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SharePrefsTableCompanion(
                id: id,
                template: template,
                format: format,
                showWeight: showWeight,
                background: background,
                prBadge: prBadge,
                inkColor: inkColor,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> template = const Value.absent(),
                Value<String> format = const Value.absent(),
                Value<bool> showWeight = const Value.absent(),
                Value<String> background = const Value.absent(),
                Value<bool> prBadge = const Value.absent(),
                Value<String> inkColor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SharePrefsTableCompanion.insert(
                id: id,
                template: template,
                format: format,
                showWeight: showWeight,
                background: background,
                prBadge: prBadge,
                inkColor: inkColor,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SharePrefsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SharePrefsTableTable,
      SharePrefs,
      $$SharePrefsTableTableFilterComposer,
      $$SharePrefsTableTableOrderingComposer,
      $$SharePrefsTableTableAnnotationComposer,
      $$SharePrefsTableTableCreateCompanionBuilder,
      $$SharePrefsTableTableUpdateCompanionBuilder,
      (
        SharePrefs,
        BaseReferences<_$AppDatabase, $SharePrefsTableTable, SharePrefs>,
      ),
      SharePrefs,
      PrefetchHooks Function()
    >;
typedef $$SleepLogsTableCreateCompanionBuilder =
    SleepLogsCompanion Function({
      Value<int> id,
      required String date,
      required double hours,
      required int quality,
      Value<int?> bedTime,
      Value<int?> wakeTime,
    });
typedef $$SleepLogsTableUpdateCompanionBuilder =
    SleepLogsCompanion Function({
      Value<int> id,
      Value<String> date,
      Value<double> hours,
      Value<int> quality,
      Value<int?> bedTime,
      Value<int?> wakeTime,
    });

class $$SleepLogsTableFilterComposer
    extends Composer<_$AppDatabase, $SleepLogsTable> {
  $$SleepLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get hours => $composableBuilder(
    column: $table.hours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bedTime => $composableBuilder(
    column: $table.bedTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get wakeTime => $composableBuilder(
    column: $table.wakeTime,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SleepLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $SleepLogsTable> {
  $$SleepLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get hours => $composableBuilder(
    column: $table.hours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bedTime => $composableBuilder(
    column: $table.bedTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get wakeTime => $composableBuilder(
    column: $table.wakeTime,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SleepLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SleepLogsTable> {
  $$SleepLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<double> get hours =>
      $composableBuilder(column: $table.hours, builder: (column) => column);

  GeneratedColumn<int> get quality =>
      $composableBuilder(column: $table.quality, builder: (column) => column);

  GeneratedColumn<int> get bedTime =>
      $composableBuilder(column: $table.bedTime, builder: (column) => column);

  GeneratedColumn<int> get wakeTime =>
      $composableBuilder(column: $table.wakeTime, builder: (column) => column);
}

class $$SleepLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SleepLogsTable,
          SleepLog,
          $$SleepLogsTableFilterComposer,
          $$SleepLogsTableOrderingComposer,
          $$SleepLogsTableAnnotationComposer,
          $$SleepLogsTableCreateCompanionBuilder,
          $$SleepLogsTableUpdateCompanionBuilder,
          (SleepLog, BaseReferences<_$AppDatabase, $SleepLogsTable, SleepLog>),
          SleepLog,
          PrefetchHooks Function()
        > {
  $$SleepLogsTableTableManager(_$AppDatabase db, $SleepLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SleepLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SleepLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SleepLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<double> hours = const Value.absent(),
                Value<int> quality = const Value.absent(),
                Value<int?> bedTime = const Value.absent(),
                Value<int?> wakeTime = const Value.absent(),
              }) => SleepLogsCompanion(
                id: id,
                date: date,
                hours: hours,
                quality: quality,
                bedTime: bedTime,
                wakeTime: wakeTime,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String date,
                required double hours,
                required int quality,
                Value<int?> bedTime = const Value.absent(),
                Value<int?> wakeTime = const Value.absent(),
              }) => SleepLogsCompanion.insert(
                id: id,
                date: date,
                hours: hours,
                quality: quality,
                bedTime: bedTime,
                wakeTime: wakeTime,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SleepLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SleepLogsTable,
      SleepLog,
      $$SleepLogsTableFilterComposer,
      $$SleepLogsTableOrderingComposer,
      $$SleepLogsTableAnnotationComposer,
      $$SleepLogsTableCreateCompanionBuilder,
      $$SleepLogsTableUpdateCompanionBuilder,
      (SleepLog, BaseReferences<_$AppDatabase, $SleepLogsTable, SleepLog>),
      SleepLog,
      PrefetchHooks Function()
    >;
typedef $$EnergyCheckinsTableCreateCompanionBuilder =
    EnergyCheckinsCompanion Function({
      Value<int> id,
      required String date,
      required int level,
    });
typedef $$EnergyCheckinsTableUpdateCompanionBuilder =
    EnergyCheckinsCompanion Function({
      Value<int> id,
      Value<String> date,
      Value<int> level,
    });

class $$EnergyCheckinsTableFilterComposer
    extends Composer<_$AppDatabase, $EnergyCheckinsTable> {
  $$EnergyCheckinsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EnergyCheckinsTableOrderingComposer
    extends Composer<_$AppDatabase, $EnergyCheckinsTable> {
  $$EnergyCheckinsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EnergyCheckinsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EnergyCheckinsTable> {
  $$EnergyCheckinsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);
}

class $$EnergyCheckinsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EnergyCheckinsTable,
          EnergyCheckin,
          $$EnergyCheckinsTableFilterComposer,
          $$EnergyCheckinsTableOrderingComposer,
          $$EnergyCheckinsTableAnnotationComposer,
          $$EnergyCheckinsTableCreateCompanionBuilder,
          $$EnergyCheckinsTableUpdateCompanionBuilder,
          (
            EnergyCheckin,
            BaseReferences<_$AppDatabase, $EnergyCheckinsTable, EnergyCheckin>,
          ),
          EnergyCheckin,
          PrefetchHooks Function()
        > {
  $$EnergyCheckinsTableTableManager(
    _$AppDatabase db,
    $EnergyCheckinsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EnergyCheckinsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EnergyCheckinsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EnergyCheckinsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<int> level = const Value.absent(),
              }) => EnergyCheckinsCompanion(id: id, date: date, level: level),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String date,
                required int level,
              }) => EnergyCheckinsCompanion.insert(
                id: id,
                date: date,
                level: level,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EnergyCheckinsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EnergyCheckinsTable,
      EnergyCheckin,
      $$EnergyCheckinsTableFilterComposer,
      $$EnergyCheckinsTableOrderingComposer,
      $$EnergyCheckinsTableAnnotationComposer,
      $$EnergyCheckinsTableCreateCompanionBuilder,
      $$EnergyCheckinsTableUpdateCompanionBuilder,
      (
        EnergyCheckin,
        BaseReferences<_$AppDatabase, $EnergyCheckinsTable, EnergyCheckin>,
      ),
      EnergyCheckin,
      PrefetchHooks Function()
    >;
typedef $$WidgetConfigsTableCreateCompanionBuilder =
    WidgetConfigsCompanion Function({
      Value<int> widgetId,
      required String kind,
    });
typedef $$WidgetConfigsTableUpdateCompanionBuilder =
    WidgetConfigsCompanion Function({Value<int> widgetId, Value<String> kind});

class $$WidgetConfigsTableFilterComposer
    extends Composer<_$AppDatabase, $WidgetConfigsTable> {
  $$WidgetConfigsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get widgetId => $composableBuilder(
    column: $table.widgetId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WidgetConfigsTableOrderingComposer
    extends Composer<_$AppDatabase, $WidgetConfigsTable> {
  $$WidgetConfigsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get widgetId => $composableBuilder(
    column: $table.widgetId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WidgetConfigsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WidgetConfigsTable> {
  $$WidgetConfigsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get widgetId =>
      $composableBuilder(column: $table.widgetId, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);
}

class $$WidgetConfigsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WidgetConfigsTable,
          WidgetConfig,
          $$WidgetConfigsTableFilterComposer,
          $$WidgetConfigsTableOrderingComposer,
          $$WidgetConfigsTableAnnotationComposer,
          $$WidgetConfigsTableCreateCompanionBuilder,
          $$WidgetConfigsTableUpdateCompanionBuilder,
          (
            WidgetConfig,
            BaseReferences<_$AppDatabase, $WidgetConfigsTable, WidgetConfig>,
          ),
          WidgetConfig,
          PrefetchHooks Function()
        > {
  $$WidgetConfigsTableTableManager(_$AppDatabase db, $WidgetConfigsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WidgetConfigsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WidgetConfigsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WidgetConfigsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> widgetId = const Value.absent(),
                Value<String> kind = const Value.absent(),
              }) => WidgetConfigsCompanion(widgetId: widgetId, kind: kind),
          createCompanionCallback:
              ({
                Value<int> widgetId = const Value.absent(),
                required String kind,
              }) =>
                  WidgetConfigsCompanion.insert(widgetId: widgetId, kind: kind),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WidgetConfigsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WidgetConfigsTable,
      WidgetConfig,
      $$WidgetConfigsTableFilterComposer,
      $$WidgetConfigsTableOrderingComposer,
      $$WidgetConfigsTableAnnotationComposer,
      $$WidgetConfigsTableCreateCompanionBuilder,
      $$WidgetConfigsTableUpdateCompanionBuilder,
      (
        WidgetConfig,
        BaseReferences<_$AppDatabase, $WidgetConfigsTable, WidgetConfig>,
      ),
      WidgetConfig,
      PrefetchHooks Function()
    >;
typedef $$InjuriesTableCreateCompanionBuilder =
    InjuriesCompanion Function({
      required String zone,
      Value<String> severity,
      Value<bool> chronic,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$InjuriesTableUpdateCompanionBuilder =
    InjuriesCompanion Function({
      Value<String> zone,
      Value<String> severity,
      Value<bool> chronic,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$InjuriesTableFilterComposer
    extends Composer<_$AppDatabase, $InjuriesTable> {
  $$InjuriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get zone => $composableBuilder(
    column: $table.zone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get chronic => $composableBuilder(
    column: $table.chronic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$InjuriesTableOrderingComposer
    extends Composer<_$AppDatabase, $InjuriesTable> {
  $$InjuriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get zone => $composableBuilder(
    column: $table.zone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get chronic => $composableBuilder(
    column: $table.chronic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InjuriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $InjuriesTable> {
  $$InjuriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get zone =>
      $composableBuilder(column: $table.zone, builder: (column) => column);

  GeneratedColumn<String> get severity =>
      $composableBuilder(column: $table.severity, builder: (column) => column);

  GeneratedColumn<bool> get chronic =>
      $composableBuilder(column: $table.chronic, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$InjuriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InjuriesTable,
          Injury,
          $$InjuriesTableFilterComposer,
          $$InjuriesTableOrderingComposer,
          $$InjuriesTableAnnotationComposer,
          $$InjuriesTableCreateCompanionBuilder,
          $$InjuriesTableUpdateCompanionBuilder,
          (Injury, BaseReferences<_$AppDatabase, $InjuriesTable, Injury>),
          Injury,
          PrefetchHooks Function()
        > {
  $$InjuriesTableTableManager(_$AppDatabase db, $InjuriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InjuriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InjuriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InjuriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> zone = const Value.absent(),
                Value<String> severity = const Value.absent(),
                Value<bool> chronic = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InjuriesCompanion(
                zone: zone,
                severity: severity,
                chronic: chronic,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String zone,
                Value<String> severity = const Value.absent(),
                Value<bool> chronic = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InjuriesCompanion.insert(
                zone: zone,
                severity: severity,
                chronic: chronic,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$InjuriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InjuriesTable,
      Injury,
      $$InjuriesTableFilterComposer,
      $$InjuriesTableOrderingComposer,
      $$InjuriesTableAnnotationComposer,
      $$InjuriesTableCreateCompanionBuilder,
      $$InjuriesTableUpdateCompanionBuilder,
      (Injury, BaseReferences<_$AppDatabase, $InjuriesTable, Injury>),
      Injury,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UserProfileTableTableTableManager get userProfileTable =>
      $$UserProfileTableTableTableManager(_db, _db.userProfileTable);
  $$SettingsTableTableTableManager get settingsTable =>
      $$SettingsTableTableTableManager(_db, _db.settingsTable);
  $$AppMetaTableTableTableManager get appMetaTable =>
      $$AppMetaTableTableTableManager(_db, _db.appMetaTable);
  $$ExercisesTableTableManager get exercises =>
      $$ExercisesTableTableManager(_db, _db.exercises);
  $$ExerciseContentsTableTableManager get exerciseContents =>
      $$ExerciseContentsTableTableManager(_db, _db.exerciseContents);
  $$ExerciseMusclesTableTableManager get exerciseMuscles =>
      $$ExerciseMusclesTableTableManager(_db, _db.exerciseMuscles);
  $$RoutinesTableTableManager get routines =>
      $$RoutinesTableTableManager(_db, _db.routines);
  $$RoutineExercisesTableTableManager get routineExercises =>
      $$RoutineExercisesTableTableManager(_db, _db.routineExercises);
  $$WeekPlanDaysTableTableManager get weekPlanDays =>
      $$WeekPlanDaysTableTableManager(_db, _db.weekPlanDays);
  $$TemplatesTableTableManager get templates =>
      $$TemplatesTableTableManager(_db, _db.templates);
  $$PlansTableTableManager get plans =>
      $$PlansTableTableManager(_db, _db.plans);
  $$PlanWeeksTableTableManager get planWeeks =>
      $$PlanWeeksTableTableManager(_db, _db.planWeeks);
  $$PlanSessionsTableTableManager get planSessions =>
      $$PlanSessionsTableTableManager(_db, _db.planSessions);
  $$ImportJobsTableTableManager get importJobs =>
      $$ImportJobsTableTableManager(_db, _db.importJobs);
  $$SessionsTableTableManager get sessions =>
      $$SessionsTableTableManager(_db, _db.sessions);
  $$SetLogsTableTableManager get setLogs =>
      $$SetLogsTableTableManager(_db, _db.setLogs);
  $$PersonalRecordsTableTableManager get personalRecords =>
      $$PersonalRecordsTableTableManager(_db, _db.personalRecords);
  $$AchievementsTableTableManager get achievements =>
      $$AchievementsTableTableManager(_db, _db.achievements);
  $$StreakFreezesTableTableManager get streakFreezes =>
      $$StreakFreezesTableTableManager(_db, _db.streakFreezes);
  $$BodyWeightsTableTableManager get bodyWeights =>
      $$BodyWeightsTableTableManager(_db, _db.bodyWeights);
  $$MeasurementsTableTableManager get measurements =>
      $$MeasurementsTableTableManager(_db, _db.measurements);
  $$ProgressPhotosTableTableManager get progressPhotos =>
      $$ProgressPhotosTableTableManager(_db, _db.progressPhotos);
  $$NotificationPrefsTableTableTableManager get notificationPrefsTable =>
      $$NotificationPrefsTableTableTableManager(
        _db,
        _db.notificationPrefsTable,
      );
  $$PlanEnrollmentsTableTableManager get planEnrollments =>
      $$PlanEnrollmentsTableTableManager(_db, _db.planEnrollments);
  $$GymModeSettingsTableTableTableManager get gymModeSettingsTable =>
      $$GymModeSettingsTableTableTableManager(_db, _db.gymModeSettingsTable);
  $$SharePrefsTableTableTableManager get sharePrefsTable =>
      $$SharePrefsTableTableTableManager(_db, _db.sharePrefsTable);
  $$SleepLogsTableTableManager get sleepLogs =>
      $$SleepLogsTableTableManager(_db, _db.sleepLogs);
  $$EnergyCheckinsTableTableManager get energyCheckins =>
      $$EnergyCheckinsTableTableManager(_db, _db.energyCheckins);
  $$WidgetConfigsTableTableManager get widgetConfigs =>
      $$WidgetConfigsTableTableManager(_db, _db.widgetConfigs);
  $$InjuriesTableTableManager get injuries =>
      $$InjuriesTableTableManager(_db, _db.injuries);
}
