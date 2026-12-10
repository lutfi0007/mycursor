// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $AppProfilesTable extends AppProfiles
    with TableInfo<$AppProfilesTable, AppProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _displayNameMeta =
      const VerificationMeta('displayName');
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
      'display_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _bandMeta = const VerificationMeta('band');
  @override
  late final GeneratedColumn<String> band = GeneratedColumn<String>(
      'band', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _avatarKeyMeta =
      const VerificationMeta('avatarKey');
  @override
  late final GeneratedColumn<String> avatarKey = GeneratedColumn<String>(
      'avatar_key', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('star'));
  static const VerificationMeta _xpMeta = const VerificationMeta('xp');
  @override
  late final GeneratedColumn<int> xp = GeneratedColumn<int>(
      'xp', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _streakDaysMeta =
      const VerificationMeta('streakDays');
  @override
  late final GeneratedColumn<int> streakDays = GeneratedColumn<int>(
      'streak_days', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lastActiveAtMeta =
      const VerificationMeta('lastActiveAt');
  @override
  late final GeneratedColumn<DateTime> lastActiveAt = GeneratedColumn<DateTime>(
      'last_active_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        displayName,
        band,
        avatarKey,
        xp,
        streakDays,
        lastActiveAt,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_profiles';
  @override
  VerificationContext validateIntegrity(Insertable<AppProfile> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
          _displayNameMeta,
          displayName.isAcceptableOrUnknown(
              data['display_name']!, _displayNameMeta));
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('band')) {
      context.handle(
          _bandMeta, band.isAcceptableOrUnknown(data['band']!, _bandMeta));
    } else if (isInserting) {
      context.missing(_bandMeta);
    }
    if (data.containsKey('avatar_key')) {
      context.handle(_avatarKeyMeta,
          avatarKey.isAcceptableOrUnknown(data['avatar_key']!, _avatarKeyMeta));
    }
    if (data.containsKey('xp')) {
      context.handle(_xpMeta, xp.isAcceptableOrUnknown(data['xp']!, _xpMeta));
    }
    if (data.containsKey('streak_days')) {
      context.handle(
          _streakDaysMeta,
          streakDays.isAcceptableOrUnknown(
              data['streak_days']!, _streakDaysMeta));
    }
    if (data.containsKey('last_active_at')) {
      context.handle(
          _lastActiveAtMeta,
          lastActiveAt.isAcceptableOrUnknown(
              data['last_active_at']!, _lastActiveAtMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppProfile(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      displayName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}display_name'])!,
      band: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}band'])!,
      avatarKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}avatar_key'])!,
      xp: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}xp'])!,
      streakDays: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}streak_days'])!,
      lastActiveAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_active_at']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $AppProfilesTable createAlias(String alias) {
    return $AppProfilesTable(attachedDatabase, alias);
  }
}

class AppProfile extends DataClass implements Insertable<AppProfile> {
  final String id;
  final String displayName;
  final String band;
  final String avatarKey;
  final int xp;
  final int streakDays;
  final DateTime? lastActiveAt;
  final DateTime createdAt;
  const AppProfile(
      {required this.id,
      required this.displayName,
      required this.band,
      required this.avatarKey,
      required this.xp,
      required this.streakDays,
      this.lastActiveAt,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['display_name'] = Variable<String>(displayName);
    map['band'] = Variable<String>(band);
    map['avatar_key'] = Variable<String>(avatarKey);
    map['xp'] = Variable<int>(xp);
    map['streak_days'] = Variable<int>(streakDays);
    if (!nullToAbsent || lastActiveAt != null) {
      map['last_active_at'] = Variable<DateTime>(lastActiveAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AppProfilesCompanion toCompanion(bool nullToAbsent) {
    return AppProfilesCompanion(
      id: Value(id),
      displayName: Value(displayName),
      band: Value(band),
      avatarKey: Value(avatarKey),
      xp: Value(xp),
      streakDays: Value(streakDays),
      lastActiveAt: lastActiveAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastActiveAt),
      createdAt: Value(createdAt),
    );
  }

  factory AppProfile.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppProfile(
      id: serializer.fromJson<String>(json['id']),
      displayName: serializer.fromJson<String>(json['displayName']),
      band: serializer.fromJson<String>(json['band']),
      avatarKey: serializer.fromJson<String>(json['avatarKey']),
      xp: serializer.fromJson<int>(json['xp']),
      streakDays: serializer.fromJson<int>(json['streakDays']),
      lastActiveAt: serializer.fromJson<DateTime?>(json['lastActiveAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'displayName': serializer.toJson<String>(displayName),
      'band': serializer.toJson<String>(band),
      'avatarKey': serializer.toJson<String>(avatarKey),
      'xp': serializer.toJson<int>(xp),
      'streakDays': serializer.toJson<int>(streakDays),
      'lastActiveAt': serializer.toJson<DateTime?>(lastActiveAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  AppProfile copyWith(
          {String? id,
          String? displayName,
          String? band,
          String? avatarKey,
          int? xp,
          int? streakDays,
          Value<DateTime?> lastActiveAt = const Value.absent(),
          DateTime? createdAt}) =>
      AppProfile(
        id: id ?? this.id,
        displayName: displayName ?? this.displayName,
        band: band ?? this.band,
        avatarKey: avatarKey ?? this.avatarKey,
        xp: xp ?? this.xp,
        streakDays: streakDays ?? this.streakDays,
        lastActiveAt:
            lastActiveAt.present ? lastActiveAt.value : this.lastActiveAt,
        createdAt: createdAt ?? this.createdAt,
      );
  AppProfile copyWithCompanion(AppProfilesCompanion data) {
    return AppProfile(
      id: data.id.present ? data.id.value : this.id,
      displayName:
          data.displayName.present ? data.displayName.value : this.displayName,
      band: data.band.present ? data.band.value : this.band,
      avatarKey: data.avatarKey.present ? data.avatarKey.value : this.avatarKey,
      xp: data.xp.present ? data.xp.value : this.xp,
      streakDays:
          data.streakDays.present ? data.streakDays.value : this.streakDays,
      lastActiveAt: data.lastActiveAt.present
          ? data.lastActiveAt.value
          : this.lastActiveAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppProfile(')
          ..write('id: $id, ')
          ..write('displayName: $displayName, ')
          ..write('band: $band, ')
          ..write('avatarKey: $avatarKey, ')
          ..write('xp: $xp, ')
          ..write('streakDays: $streakDays, ')
          ..write('lastActiveAt: $lastActiveAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, displayName, band, avatarKey, xp,
      streakDays, lastActiveAt, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppProfile &&
          other.id == this.id &&
          other.displayName == this.displayName &&
          other.band == this.band &&
          other.avatarKey == this.avatarKey &&
          other.xp == this.xp &&
          other.streakDays == this.streakDays &&
          other.lastActiveAt == this.lastActiveAt &&
          other.createdAt == this.createdAt);
}

class AppProfilesCompanion extends UpdateCompanion<AppProfile> {
  final Value<String> id;
  final Value<String> displayName;
  final Value<String> band;
  final Value<String> avatarKey;
  final Value<int> xp;
  final Value<int> streakDays;
  final Value<DateTime?> lastActiveAt;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const AppProfilesCompanion({
    this.id = const Value.absent(),
    this.displayName = const Value.absent(),
    this.band = const Value.absent(),
    this.avatarKey = const Value.absent(),
    this.xp = const Value.absent(),
    this.streakDays = const Value.absent(),
    this.lastActiveAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppProfilesCompanion.insert({
    required String id,
    required String displayName,
    required String band,
    this.avatarKey = const Value.absent(),
    this.xp = const Value.absent(),
    this.streakDays = const Value.absent(),
    this.lastActiveAt = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        displayName = Value(displayName),
        band = Value(band),
        createdAt = Value(createdAt);
  static Insertable<AppProfile> custom({
    Expression<String>? id,
    Expression<String>? displayName,
    Expression<String>? band,
    Expression<String>? avatarKey,
    Expression<int>? xp,
    Expression<int>? streakDays,
    Expression<DateTime>? lastActiveAt,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (displayName != null) 'display_name': displayName,
      if (band != null) 'band': band,
      if (avatarKey != null) 'avatar_key': avatarKey,
      if (xp != null) 'xp': xp,
      if (streakDays != null) 'streak_days': streakDays,
      if (lastActiveAt != null) 'last_active_at': lastActiveAt,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppProfilesCompanion copyWith(
      {Value<String>? id,
      Value<String>? displayName,
      Value<String>? band,
      Value<String>? avatarKey,
      Value<int>? xp,
      Value<int>? streakDays,
      Value<DateTime?>? lastActiveAt,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return AppProfilesCompanion(
      id: id ?? this.id,
      displayName: displayName ?? this.displayName,
      band: band ?? this.band,
      avatarKey: avatarKey ?? this.avatarKey,
      xp: xp ?? this.xp,
      streakDays: streakDays ?? this.streakDays,
      lastActiveAt: lastActiveAt ?? this.lastActiveAt,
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
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (band.present) {
      map['band'] = Variable<String>(band.value);
    }
    if (avatarKey.present) {
      map['avatar_key'] = Variable<String>(avatarKey.value);
    }
    if (xp.present) {
      map['xp'] = Variable<int>(xp.value);
    }
    if (streakDays.present) {
      map['streak_days'] = Variable<int>(streakDays.value);
    }
    if (lastActiveAt.present) {
      map['last_active_at'] = Variable<DateTime>(lastActiveAt.value);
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
    return (StringBuffer('AppProfilesCompanion(')
          ..write('id: $id, ')
          ..write('displayName: $displayName, ')
          ..write('band: $band, ')
          ..write('avatarKey: $avatarKey, ')
          ..write('xp: $xp, ')
          ..write('streakDays: $streakDays, ')
          ..write('lastActiveAt: $lastActiveAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NodeProgressTable extends NodeProgress
    with TableInfo<$NodeProgressTable, NodeProgressData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NodeProgressTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _profileIdMeta =
      const VerificationMeta('profileId');
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
      'profile_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nodeIdMeta = const VerificationMeta('nodeId');
  @override
  late final GeneratedColumn<String> nodeId = GeneratedColumn<String>(
      'node_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _masteryMeta =
      const VerificationMeta('mastery');
  @override
  late final GeneratedColumn<double> mastery = GeneratedColumn<double>(
      'mastery', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _attemptsMeta =
      const VerificationMeta('attempts');
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
      'attempts', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _correctMeta =
      const VerificationMeta('correct');
  @override
  late final GeneratedColumn<int> correct = GeneratedColumn<int>(
      'correct', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _recentResultsJsonMeta =
      const VerificationMeta('recentResultsJson');
  @override
  late final GeneratedColumn<String> recentResultsJson =
      GeneratedColumn<String>('recent_results_json', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('[]'));
  static const VerificationMeta _secondsSpentMeta =
      const VerificationMeta('secondsSpent');
  @override
  late final GeneratedColumn<int> secondsSpent = GeneratedColumn<int>(
      'seconds_spent', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('available'));
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        profileId,
        nodeId,
        mastery,
        attempts,
        correct,
        recentResultsJson,
        secondsSpent,
        status,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'node_progress';
  @override
  VerificationContext validateIntegrity(Insertable<NodeProgressData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('profile_id')) {
      context.handle(_profileIdMeta,
          profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta));
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('node_id')) {
      context.handle(_nodeIdMeta,
          nodeId.isAcceptableOrUnknown(data['node_id']!, _nodeIdMeta));
    } else if (isInserting) {
      context.missing(_nodeIdMeta);
    }
    if (data.containsKey('mastery')) {
      context.handle(_masteryMeta,
          mastery.isAcceptableOrUnknown(data['mastery']!, _masteryMeta));
    }
    if (data.containsKey('attempts')) {
      context.handle(_attemptsMeta,
          attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta));
    }
    if (data.containsKey('correct')) {
      context.handle(_correctMeta,
          correct.isAcceptableOrUnknown(data['correct']!, _correctMeta));
    }
    if (data.containsKey('recent_results_json')) {
      context.handle(
          _recentResultsJsonMeta,
          recentResultsJson.isAcceptableOrUnknown(
              data['recent_results_json']!, _recentResultsJsonMeta));
    }
    if (data.containsKey('seconds_spent')) {
      context.handle(
          _secondsSpentMeta,
          secondsSpent.isAcceptableOrUnknown(
              data['seconds_spent']!, _secondsSpentMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {profileId, nodeId};
  @override
  NodeProgressData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NodeProgressData(
      profileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}profile_id'])!,
      nodeId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}node_id'])!,
      mastery: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}mastery'])!,
      attempts: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}attempts'])!,
      correct: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}correct'])!,
      recentResultsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}recent_results_json'])!,
      secondsSpent: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}seconds_spent'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $NodeProgressTable createAlias(String alias) {
    return $NodeProgressTable(attachedDatabase, alias);
  }
}

class NodeProgressData extends DataClass
    implements Insertable<NodeProgressData> {
  final String profileId;
  final String nodeId;
  final double mastery;
  final int attempts;
  final int correct;
  final String recentResultsJson;
  final int secondsSpent;
  final String status;
  final DateTime updatedAt;
  const NodeProgressData(
      {required this.profileId,
      required this.nodeId,
      required this.mastery,
      required this.attempts,
      required this.correct,
      required this.recentResultsJson,
      required this.secondsSpent,
      required this.status,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['profile_id'] = Variable<String>(profileId);
    map['node_id'] = Variable<String>(nodeId);
    map['mastery'] = Variable<double>(mastery);
    map['attempts'] = Variable<int>(attempts);
    map['correct'] = Variable<int>(correct);
    map['recent_results_json'] = Variable<String>(recentResultsJson);
    map['seconds_spent'] = Variable<int>(secondsSpent);
    map['status'] = Variable<String>(status);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  NodeProgressCompanion toCompanion(bool nullToAbsent) {
    return NodeProgressCompanion(
      profileId: Value(profileId),
      nodeId: Value(nodeId),
      mastery: Value(mastery),
      attempts: Value(attempts),
      correct: Value(correct),
      recentResultsJson: Value(recentResultsJson),
      secondsSpent: Value(secondsSpent),
      status: Value(status),
      updatedAt: Value(updatedAt),
    );
  }

  factory NodeProgressData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NodeProgressData(
      profileId: serializer.fromJson<String>(json['profileId']),
      nodeId: serializer.fromJson<String>(json['nodeId']),
      mastery: serializer.fromJson<double>(json['mastery']),
      attempts: serializer.fromJson<int>(json['attempts']),
      correct: serializer.fromJson<int>(json['correct']),
      recentResultsJson: serializer.fromJson<String>(json['recentResultsJson']),
      secondsSpent: serializer.fromJson<int>(json['secondsSpent']),
      status: serializer.fromJson<String>(json['status']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'profileId': serializer.toJson<String>(profileId),
      'nodeId': serializer.toJson<String>(nodeId),
      'mastery': serializer.toJson<double>(mastery),
      'attempts': serializer.toJson<int>(attempts),
      'correct': serializer.toJson<int>(correct),
      'recentResultsJson': serializer.toJson<String>(recentResultsJson),
      'secondsSpent': serializer.toJson<int>(secondsSpent),
      'status': serializer.toJson<String>(status),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  NodeProgressData copyWith(
          {String? profileId,
          String? nodeId,
          double? mastery,
          int? attempts,
          int? correct,
          String? recentResultsJson,
          int? secondsSpent,
          String? status,
          DateTime? updatedAt}) =>
      NodeProgressData(
        profileId: profileId ?? this.profileId,
        nodeId: nodeId ?? this.nodeId,
        mastery: mastery ?? this.mastery,
        attempts: attempts ?? this.attempts,
        correct: correct ?? this.correct,
        recentResultsJson: recentResultsJson ?? this.recentResultsJson,
        secondsSpent: secondsSpent ?? this.secondsSpent,
        status: status ?? this.status,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  NodeProgressData copyWithCompanion(NodeProgressCompanion data) {
    return NodeProgressData(
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      nodeId: data.nodeId.present ? data.nodeId.value : this.nodeId,
      mastery: data.mastery.present ? data.mastery.value : this.mastery,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      correct: data.correct.present ? data.correct.value : this.correct,
      recentResultsJson: data.recentResultsJson.present
          ? data.recentResultsJson.value
          : this.recentResultsJson,
      secondsSpent: data.secondsSpent.present
          ? data.secondsSpent.value
          : this.secondsSpent,
      status: data.status.present ? data.status.value : this.status,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NodeProgressData(')
          ..write('profileId: $profileId, ')
          ..write('nodeId: $nodeId, ')
          ..write('mastery: $mastery, ')
          ..write('attempts: $attempts, ')
          ..write('correct: $correct, ')
          ..write('recentResultsJson: $recentResultsJson, ')
          ..write('secondsSpent: $secondsSpent, ')
          ..write('status: $status, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(profileId, nodeId, mastery, attempts, correct,
      recentResultsJson, secondsSpent, status, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NodeProgressData &&
          other.profileId == this.profileId &&
          other.nodeId == this.nodeId &&
          other.mastery == this.mastery &&
          other.attempts == this.attempts &&
          other.correct == this.correct &&
          other.recentResultsJson == this.recentResultsJson &&
          other.secondsSpent == this.secondsSpent &&
          other.status == this.status &&
          other.updatedAt == this.updatedAt);
}

class NodeProgressCompanion extends UpdateCompanion<NodeProgressData> {
  final Value<String> profileId;
  final Value<String> nodeId;
  final Value<double> mastery;
  final Value<int> attempts;
  final Value<int> correct;
  final Value<String> recentResultsJson;
  final Value<int> secondsSpent;
  final Value<String> status;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const NodeProgressCompanion({
    this.profileId = const Value.absent(),
    this.nodeId = const Value.absent(),
    this.mastery = const Value.absent(),
    this.attempts = const Value.absent(),
    this.correct = const Value.absent(),
    this.recentResultsJson = const Value.absent(),
    this.secondsSpent = const Value.absent(),
    this.status = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NodeProgressCompanion.insert({
    required String profileId,
    required String nodeId,
    this.mastery = const Value.absent(),
    this.attempts = const Value.absent(),
    this.correct = const Value.absent(),
    this.recentResultsJson = const Value.absent(),
    this.secondsSpent = const Value.absent(),
    this.status = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : profileId = Value(profileId),
        nodeId = Value(nodeId),
        updatedAt = Value(updatedAt);
  static Insertable<NodeProgressData> custom({
    Expression<String>? profileId,
    Expression<String>? nodeId,
    Expression<double>? mastery,
    Expression<int>? attempts,
    Expression<int>? correct,
    Expression<String>? recentResultsJson,
    Expression<int>? secondsSpent,
    Expression<String>? status,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (profileId != null) 'profile_id': profileId,
      if (nodeId != null) 'node_id': nodeId,
      if (mastery != null) 'mastery': mastery,
      if (attempts != null) 'attempts': attempts,
      if (correct != null) 'correct': correct,
      if (recentResultsJson != null) 'recent_results_json': recentResultsJson,
      if (secondsSpent != null) 'seconds_spent': secondsSpent,
      if (status != null) 'status': status,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NodeProgressCompanion copyWith(
      {Value<String>? profileId,
      Value<String>? nodeId,
      Value<double>? mastery,
      Value<int>? attempts,
      Value<int>? correct,
      Value<String>? recentResultsJson,
      Value<int>? secondsSpent,
      Value<String>? status,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return NodeProgressCompanion(
      profileId: profileId ?? this.profileId,
      nodeId: nodeId ?? this.nodeId,
      mastery: mastery ?? this.mastery,
      attempts: attempts ?? this.attempts,
      correct: correct ?? this.correct,
      recentResultsJson: recentResultsJson ?? this.recentResultsJson,
      secondsSpent: secondsSpent ?? this.secondsSpent,
      status: status ?? this.status,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (nodeId.present) {
      map['node_id'] = Variable<String>(nodeId.value);
    }
    if (mastery.present) {
      map['mastery'] = Variable<double>(mastery.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (correct.present) {
      map['correct'] = Variable<int>(correct.value);
    }
    if (recentResultsJson.present) {
      map['recent_results_json'] = Variable<String>(recentResultsJson.value);
    }
    if (secondsSpent.present) {
      map['seconds_spent'] = Variable<int>(secondsSpent.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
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
    return (StringBuffer('NodeProgressCompanion(')
          ..write('profileId: $profileId, ')
          ..write('nodeId: $nodeId, ')
          ..write('mastery: $mastery, ')
          ..write('attempts: $attempts, ')
          ..write('correct: $correct, ')
          ..write('recentResultsJson: $recentResultsJson, ')
          ..write('secondsSpent: $secondsSpent, ')
          ..write('status: $status, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SessionLogsTable extends SessionLogs
    with TableInfo<$SessionLogsTable, SessionLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _profileIdMeta =
      const VerificationMeta('profileId');
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
      'profile_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nodeIdMeta = const VerificationMeta('nodeId');
  @override
  late final GeneratedColumn<String> nodeId = GeneratedColumn<String>(
      'node_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _secondsSpentMeta =
      const VerificationMeta('secondsSpent');
  @override
  late final GeneratedColumn<int> secondsSpent = GeneratedColumn<int>(
      'seconds_spent', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _sessionAccuracyMeta =
      const VerificationMeta('sessionAccuracy');
  @override
  late final GeneratedColumn<double> sessionAccuracy = GeneratedColumn<double>(
      'session_accuracy', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _actionMeta = const VerificationMeta('action');
  @override
  late final GeneratedColumn<String> action = GeneratedColumn<String>(
      'action', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _xpEarnedMeta =
      const VerificationMeta('xpEarned');
  @override
  late final GeneratedColumn<int> xpEarned = GeneratedColumn<int>(
      'xp_earned', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _completedAtMeta =
      const VerificationMeta('completedAt');
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
      'completed_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        profileId,
        nodeId,
        secondsSpent,
        sessionAccuracy,
        action,
        xpEarned,
        completedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'session_logs';
  @override
  VerificationContext validateIntegrity(Insertable<SessionLog> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('profile_id')) {
      context.handle(_profileIdMeta,
          profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta));
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('node_id')) {
      context.handle(_nodeIdMeta,
          nodeId.isAcceptableOrUnknown(data['node_id']!, _nodeIdMeta));
    } else if (isInserting) {
      context.missing(_nodeIdMeta);
    }
    if (data.containsKey('seconds_spent')) {
      context.handle(
          _secondsSpentMeta,
          secondsSpent.isAcceptableOrUnknown(
              data['seconds_spent']!, _secondsSpentMeta));
    } else if (isInserting) {
      context.missing(_secondsSpentMeta);
    }
    if (data.containsKey('session_accuracy')) {
      context.handle(
          _sessionAccuracyMeta,
          sessionAccuracy.isAcceptableOrUnknown(
              data['session_accuracy']!, _sessionAccuracyMeta));
    } else if (isInserting) {
      context.missing(_sessionAccuracyMeta);
    }
    if (data.containsKey('action')) {
      context.handle(_actionMeta,
          action.isAcceptableOrUnknown(data['action']!, _actionMeta));
    } else if (isInserting) {
      context.missing(_actionMeta);
    }
    if (data.containsKey('xp_earned')) {
      context.handle(_xpEarnedMeta,
          xpEarned.isAcceptableOrUnknown(data['xp_earned']!, _xpEarnedMeta));
    }
    if (data.containsKey('completed_at')) {
      context.handle(
          _completedAtMeta,
          completedAt.isAcceptableOrUnknown(
              data['completed_at']!, _completedAtMeta));
    } else if (isInserting) {
      context.missing(_completedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SessionLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SessionLog(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      profileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}profile_id'])!,
      nodeId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}node_id'])!,
      secondsSpent: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}seconds_spent'])!,
      sessionAccuracy: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}session_accuracy'])!,
      action: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}action'])!,
      xpEarned: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}xp_earned'])!,
      completedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}completed_at'])!,
    );
  }

  @override
  $SessionLogsTable createAlias(String alias) {
    return $SessionLogsTable(attachedDatabase, alias);
  }
}

class SessionLog extends DataClass implements Insertable<SessionLog> {
  final int id;
  final String profileId;
  final String nodeId;
  final int secondsSpent;
  final double sessionAccuracy;
  final String action;
  final int xpEarned;
  final DateTime completedAt;
  const SessionLog(
      {required this.id,
      required this.profileId,
      required this.nodeId,
      required this.secondsSpent,
      required this.sessionAccuracy,
      required this.action,
      required this.xpEarned,
      required this.completedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['node_id'] = Variable<String>(nodeId);
    map['seconds_spent'] = Variable<int>(secondsSpent);
    map['session_accuracy'] = Variable<double>(sessionAccuracy);
    map['action'] = Variable<String>(action);
    map['xp_earned'] = Variable<int>(xpEarned);
    map['completed_at'] = Variable<DateTime>(completedAt);
    return map;
  }

  SessionLogsCompanion toCompanion(bool nullToAbsent) {
    return SessionLogsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      nodeId: Value(nodeId),
      secondsSpent: Value(secondsSpent),
      sessionAccuracy: Value(sessionAccuracy),
      action: Value(action),
      xpEarned: Value(xpEarned),
      completedAt: Value(completedAt),
    );
  }

  factory SessionLog.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SessionLog(
      id: serializer.fromJson<int>(json['id']),
      profileId: serializer.fromJson<String>(json['profileId']),
      nodeId: serializer.fromJson<String>(json['nodeId']),
      secondsSpent: serializer.fromJson<int>(json['secondsSpent']),
      sessionAccuracy: serializer.fromJson<double>(json['sessionAccuracy']),
      action: serializer.fromJson<String>(json['action']),
      xpEarned: serializer.fromJson<int>(json['xpEarned']),
      completedAt: serializer.fromJson<DateTime>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'profileId': serializer.toJson<String>(profileId),
      'nodeId': serializer.toJson<String>(nodeId),
      'secondsSpent': serializer.toJson<int>(secondsSpent),
      'sessionAccuracy': serializer.toJson<double>(sessionAccuracy),
      'action': serializer.toJson<String>(action),
      'xpEarned': serializer.toJson<int>(xpEarned),
      'completedAt': serializer.toJson<DateTime>(completedAt),
    };
  }

  SessionLog copyWith(
          {int? id,
          String? profileId,
          String? nodeId,
          int? secondsSpent,
          double? sessionAccuracy,
          String? action,
          int? xpEarned,
          DateTime? completedAt}) =>
      SessionLog(
        id: id ?? this.id,
        profileId: profileId ?? this.profileId,
        nodeId: nodeId ?? this.nodeId,
        secondsSpent: secondsSpent ?? this.secondsSpent,
        sessionAccuracy: sessionAccuracy ?? this.sessionAccuracy,
        action: action ?? this.action,
        xpEarned: xpEarned ?? this.xpEarned,
        completedAt: completedAt ?? this.completedAt,
      );
  SessionLog copyWithCompanion(SessionLogsCompanion data) {
    return SessionLog(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      nodeId: data.nodeId.present ? data.nodeId.value : this.nodeId,
      secondsSpent: data.secondsSpent.present
          ? data.secondsSpent.value
          : this.secondsSpent,
      sessionAccuracy: data.sessionAccuracy.present
          ? data.sessionAccuracy.value
          : this.sessionAccuracy,
      action: data.action.present ? data.action.value : this.action,
      xpEarned: data.xpEarned.present ? data.xpEarned.value : this.xpEarned,
      completedAt:
          data.completedAt.present ? data.completedAt.value : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SessionLog(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('nodeId: $nodeId, ')
          ..write('secondsSpent: $secondsSpent, ')
          ..write('sessionAccuracy: $sessionAccuracy, ')
          ..write('action: $action, ')
          ..write('xpEarned: $xpEarned, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, profileId, nodeId, secondsSpent,
      sessionAccuracy, action, xpEarned, completedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionLog &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.nodeId == this.nodeId &&
          other.secondsSpent == this.secondsSpent &&
          other.sessionAccuracy == this.sessionAccuracy &&
          other.action == this.action &&
          other.xpEarned == this.xpEarned &&
          other.completedAt == this.completedAt);
}

class SessionLogsCompanion extends UpdateCompanion<SessionLog> {
  final Value<int> id;
  final Value<String> profileId;
  final Value<String> nodeId;
  final Value<int> secondsSpent;
  final Value<double> sessionAccuracy;
  final Value<String> action;
  final Value<int> xpEarned;
  final Value<DateTime> completedAt;
  const SessionLogsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.nodeId = const Value.absent(),
    this.secondsSpent = const Value.absent(),
    this.sessionAccuracy = const Value.absent(),
    this.action = const Value.absent(),
    this.xpEarned = const Value.absent(),
    this.completedAt = const Value.absent(),
  });
  SessionLogsCompanion.insert({
    this.id = const Value.absent(),
    required String profileId,
    required String nodeId,
    required int secondsSpent,
    required double sessionAccuracy,
    required String action,
    this.xpEarned = const Value.absent(),
    required DateTime completedAt,
  })  : profileId = Value(profileId),
        nodeId = Value(nodeId),
        secondsSpent = Value(secondsSpent),
        sessionAccuracy = Value(sessionAccuracy),
        action = Value(action),
        completedAt = Value(completedAt);
  static Insertable<SessionLog> custom({
    Expression<int>? id,
    Expression<String>? profileId,
    Expression<String>? nodeId,
    Expression<int>? secondsSpent,
    Expression<double>? sessionAccuracy,
    Expression<String>? action,
    Expression<int>? xpEarned,
    Expression<DateTime>? completedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (nodeId != null) 'node_id': nodeId,
      if (secondsSpent != null) 'seconds_spent': secondsSpent,
      if (sessionAccuracy != null) 'session_accuracy': sessionAccuracy,
      if (action != null) 'action': action,
      if (xpEarned != null) 'xp_earned': xpEarned,
      if (completedAt != null) 'completed_at': completedAt,
    });
  }

  SessionLogsCompanion copyWith(
      {Value<int>? id,
      Value<String>? profileId,
      Value<String>? nodeId,
      Value<int>? secondsSpent,
      Value<double>? sessionAccuracy,
      Value<String>? action,
      Value<int>? xpEarned,
      Value<DateTime>? completedAt}) {
    return SessionLogsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      nodeId: nodeId ?? this.nodeId,
      secondsSpent: secondsSpent ?? this.secondsSpent,
      sessionAccuracy: sessionAccuracy ?? this.sessionAccuracy,
      action: action ?? this.action,
      xpEarned: xpEarned ?? this.xpEarned,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (nodeId.present) {
      map['node_id'] = Variable<String>(nodeId.value);
    }
    if (secondsSpent.present) {
      map['seconds_spent'] = Variable<int>(secondsSpent.value);
    }
    if (sessionAccuracy.present) {
      map['session_accuracy'] = Variable<double>(sessionAccuracy.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (xpEarned.present) {
      map['xp_earned'] = Variable<int>(xpEarned.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionLogsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('nodeId: $nodeId, ')
          ..write('secondsSpent: $secondsSpent, ')
          ..write('sessionAccuracy: $sessionAccuracy, ')
          ..write('action: $action, ')
          ..write('xpEarned: $xpEarned, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }
}

class $SyncOutboxTable extends SyncOutbox
    with TableInfo<$SyncOutboxTable, SyncOutboxData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncOutboxTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _payloadJsonMeta =
      const VerificationMeta('payloadJson');
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
      'payload_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _syncedMeta = const VerificationMeta('synced');
  @override
  late final GeneratedColumn<bool> synced = GeneratedColumn<bool>(
      'synced', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("synced" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [id, payloadJson, createdAt, synced];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_outbox';
  @override
  VerificationContext validateIntegrity(Insertable<SyncOutboxData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('payload_json')) {
      context.handle(
          _payloadJsonMeta,
          payloadJson.isAcceptableOrUnknown(
              data['payload_json']!, _payloadJsonMeta));
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('synced')) {
      context.handle(_syncedMeta,
          synced.isAcceptableOrUnknown(data['synced']!, _syncedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncOutboxData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncOutboxData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      payloadJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload_json'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      synced: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}synced'])!,
    );
  }

  @override
  $SyncOutboxTable createAlias(String alias) {
    return $SyncOutboxTable(attachedDatabase, alias);
  }
}

class SyncOutboxData extends DataClass implements Insertable<SyncOutboxData> {
  final int id;
  final String payloadJson;
  final DateTime createdAt;
  final bool synced;
  const SyncOutboxData(
      {required this.id,
      required this.payloadJson,
      required this.createdAt,
      required this.synced});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['payload_json'] = Variable<String>(payloadJson);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['synced'] = Variable<bool>(synced);
    return map;
  }

  SyncOutboxCompanion toCompanion(bool nullToAbsent) {
    return SyncOutboxCompanion(
      id: Value(id),
      payloadJson: Value(payloadJson),
      createdAt: Value(createdAt),
      synced: Value(synced),
    );
  }

  factory SyncOutboxData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncOutboxData(
      id: serializer.fromJson<int>(json['id']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      synced: serializer.fromJson<bool>(json['synced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'synced': serializer.toJson<bool>(synced),
    };
  }

  SyncOutboxData copyWith(
          {int? id, String? payloadJson, DateTime? createdAt, bool? synced}) =>
      SyncOutboxData(
        id: id ?? this.id,
        payloadJson: payloadJson ?? this.payloadJson,
        createdAt: createdAt ?? this.createdAt,
        synced: synced ?? this.synced,
      );
  SyncOutboxData copyWithCompanion(SyncOutboxCompanion data) {
    return SyncOutboxData(
      id: data.id.present ? data.id.value : this.id,
      payloadJson:
          data.payloadJson.present ? data.payloadJson.value : this.payloadJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      synced: data.synced.present ? data.synced.value : this.synced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncOutboxData(')
          ..write('id: $id, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('synced: $synced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, payloadJson, createdAt, synced);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncOutboxData &&
          other.id == this.id &&
          other.payloadJson == this.payloadJson &&
          other.createdAt == this.createdAt &&
          other.synced == this.synced);
}

class SyncOutboxCompanion extends UpdateCompanion<SyncOutboxData> {
  final Value<int> id;
  final Value<String> payloadJson;
  final Value<DateTime> createdAt;
  final Value<bool> synced;
  const SyncOutboxCompanion({
    this.id = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.synced = const Value.absent(),
  });
  SyncOutboxCompanion.insert({
    this.id = const Value.absent(),
    required String payloadJson,
    required DateTime createdAt,
    this.synced = const Value.absent(),
  })  : payloadJson = Value(payloadJson),
        createdAt = Value(createdAt);
  static Insertable<SyncOutboxData> custom({
    Expression<int>? id,
    Expression<String>? payloadJson,
    Expression<DateTime>? createdAt,
    Expression<bool>? synced,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (createdAt != null) 'created_at': createdAt,
      if (synced != null) 'synced': synced,
    });
  }

  SyncOutboxCompanion copyWith(
      {Value<int>? id,
      Value<String>? payloadJson,
      Value<DateTime>? createdAt,
      Value<bool>? synced}) {
    return SyncOutboxCompanion(
      id: id ?? this.id,
      payloadJson: payloadJson ?? this.payloadJson,
      createdAt: createdAt ?? this.createdAt,
      synced: synced ?? this.synced,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (synced.present) {
      map['synced'] = Variable<bool>(synced.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncOutboxCompanion(')
          ..write('id: $id, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('synced: $synced')
          ..write(')'))
        .toString();
  }
}

class $AppMetaTable extends AppMeta with TableInfo<$AppMetaTable, AppMetaData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppMetaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
      'key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
      'value', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_meta';
  @override
  VerificationContext validateIntegrity(Insertable<AppMetaData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
          _keyMeta, key.isAcceptableOrUnknown(data['key']!, _keyMeta));
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
          _valueMeta, value.isAcceptableOrUnknown(data['value']!, _valueMeta));
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppMetaData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppMetaData(
      key: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}key'])!,
      value: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}value'])!,
    );
  }

  @override
  $AppMetaTable createAlias(String alias) {
    return $AppMetaTable(attachedDatabase, alias);
  }
}

class AppMetaData extends DataClass implements Insertable<AppMetaData> {
  final String key;
  final String value;
  const AppMetaData({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  AppMetaCompanion toCompanion(bool nullToAbsent) {
    return AppMetaCompanion(
      key: Value(key),
      value: Value(value),
    );
  }

  factory AppMetaData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppMetaData(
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

  AppMetaData copyWith({String? key, String? value}) => AppMetaData(
        key: key ?? this.key,
        value: value ?? this.value,
      );
  AppMetaData copyWithCompanion(AppMetaCompanion data) {
    return AppMetaData(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppMetaData(')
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
      (other is AppMetaData &&
          other.key == this.key &&
          other.value == this.value);
}

class AppMetaCompanion extends UpdateCompanion<AppMetaData> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const AppMetaCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppMetaCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  })  : key = Value(key),
        value = Value(value);
  static Insertable<AppMetaData> custom({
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

  AppMetaCompanion copyWith(
      {Value<String>? key, Value<String>? value, Value<int>? rowid}) {
    return AppMetaCompanion(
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
    return (StringBuffer('AppMetaCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AppProfilesTable appProfiles = $AppProfilesTable(this);
  late final $NodeProgressTable nodeProgress = $NodeProgressTable(this);
  late final $SessionLogsTable sessionLogs = $SessionLogsTable(this);
  late final $SyncOutboxTable syncOutbox = $SyncOutboxTable(this);
  late final $AppMetaTable appMeta = $AppMetaTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [appProfiles, nodeProgress, sessionLogs, syncOutbox, appMeta];
}

typedef $$AppProfilesTableCreateCompanionBuilder = AppProfilesCompanion
    Function({
  required String id,
  required String displayName,
  required String band,
  Value<String> avatarKey,
  Value<int> xp,
  Value<int> streakDays,
  Value<DateTime?> lastActiveAt,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$AppProfilesTableUpdateCompanionBuilder = AppProfilesCompanion
    Function({
  Value<String> id,
  Value<String> displayName,
  Value<String> band,
  Value<String> avatarKey,
  Value<int> xp,
  Value<int> streakDays,
  Value<DateTime?> lastActiveAt,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$AppProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $AppProfilesTable> {
  $$AppProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get band => $composableBuilder(
      column: $table.band, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get avatarKey => $composableBuilder(
      column: $table.avatarKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get xp => $composableBuilder(
      column: $table.xp, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get streakDays => $composableBuilder(
      column: $table.streakDays, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastActiveAt => $composableBuilder(
      column: $table.lastActiveAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$AppProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $AppProfilesTable> {
  $$AppProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get band => $composableBuilder(
      column: $table.band, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get avatarKey => $composableBuilder(
      column: $table.avatarKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get xp => $composableBuilder(
      column: $table.xp, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get streakDays => $composableBuilder(
      column: $table.streakDays, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastActiveAt => $composableBuilder(
      column: $table.lastActiveAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$AppProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppProfilesTable> {
  $$AppProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => column);

  GeneratedColumn<String> get band =>
      $composableBuilder(column: $table.band, builder: (column) => column);

  GeneratedColumn<String> get avatarKey =>
      $composableBuilder(column: $table.avatarKey, builder: (column) => column);

  GeneratedColumn<int> get xp =>
      $composableBuilder(column: $table.xp, builder: (column) => column);

  GeneratedColumn<int> get streakDays => $composableBuilder(
      column: $table.streakDays, builder: (column) => column);

  GeneratedColumn<DateTime> get lastActiveAt => $composableBuilder(
      column: $table.lastActiveAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$AppProfilesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AppProfilesTable,
    AppProfile,
    $$AppProfilesTableFilterComposer,
    $$AppProfilesTableOrderingComposer,
    $$AppProfilesTableAnnotationComposer,
    $$AppProfilesTableCreateCompanionBuilder,
    $$AppProfilesTableUpdateCompanionBuilder,
    (AppProfile, BaseReferences<_$AppDatabase, $AppProfilesTable, AppProfile>),
    AppProfile,
    PrefetchHooks Function()> {
  $$AppProfilesTableTableManager(_$AppDatabase db, $AppProfilesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> displayName = const Value.absent(),
            Value<String> band = const Value.absent(),
            Value<String> avatarKey = const Value.absent(),
            Value<int> xp = const Value.absent(),
            Value<int> streakDays = const Value.absent(),
            Value<DateTime?> lastActiveAt = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AppProfilesCompanion(
            id: id,
            displayName: displayName,
            band: band,
            avatarKey: avatarKey,
            xp: xp,
            streakDays: streakDays,
            lastActiveAt: lastActiveAt,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String displayName,
            required String band,
            Value<String> avatarKey = const Value.absent(),
            Value<int> xp = const Value.absent(),
            Value<int> streakDays = const Value.absent(),
            Value<DateTime?> lastActiveAt = const Value.absent(),
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              AppProfilesCompanion.insert(
            id: id,
            displayName: displayName,
            band: band,
            avatarKey: avatarKey,
            xp: xp,
            streakDays: streakDays,
            lastActiveAt: lastActiveAt,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AppProfilesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AppProfilesTable,
    AppProfile,
    $$AppProfilesTableFilterComposer,
    $$AppProfilesTableOrderingComposer,
    $$AppProfilesTableAnnotationComposer,
    $$AppProfilesTableCreateCompanionBuilder,
    $$AppProfilesTableUpdateCompanionBuilder,
    (AppProfile, BaseReferences<_$AppDatabase, $AppProfilesTable, AppProfile>),
    AppProfile,
    PrefetchHooks Function()>;
typedef $$NodeProgressTableCreateCompanionBuilder = NodeProgressCompanion
    Function({
  required String profileId,
  required String nodeId,
  Value<double> mastery,
  Value<int> attempts,
  Value<int> correct,
  Value<String> recentResultsJson,
  Value<int> secondsSpent,
  Value<String> status,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$NodeProgressTableUpdateCompanionBuilder = NodeProgressCompanion
    Function({
  Value<String> profileId,
  Value<String> nodeId,
  Value<double> mastery,
  Value<int> attempts,
  Value<int> correct,
  Value<String> recentResultsJson,
  Value<int> secondsSpent,
  Value<String> status,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$NodeProgressTableFilterComposer
    extends Composer<_$AppDatabase, $NodeProgressTable> {
  $$NodeProgressTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get profileId => $composableBuilder(
      column: $table.profileId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nodeId => $composableBuilder(
      column: $table.nodeId, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get mastery => $composableBuilder(
      column: $table.mastery, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get attempts => $composableBuilder(
      column: $table.attempts, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get correct => $composableBuilder(
      column: $table.correct, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get recentResultsJson => $composableBuilder(
      column: $table.recentResultsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get secondsSpent => $composableBuilder(
      column: $table.secondsSpent, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$NodeProgressTableOrderingComposer
    extends Composer<_$AppDatabase, $NodeProgressTable> {
  $$NodeProgressTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get profileId => $composableBuilder(
      column: $table.profileId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nodeId => $composableBuilder(
      column: $table.nodeId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get mastery => $composableBuilder(
      column: $table.mastery, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get attempts => $composableBuilder(
      column: $table.attempts, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get correct => $composableBuilder(
      column: $table.correct, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get recentResultsJson => $composableBuilder(
      column: $table.recentResultsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get secondsSpent => $composableBuilder(
      column: $table.secondsSpent,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$NodeProgressTableAnnotationComposer
    extends Composer<_$AppDatabase, $NodeProgressTable> {
  $$NodeProgressTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);

  GeneratedColumn<String> get nodeId =>
      $composableBuilder(column: $table.nodeId, builder: (column) => column);

  GeneratedColumn<double> get mastery =>
      $composableBuilder(column: $table.mastery, builder: (column) => column);

  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<int> get correct =>
      $composableBuilder(column: $table.correct, builder: (column) => column);

  GeneratedColumn<String> get recentResultsJson => $composableBuilder(
      column: $table.recentResultsJson, builder: (column) => column);

  GeneratedColumn<int> get secondsSpent => $composableBuilder(
      column: $table.secondsSpent, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$NodeProgressTableTableManager extends RootTableManager<
    _$AppDatabase,
    $NodeProgressTable,
    NodeProgressData,
    $$NodeProgressTableFilterComposer,
    $$NodeProgressTableOrderingComposer,
    $$NodeProgressTableAnnotationComposer,
    $$NodeProgressTableCreateCompanionBuilder,
    $$NodeProgressTableUpdateCompanionBuilder,
    (
      NodeProgressData,
      BaseReferences<_$AppDatabase, $NodeProgressTable, NodeProgressData>
    ),
    NodeProgressData,
    PrefetchHooks Function()> {
  $$NodeProgressTableTableManager(_$AppDatabase db, $NodeProgressTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NodeProgressTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NodeProgressTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NodeProgressTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> profileId = const Value.absent(),
            Value<String> nodeId = const Value.absent(),
            Value<double> mastery = const Value.absent(),
            Value<int> attempts = const Value.absent(),
            Value<int> correct = const Value.absent(),
            Value<String> recentResultsJson = const Value.absent(),
            Value<int> secondsSpent = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              NodeProgressCompanion(
            profileId: profileId,
            nodeId: nodeId,
            mastery: mastery,
            attempts: attempts,
            correct: correct,
            recentResultsJson: recentResultsJson,
            secondsSpent: secondsSpent,
            status: status,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String profileId,
            required String nodeId,
            Value<double> mastery = const Value.absent(),
            Value<int> attempts = const Value.absent(),
            Value<int> correct = const Value.absent(),
            Value<String> recentResultsJson = const Value.absent(),
            Value<int> secondsSpent = const Value.absent(),
            Value<String> status = const Value.absent(),
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              NodeProgressCompanion.insert(
            profileId: profileId,
            nodeId: nodeId,
            mastery: mastery,
            attempts: attempts,
            correct: correct,
            recentResultsJson: recentResultsJson,
            secondsSpent: secondsSpent,
            status: status,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$NodeProgressTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $NodeProgressTable,
    NodeProgressData,
    $$NodeProgressTableFilterComposer,
    $$NodeProgressTableOrderingComposer,
    $$NodeProgressTableAnnotationComposer,
    $$NodeProgressTableCreateCompanionBuilder,
    $$NodeProgressTableUpdateCompanionBuilder,
    (
      NodeProgressData,
      BaseReferences<_$AppDatabase, $NodeProgressTable, NodeProgressData>
    ),
    NodeProgressData,
    PrefetchHooks Function()>;
typedef $$SessionLogsTableCreateCompanionBuilder = SessionLogsCompanion
    Function({
  Value<int> id,
  required String profileId,
  required String nodeId,
  required int secondsSpent,
  required double sessionAccuracy,
  required String action,
  Value<int> xpEarned,
  required DateTime completedAt,
});
typedef $$SessionLogsTableUpdateCompanionBuilder = SessionLogsCompanion
    Function({
  Value<int> id,
  Value<String> profileId,
  Value<String> nodeId,
  Value<int> secondsSpent,
  Value<double> sessionAccuracy,
  Value<String> action,
  Value<int> xpEarned,
  Value<DateTime> completedAt,
});

class $$SessionLogsTableFilterComposer
    extends Composer<_$AppDatabase, $SessionLogsTable> {
  $$SessionLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get profileId => $composableBuilder(
      column: $table.profileId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nodeId => $composableBuilder(
      column: $table.nodeId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get secondsSpent => $composableBuilder(
      column: $table.secondsSpent, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get sessionAccuracy => $composableBuilder(
      column: $table.sessionAccuracy,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get action => $composableBuilder(
      column: $table.action, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get xpEarned => $composableBuilder(
      column: $table.xpEarned, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => ColumnFilters(column));
}

class $$SessionLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $SessionLogsTable> {
  $$SessionLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get profileId => $composableBuilder(
      column: $table.profileId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nodeId => $composableBuilder(
      column: $table.nodeId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get secondsSpent => $composableBuilder(
      column: $table.secondsSpent,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get sessionAccuracy => $composableBuilder(
      column: $table.sessionAccuracy,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get action => $composableBuilder(
      column: $table.action, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get xpEarned => $composableBuilder(
      column: $table.xpEarned, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => ColumnOrderings(column));
}

class $$SessionLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SessionLogsTable> {
  $$SessionLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);

  GeneratedColumn<String> get nodeId =>
      $composableBuilder(column: $table.nodeId, builder: (column) => column);

  GeneratedColumn<int> get secondsSpent => $composableBuilder(
      column: $table.secondsSpent, builder: (column) => column);

  GeneratedColumn<double> get sessionAccuracy => $composableBuilder(
      column: $table.sessionAccuracy, builder: (column) => column);

  GeneratedColumn<String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<int> get xpEarned =>
      $composableBuilder(column: $table.xpEarned, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => column);
}

class $$SessionLogsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SessionLogsTable,
    SessionLog,
    $$SessionLogsTableFilterComposer,
    $$SessionLogsTableOrderingComposer,
    $$SessionLogsTableAnnotationComposer,
    $$SessionLogsTableCreateCompanionBuilder,
    $$SessionLogsTableUpdateCompanionBuilder,
    (SessionLog, BaseReferences<_$AppDatabase, $SessionLogsTable, SessionLog>),
    SessionLog,
    PrefetchHooks Function()> {
  $$SessionLogsTableTableManager(_$AppDatabase db, $SessionLogsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> profileId = const Value.absent(),
            Value<String> nodeId = const Value.absent(),
            Value<int> secondsSpent = const Value.absent(),
            Value<double> sessionAccuracy = const Value.absent(),
            Value<String> action = const Value.absent(),
            Value<int> xpEarned = const Value.absent(),
            Value<DateTime> completedAt = const Value.absent(),
          }) =>
              SessionLogsCompanion(
            id: id,
            profileId: profileId,
            nodeId: nodeId,
            secondsSpent: secondsSpent,
            sessionAccuracy: sessionAccuracy,
            action: action,
            xpEarned: xpEarned,
            completedAt: completedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String profileId,
            required String nodeId,
            required int secondsSpent,
            required double sessionAccuracy,
            required String action,
            Value<int> xpEarned = const Value.absent(),
            required DateTime completedAt,
          }) =>
              SessionLogsCompanion.insert(
            id: id,
            profileId: profileId,
            nodeId: nodeId,
            secondsSpent: secondsSpent,
            sessionAccuracy: sessionAccuracy,
            action: action,
            xpEarned: xpEarned,
            completedAt: completedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SessionLogsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SessionLogsTable,
    SessionLog,
    $$SessionLogsTableFilterComposer,
    $$SessionLogsTableOrderingComposer,
    $$SessionLogsTableAnnotationComposer,
    $$SessionLogsTableCreateCompanionBuilder,
    $$SessionLogsTableUpdateCompanionBuilder,
    (SessionLog, BaseReferences<_$AppDatabase, $SessionLogsTable, SessionLog>),
    SessionLog,
    PrefetchHooks Function()>;
typedef $$SyncOutboxTableCreateCompanionBuilder = SyncOutboxCompanion Function({
  Value<int> id,
  required String payloadJson,
  required DateTime createdAt,
  Value<bool> synced,
});
typedef $$SyncOutboxTableUpdateCompanionBuilder = SyncOutboxCompanion Function({
  Value<int> id,
  Value<String> payloadJson,
  Value<DateTime> createdAt,
  Value<bool> synced,
});

class $$SyncOutboxTableFilterComposer
    extends Composer<_$AppDatabase, $SyncOutboxTable> {
  $$SyncOutboxTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get synced => $composableBuilder(
      column: $table.synced, builder: (column) => ColumnFilters(column));
}

class $$SyncOutboxTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncOutboxTable> {
  $$SyncOutboxTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get synced => $composableBuilder(
      column: $table.synced, builder: (column) => ColumnOrderings(column));
}

class $$SyncOutboxTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncOutboxTable> {
  $$SyncOutboxTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<bool> get synced =>
      $composableBuilder(column: $table.synced, builder: (column) => column);
}

class $$SyncOutboxTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SyncOutboxTable,
    SyncOutboxData,
    $$SyncOutboxTableFilterComposer,
    $$SyncOutboxTableOrderingComposer,
    $$SyncOutboxTableAnnotationComposer,
    $$SyncOutboxTableCreateCompanionBuilder,
    $$SyncOutboxTableUpdateCompanionBuilder,
    (
      SyncOutboxData,
      BaseReferences<_$AppDatabase, $SyncOutboxTable, SyncOutboxData>
    ),
    SyncOutboxData,
    PrefetchHooks Function()> {
  $$SyncOutboxTableTableManager(_$AppDatabase db, $SyncOutboxTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncOutboxTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncOutboxTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncOutboxTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> payloadJson = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<bool> synced = const Value.absent(),
          }) =>
              SyncOutboxCompanion(
            id: id,
            payloadJson: payloadJson,
            createdAt: createdAt,
            synced: synced,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String payloadJson,
            required DateTime createdAt,
            Value<bool> synced = const Value.absent(),
          }) =>
              SyncOutboxCompanion.insert(
            id: id,
            payloadJson: payloadJson,
            createdAt: createdAt,
            synced: synced,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SyncOutboxTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SyncOutboxTable,
    SyncOutboxData,
    $$SyncOutboxTableFilterComposer,
    $$SyncOutboxTableOrderingComposer,
    $$SyncOutboxTableAnnotationComposer,
    $$SyncOutboxTableCreateCompanionBuilder,
    $$SyncOutboxTableUpdateCompanionBuilder,
    (
      SyncOutboxData,
      BaseReferences<_$AppDatabase, $SyncOutboxTable, SyncOutboxData>
    ),
    SyncOutboxData,
    PrefetchHooks Function()>;
typedef $$AppMetaTableCreateCompanionBuilder = AppMetaCompanion Function({
  required String key,
  required String value,
  Value<int> rowid,
});
typedef $$AppMetaTableUpdateCompanionBuilder = AppMetaCompanion Function({
  Value<String> key,
  Value<String> value,
  Value<int> rowid,
});

class $$AppMetaTableFilterComposer
    extends Composer<_$AppDatabase, $AppMetaTable> {
  $$AppMetaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnFilters(column));
}

class $$AppMetaTableOrderingComposer
    extends Composer<_$AppDatabase, $AppMetaTable> {
  $$AppMetaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnOrderings(column));
}

class $$AppMetaTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppMetaTable> {
  $$AppMetaTableAnnotationComposer({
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

class $$AppMetaTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AppMetaTable,
    AppMetaData,
    $$AppMetaTableFilterComposer,
    $$AppMetaTableOrderingComposer,
    $$AppMetaTableAnnotationComposer,
    $$AppMetaTableCreateCompanionBuilder,
    $$AppMetaTableUpdateCompanionBuilder,
    (AppMetaData, BaseReferences<_$AppDatabase, $AppMetaTable, AppMetaData>),
    AppMetaData,
    PrefetchHooks Function()> {
  $$AppMetaTableTableManager(_$AppDatabase db, $AppMetaTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppMetaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppMetaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppMetaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AppMetaCompanion(
            key: key,
            value: value,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String key,
            required String value,
            Value<int> rowid = const Value.absent(),
          }) =>
              AppMetaCompanion.insert(
            key: key,
            value: value,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AppMetaTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AppMetaTable,
    AppMetaData,
    $$AppMetaTableFilterComposer,
    $$AppMetaTableOrderingComposer,
    $$AppMetaTableAnnotationComposer,
    $$AppMetaTableCreateCompanionBuilder,
    $$AppMetaTableUpdateCompanionBuilder,
    (AppMetaData, BaseReferences<_$AppDatabase, $AppMetaTable, AppMetaData>),
    AppMetaData,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AppProfilesTableTableManager get appProfiles =>
      $$AppProfilesTableTableManager(_db, _db.appProfiles);
  $$NodeProgressTableTableManager get nodeProgress =>
      $$NodeProgressTableTableManager(_db, _db.nodeProgress);
  $$SessionLogsTableTableManager get sessionLogs =>
      $$SessionLogsTableTableManager(_db, _db.sessionLogs);
  $$SyncOutboxTableTableManager get syncOutbox =>
      $$SyncOutboxTableTableManager(_db, _db.syncOutbox);
  $$AppMetaTableTableManager get appMeta =>
      $$AppMetaTableTableManager(_db, _db.appMeta);
}
