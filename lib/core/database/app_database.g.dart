// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, CategoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _countForWorkHoursMeta = const VerificationMeta(
    'countForWorkHours',
  );
  @override
  late final GeneratedColumn<bool> countForWorkHours = GeneratedColumn<bool>(
    'count_for_work_hours',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("count_for_work_hours" IN (0, 1))',
    ),
  );
  static const VerificationMeta _isDefaultMeta = const VerificationMeta(
    'isDefault',
  );
  @override
  late final GeneratedColumn<bool> isDefault = GeneratedColumn<bool>(
    'is_default',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_default" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isArchivedMeta = const VerificationMeta(
    'isArchived',
  );
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
    'is_archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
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
    icon,
    countForWorkHours,
    isDefault,
    isArchived,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<CategoryData> instance, {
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
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    } else if (isInserting) {
      context.missing(_iconMeta);
    }
    if (data.containsKey('count_for_work_hours')) {
      context.handle(
        _countForWorkHoursMeta,
        countForWorkHours.isAcceptableOrUnknown(
          data['count_for_work_hours']!,
          _countForWorkHoursMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_countForWorkHoursMeta);
    }
    if (data.containsKey('is_default')) {
      context.handle(
        _isDefaultMeta,
        isDefault.isAcceptableOrUnknown(data['is_default']!, _isDefaultMeta),
      );
    }
    if (data.containsKey('is_archived')) {
      context.handle(
        _isArchivedMeta,
        isArchived.isAcceptableOrUnknown(data['is_archived']!, _isArchivedMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CategoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CategoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      )!,
      countForWorkHours: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}count_for_work_hours'],
      )!,
      isDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_default'],
      )!,
      isArchived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_archived'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }
}

class CategoryData extends DataClass implements Insertable<CategoryData> {
  final String id;
  final String name;
  final String icon;
  final bool countForWorkHours;
  final bool isDefault;
  final bool isArchived;
  final int sortOrder;
  const CategoryData({
    required this.id,
    required this.name,
    required this.icon,
    required this.countForWorkHours,
    required this.isDefault,
    required this.isArchived,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['icon'] = Variable<String>(icon);
    map['count_for_work_hours'] = Variable<bool>(countForWorkHours);
    map['is_default'] = Variable<bool>(isDefault);
    map['is_archived'] = Variable<bool>(isArchived);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      id: Value(id),
      name: Value(name),
      icon: Value(icon),
      countForWorkHours: Value(countForWorkHours),
      isDefault: Value(isDefault),
      isArchived: Value(isArchived),
      sortOrder: Value(sortOrder),
    );
  }

  factory CategoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CategoryData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      icon: serializer.fromJson<String>(json['icon']),
      countForWorkHours: serializer.fromJson<bool>(json['countForWorkHours']),
      isDefault: serializer.fromJson<bool>(json['isDefault']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'icon': serializer.toJson<String>(icon),
      'countForWorkHours': serializer.toJson<bool>(countForWorkHours),
      'isDefault': serializer.toJson<bool>(isDefault),
      'isArchived': serializer.toJson<bool>(isArchived),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  CategoryData copyWith({
    String? id,
    String? name,
    String? icon,
    bool? countForWorkHours,
    bool? isDefault,
    bool? isArchived,
    int? sortOrder,
  }) => CategoryData(
    id: id ?? this.id,
    name: name ?? this.name,
    icon: icon ?? this.icon,
    countForWorkHours: countForWorkHours ?? this.countForWorkHours,
    isDefault: isDefault ?? this.isDefault,
    isArchived: isArchived ?? this.isArchived,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  CategoryData copyWithCompanion(CategoriesCompanion data) {
    return CategoryData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      icon: data.icon.present ? data.icon.value : this.icon,
      countForWorkHours: data.countForWorkHours.present
          ? data.countForWorkHours.value
          : this.countForWorkHours,
      isDefault: data.isDefault.present ? data.isDefault.value : this.isDefault,
      isArchived: data.isArchived.present
          ? data.isArchived.value
          : this.isArchived,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CategoryData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('countForWorkHours: $countForWorkHours, ')
          ..write('isDefault: $isDefault, ')
          ..write('isArchived: $isArchived, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    icon,
    countForWorkHours,
    isDefault,
    isArchived,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CategoryData &&
          other.id == this.id &&
          other.name == this.name &&
          other.icon == this.icon &&
          other.countForWorkHours == this.countForWorkHours &&
          other.isDefault == this.isDefault &&
          other.isArchived == this.isArchived &&
          other.sortOrder == this.sortOrder);
}

class CategoriesCompanion extends UpdateCompanion<CategoryData> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> icon;
  final Value<bool> countForWorkHours;
  final Value<bool> isDefault;
  final Value<bool> isArchived;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const CategoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.icon = const Value.absent(),
    this.countForWorkHours = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CategoriesCompanion.insert({
    required String id,
    required String name,
    required String icon,
    required bool countForWorkHours,
    this.isDefault = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       icon = Value(icon),
       countForWorkHours = Value(countForWorkHours);
  static Insertable<CategoryData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? icon,
    Expression<bool>? countForWorkHours,
    Expression<bool>? isDefault,
    Expression<bool>? isArchived,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (icon != null) 'icon': icon,
      if (countForWorkHours != null) 'count_for_work_hours': countForWorkHours,
      if (isDefault != null) 'is_default': isDefault,
      if (isArchived != null) 'is_archived': isArchived,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CategoriesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? icon,
    Value<bool>? countForWorkHours,
    Value<bool>? isDefault,
    Value<bool>? isArchived,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return CategoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      countForWorkHours: countForWorkHours ?? this.countForWorkHours,
      isDefault: isDefault ?? this.isDefault,
      isArchived: isArchived ?? this.isArchived,
      sortOrder: sortOrder ?? this.sortOrder,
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
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (countForWorkHours.present) {
      map['count_for_work_hours'] = Variable<bool>(countForWorkHours.value);
    }
    if (isDefault.present) {
      map['is_default'] = Variable<bool>(isDefault.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('countForWorkHours: $countForWorkHours, ')
          ..write('isDefault: $isDefault, ')
          ..write('isArchived: $isArchived, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ActivityPoliciesTable extends ActivityPolicies
    with TableInfo<$ActivityPoliciesTable, ActivityPolicy> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActivityPoliciesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES categories (id)',
    ),
  );
  static const VerificationMeta _targetSessionDurationMeta =
      const VerificationMeta('targetSessionDuration');
  @override
  late final GeneratedColumn<int> targetSessionDuration = GeneratedColumn<int>(
    'target_session_duration',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _targetDailyDurationMeta =
      const VerificationMeta('targetDailyDuration');
  @override
  late final GeneratedColumn<int> targetDailyDuration = GeneratedColumn<int>(
    'target_daily_duration',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _allowOvertimeMeta = const VerificationMeta(
    'allowOvertime',
  );
  @override
  late final GeneratedColumn<bool> allowOvertime = GeneratedColumn<bool>(
    'allow_overtime',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("allow_overtime" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _autoClosePauseMeta = const VerificationMeta(
    'autoClosePause',
  );
  @override
  late final GeneratedColumn<bool> autoClosePause = GeneratedColumn<bool>(
    'auto_close_pause',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("auto_close_pause" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _notificationsEnabledMeta =
      const VerificationMeta('notificationsEnabled');
  @override
  late final GeneratedColumn<bool> notificationsEnabled = GeneratedColumn<bool>(
    'notifications_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notifications_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    categoryId,
    targetSessionDuration,
    targetDailyDuration,
    allowOvertime,
    autoClosePause,
    notificationsEnabled,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'activity_policies';
  @override
  VerificationContext validateIntegrity(
    Insertable<ActivityPolicy> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('target_session_duration')) {
      context.handle(
        _targetSessionDurationMeta,
        targetSessionDuration.isAcceptableOrUnknown(
          data['target_session_duration']!,
          _targetSessionDurationMeta,
        ),
      );
    }
    if (data.containsKey('target_daily_duration')) {
      context.handle(
        _targetDailyDurationMeta,
        targetDailyDuration.isAcceptableOrUnknown(
          data['target_daily_duration']!,
          _targetDailyDurationMeta,
        ),
      );
    }
    if (data.containsKey('allow_overtime')) {
      context.handle(
        _allowOvertimeMeta,
        allowOvertime.isAcceptableOrUnknown(
          data['allow_overtime']!,
          _allowOvertimeMeta,
        ),
      );
    }
    if (data.containsKey('auto_close_pause')) {
      context.handle(
        _autoClosePauseMeta,
        autoClosePause.isAcceptableOrUnknown(
          data['auto_close_pause']!,
          _autoClosePauseMeta,
        ),
      );
    }
    if (data.containsKey('notifications_enabled')) {
      context.handle(
        _notificationsEnabledMeta,
        notificationsEnabled.isAcceptableOrUnknown(
          data['notifications_enabled']!,
          _notificationsEnabledMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ActivityPolicy map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActivityPolicy(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      )!,
      targetSessionDuration: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_session_duration'],
      )!,
      targetDailyDuration: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_daily_duration'],
      )!,
      allowOvertime: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}allow_overtime'],
      )!,
      autoClosePause: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}auto_close_pause'],
      )!,
      notificationsEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notifications_enabled'],
      )!,
    );
  }

  @override
  $ActivityPoliciesTable createAlias(String alias) {
    return $ActivityPoliciesTable(attachedDatabase, alias);
  }
}

class ActivityPolicy extends DataClass implements Insertable<ActivityPolicy> {
  final String id;
  final String categoryId;
  final int targetSessionDuration;
  final int targetDailyDuration;
  final bool allowOvertime;
  final bool autoClosePause;
  final bool notificationsEnabled;
  const ActivityPolicy({
    required this.id,
    required this.categoryId,
    required this.targetSessionDuration,
    required this.targetDailyDuration,
    required this.allowOvertime,
    required this.autoClosePause,
    required this.notificationsEnabled,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['category_id'] = Variable<String>(categoryId);
    map['target_session_duration'] = Variable<int>(targetSessionDuration);
    map['target_daily_duration'] = Variable<int>(targetDailyDuration);
    map['allow_overtime'] = Variable<bool>(allowOvertime);
    map['auto_close_pause'] = Variable<bool>(autoClosePause);
    map['notifications_enabled'] = Variable<bool>(notificationsEnabled);
    return map;
  }

  ActivityPoliciesCompanion toCompanion(bool nullToAbsent) {
    return ActivityPoliciesCompanion(
      id: Value(id),
      categoryId: Value(categoryId),
      targetSessionDuration: Value(targetSessionDuration),
      targetDailyDuration: Value(targetDailyDuration),
      allowOvertime: Value(allowOvertime),
      autoClosePause: Value(autoClosePause),
      notificationsEnabled: Value(notificationsEnabled),
    );
  }

  factory ActivityPolicy.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActivityPolicy(
      id: serializer.fromJson<String>(json['id']),
      categoryId: serializer.fromJson<String>(json['categoryId']),
      targetSessionDuration: serializer.fromJson<int>(
        json['targetSessionDuration'],
      ),
      targetDailyDuration: serializer.fromJson<int>(
        json['targetDailyDuration'],
      ),
      allowOvertime: serializer.fromJson<bool>(json['allowOvertime']),
      autoClosePause: serializer.fromJson<bool>(json['autoClosePause']),
      notificationsEnabled: serializer.fromJson<bool>(
        json['notificationsEnabled'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'categoryId': serializer.toJson<String>(categoryId),
      'targetSessionDuration': serializer.toJson<int>(targetSessionDuration),
      'targetDailyDuration': serializer.toJson<int>(targetDailyDuration),
      'allowOvertime': serializer.toJson<bool>(allowOvertime),
      'autoClosePause': serializer.toJson<bool>(autoClosePause),
      'notificationsEnabled': serializer.toJson<bool>(notificationsEnabled),
    };
  }

  ActivityPolicy copyWith({
    String? id,
    String? categoryId,
    int? targetSessionDuration,
    int? targetDailyDuration,
    bool? allowOvertime,
    bool? autoClosePause,
    bool? notificationsEnabled,
  }) => ActivityPolicy(
    id: id ?? this.id,
    categoryId: categoryId ?? this.categoryId,
    targetSessionDuration: targetSessionDuration ?? this.targetSessionDuration,
    targetDailyDuration: targetDailyDuration ?? this.targetDailyDuration,
    allowOvertime: allowOvertime ?? this.allowOvertime,
    autoClosePause: autoClosePause ?? this.autoClosePause,
    notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
  );
  ActivityPolicy copyWithCompanion(ActivityPoliciesCompanion data) {
    return ActivityPolicy(
      id: data.id.present ? data.id.value : this.id,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      targetSessionDuration: data.targetSessionDuration.present
          ? data.targetSessionDuration.value
          : this.targetSessionDuration,
      targetDailyDuration: data.targetDailyDuration.present
          ? data.targetDailyDuration.value
          : this.targetDailyDuration,
      allowOvertime: data.allowOvertime.present
          ? data.allowOvertime.value
          : this.allowOvertime,
      autoClosePause: data.autoClosePause.present
          ? data.autoClosePause.value
          : this.autoClosePause,
      notificationsEnabled: data.notificationsEnabled.present
          ? data.notificationsEnabled.value
          : this.notificationsEnabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActivityPolicy(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('targetSessionDuration: $targetSessionDuration, ')
          ..write('targetDailyDuration: $targetDailyDuration, ')
          ..write('allowOvertime: $allowOvertime, ')
          ..write('autoClosePause: $autoClosePause, ')
          ..write('notificationsEnabled: $notificationsEnabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    categoryId,
    targetSessionDuration,
    targetDailyDuration,
    allowOvertime,
    autoClosePause,
    notificationsEnabled,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActivityPolicy &&
          other.id == this.id &&
          other.categoryId == this.categoryId &&
          other.targetSessionDuration == this.targetSessionDuration &&
          other.targetDailyDuration == this.targetDailyDuration &&
          other.allowOvertime == this.allowOvertime &&
          other.autoClosePause == this.autoClosePause &&
          other.notificationsEnabled == this.notificationsEnabled);
}

class ActivityPoliciesCompanion extends UpdateCompanion<ActivityPolicy> {
  final Value<String> id;
  final Value<String> categoryId;
  final Value<int> targetSessionDuration;
  final Value<int> targetDailyDuration;
  final Value<bool> allowOvertime;
  final Value<bool> autoClosePause;
  final Value<bool> notificationsEnabled;
  final Value<int> rowid;
  const ActivityPoliciesCompanion({
    this.id = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.targetSessionDuration = const Value.absent(),
    this.targetDailyDuration = const Value.absent(),
    this.allowOvertime = const Value.absent(),
    this.autoClosePause = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ActivityPoliciesCompanion.insert({
    required String id,
    required String categoryId,
    this.targetSessionDuration = const Value.absent(),
    this.targetDailyDuration = const Value.absent(),
    this.allowOvertime = const Value.absent(),
    this.autoClosePause = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       categoryId = Value(categoryId);
  static Insertable<ActivityPolicy> custom({
    Expression<String>? id,
    Expression<String>? categoryId,
    Expression<int>? targetSessionDuration,
    Expression<int>? targetDailyDuration,
    Expression<bool>? allowOvertime,
    Expression<bool>? autoClosePause,
    Expression<bool>? notificationsEnabled,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (categoryId != null) 'category_id': categoryId,
      if (targetSessionDuration != null)
        'target_session_duration': targetSessionDuration,
      if (targetDailyDuration != null)
        'target_daily_duration': targetDailyDuration,
      if (allowOvertime != null) 'allow_overtime': allowOvertime,
      if (autoClosePause != null) 'auto_close_pause': autoClosePause,
      if (notificationsEnabled != null)
        'notifications_enabled': notificationsEnabled,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ActivityPoliciesCompanion copyWith({
    Value<String>? id,
    Value<String>? categoryId,
    Value<int>? targetSessionDuration,
    Value<int>? targetDailyDuration,
    Value<bool>? allowOvertime,
    Value<bool>? autoClosePause,
    Value<bool>? notificationsEnabled,
    Value<int>? rowid,
  }) {
    return ActivityPoliciesCompanion(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      targetSessionDuration:
          targetSessionDuration ?? this.targetSessionDuration,
      targetDailyDuration: targetDailyDuration ?? this.targetDailyDuration,
      allowOvertime: allowOvertime ?? this.allowOvertime,
      autoClosePause: autoClosePause ?? this.autoClosePause,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (targetSessionDuration.present) {
      map['target_session_duration'] = Variable<int>(
        targetSessionDuration.value,
      );
    }
    if (targetDailyDuration.present) {
      map['target_daily_duration'] = Variable<int>(targetDailyDuration.value);
    }
    if (allowOvertime.present) {
      map['allow_overtime'] = Variable<bool>(allowOvertime.value);
    }
    if (autoClosePause.present) {
      map['auto_close_pause'] = Variable<bool>(autoClosePause.value);
    }
    if (notificationsEnabled.present) {
      map['notifications_enabled'] = Variable<bool>(notificationsEnabled.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActivityPoliciesCompanion(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('targetSessionDuration: $targetSessionDuration, ')
          ..write('targetDailyDuration: $targetDailyDuration, ')
          ..write('allowOvertime: $allowOvertime, ')
          ..write('autoClosePause: $autoClosePause, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PausePoliciesTable extends PausePolicies
    with TableInfo<$PausePoliciesTable, PausePolicy> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PausePoliciesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categories (id)',
    ),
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
  static const VerificationMeta _maxDurationMeta = const VerificationMeta(
    'maxDuration',
  );
  @override
  late final GeneratedColumn<int> maxDuration = GeneratedColumn<int>(
    'max_duration',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _warningBeforeEndMeta = const VerificationMeta(
    'warningBeforeEnd',
  );
  @override
  late final GeneratedColumn<int> warningBeforeEnd = GeneratedColumn<int>(
    'warning_before_end',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _warningAfterExceededMeta =
      const VerificationMeta('warningAfterExceeded');
  @override
  late final GeneratedColumn<int> warningAfterExceeded = GeneratedColumn<int>(
    'warning_after_exceeded',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _autoCloseMeta = const VerificationMeta(
    'autoClose',
  );
  @override
  late final GeneratedColumn<bool> autoClose = GeneratedColumn<bool>(
    'auto_close',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("auto_close" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _countAsWorkTimeMeta = const VerificationMeta(
    'countAsWorkTime',
  );
  @override
  late final GeneratedColumn<bool> countAsWorkTime = GeneratedColumn<bool>(
    'count_as_work_time',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("count_as_work_time" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _isEnabledMeta = const VerificationMeta(
    'isEnabled',
  );
  @override
  late final GeneratedColumn<bool> isEnabled = GeneratedColumn<bool>(
    'is_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
    'color',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    categoryId,
    name,
    maxDuration,
    warningBeforeEnd,
    warningAfterExceeded,
    autoClose,
    countAsWorkTime,
    isEnabled,
    sortOrder,
    icon,
    color,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pause_policies';
  @override
  VerificationContext validateIntegrity(
    Insertable<PausePolicy> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('max_duration')) {
      context.handle(
        _maxDurationMeta,
        maxDuration.isAcceptableOrUnknown(
          data['max_duration']!,
          _maxDurationMeta,
        ),
      );
    }
    if (data.containsKey('warning_before_end')) {
      context.handle(
        _warningBeforeEndMeta,
        warningBeforeEnd.isAcceptableOrUnknown(
          data['warning_before_end']!,
          _warningBeforeEndMeta,
        ),
      );
    }
    if (data.containsKey('warning_after_exceeded')) {
      context.handle(
        _warningAfterExceededMeta,
        warningAfterExceeded.isAcceptableOrUnknown(
          data['warning_after_exceeded']!,
          _warningAfterExceededMeta,
        ),
      );
    }
    if (data.containsKey('auto_close')) {
      context.handle(
        _autoCloseMeta,
        autoClose.isAcceptableOrUnknown(data['auto_close']!, _autoCloseMeta),
      );
    }
    if (data.containsKey('count_as_work_time')) {
      context.handle(
        _countAsWorkTimeMeta,
        countAsWorkTime.isAcceptableOrUnknown(
          data['count_as_work_time']!,
          _countAsWorkTimeMeta,
        ),
      );
    }
    if (data.containsKey('is_enabled')) {
      context.handle(
        _isEnabledMeta,
        isEnabled.isAcceptableOrUnknown(data['is_enabled']!, _isEnabledMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {categoryId, name},
  ];
  @override
  PausePolicy map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PausePolicy(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      maxDuration: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_duration'],
      )!,
      warningBeforeEnd: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}warning_before_end'],
      )!,
      warningAfterExceeded: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}warning_after_exceeded'],
      )!,
      autoClose: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}auto_close'],
      )!,
      countAsWorkTime: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}count_as_work_time'],
      )!,
      isEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_enabled'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      ),
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color'],
      ),
    );
  }

  @override
  $PausePoliciesTable createAlias(String alias) {
    return $PausePoliciesTable(attachedDatabase, alias);
  }
}

class PausePolicy extends DataClass implements Insertable<PausePolicy> {
  final String id;
  final String categoryId;
  final String name;
  final int maxDuration;
  final int warningBeforeEnd;
  final int warningAfterExceeded;
  final bool autoClose;
  final bool countAsWorkTime;
  final bool isEnabled;
  final int sortOrder;
  final String? icon;
  final int? color;
  const PausePolicy({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.maxDuration,
    required this.warningBeforeEnd,
    required this.warningAfterExceeded,
    required this.autoClose,
    required this.countAsWorkTime,
    required this.isEnabled,
    required this.sortOrder,
    this.icon,
    this.color,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['category_id'] = Variable<String>(categoryId);
    map['name'] = Variable<String>(name);
    map['max_duration'] = Variable<int>(maxDuration);
    map['warning_before_end'] = Variable<int>(warningBeforeEnd);
    map['warning_after_exceeded'] = Variable<int>(warningAfterExceeded);
    map['auto_close'] = Variable<bool>(autoClose);
    map['count_as_work_time'] = Variable<bool>(countAsWorkTime);
    map['is_enabled'] = Variable<bool>(isEnabled);
    map['sort_order'] = Variable<int>(sortOrder);
    if (!nullToAbsent || icon != null) {
      map['icon'] = Variable<String>(icon);
    }
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<int>(color);
    }
    return map;
  }

  PausePoliciesCompanion toCompanion(bool nullToAbsent) {
    return PausePoliciesCompanion(
      id: Value(id),
      categoryId: Value(categoryId),
      name: Value(name),
      maxDuration: Value(maxDuration),
      warningBeforeEnd: Value(warningBeforeEnd),
      warningAfterExceeded: Value(warningAfterExceeded),
      autoClose: Value(autoClose),
      countAsWorkTime: Value(countAsWorkTime),
      isEnabled: Value(isEnabled),
      sortOrder: Value(sortOrder),
      icon: icon == null && nullToAbsent ? const Value.absent() : Value(icon),
      color: color == null && nullToAbsent
          ? const Value.absent()
          : Value(color),
    );
  }

  factory PausePolicy.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PausePolicy(
      id: serializer.fromJson<String>(json['id']),
      categoryId: serializer.fromJson<String>(json['categoryId']),
      name: serializer.fromJson<String>(json['name']),
      maxDuration: serializer.fromJson<int>(json['maxDuration']),
      warningBeforeEnd: serializer.fromJson<int>(json['warningBeforeEnd']),
      warningAfterExceeded: serializer.fromJson<int>(
        json['warningAfterExceeded'],
      ),
      autoClose: serializer.fromJson<bool>(json['autoClose']),
      countAsWorkTime: serializer.fromJson<bool>(json['countAsWorkTime']),
      isEnabled: serializer.fromJson<bool>(json['isEnabled']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      icon: serializer.fromJson<String?>(json['icon']),
      color: serializer.fromJson<int?>(json['color']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'categoryId': serializer.toJson<String>(categoryId),
      'name': serializer.toJson<String>(name),
      'maxDuration': serializer.toJson<int>(maxDuration),
      'warningBeforeEnd': serializer.toJson<int>(warningBeforeEnd),
      'warningAfterExceeded': serializer.toJson<int>(warningAfterExceeded),
      'autoClose': serializer.toJson<bool>(autoClose),
      'countAsWorkTime': serializer.toJson<bool>(countAsWorkTime),
      'isEnabled': serializer.toJson<bool>(isEnabled),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'icon': serializer.toJson<String?>(icon),
      'color': serializer.toJson<int?>(color),
    };
  }

  PausePolicy copyWith({
    String? id,
    String? categoryId,
    String? name,
    int? maxDuration,
    int? warningBeforeEnd,
    int? warningAfterExceeded,
    bool? autoClose,
    bool? countAsWorkTime,
    bool? isEnabled,
    int? sortOrder,
    Value<String?> icon = const Value.absent(),
    Value<int?> color = const Value.absent(),
  }) => PausePolicy(
    id: id ?? this.id,
    categoryId: categoryId ?? this.categoryId,
    name: name ?? this.name,
    maxDuration: maxDuration ?? this.maxDuration,
    warningBeforeEnd: warningBeforeEnd ?? this.warningBeforeEnd,
    warningAfterExceeded: warningAfterExceeded ?? this.warningAfterExceeded,
    autoClose: autoClose ?? this.autoClose,
    countAsWorkTime: countAsWorkTime ?? this.countAsWorkTime,
    isEnabled: isEnabled ?? this.isEnabled,
    sortOrder: sortOrder ?? this.sortOrder,
    icon: icon.present ? icon.value : this.icon,
    color: color.present ? color.value : this.color,
  );
  PausePolicy copyWithCompanion(PausePoliciesCompanion data) {
    return PausePolicy(
      id: data.id.present ? data.id.value : this.id,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      name: data.name.present ? data.name.value : this.name,
      maxDuration: data.maxDuration.present
          ? data.maxDuration.value
          : this.maxDuration,
      warningBeforeEnd: data.warningBeforeEnd.present
          ? data.warningBeforeEnd.value
          : this.warningBeforeEnd,
      warningAfterExceeded: data.warningAfterExceeded.present
          ? data.warningAfterExceeded.value
          : this.warningAfterExceeded,
      autoClose: data.autoClose.present ? data.autoClose.value : this.autoClose,
      countAsWorkTime: data.countAsWorkTime.present
          ? data.countAsWorkTime.value
          : this.countAsWorkTime,
      isEnabled: data.isEnabled.present ? data.isEnabled.value : this.isEnabled,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      icon: data.icon.present ? data.icon.value : this.icon,
      color: data.color.present ? data.color.value : this.color,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PausePolicy(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('name: $name, ')
          ..write('maxDuration: $maxDuration, ')
          ..write('warningBeforeEnd: $warningBeforeEnd, ')
          ..write('warningAfterExceeded: $warningAfterExceeded, ')
          ..write('autoClose: $autoClose, ')
          ..write('countAsWorkTime: $countAsWorkTime, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('icon: $icon, ')
          ..write('color: $color')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    categoryId,
    name,
    maxDuration,
    warningBeforeEnd,
    warningAfterExceeded,
    autoClose,
    countAsWorkTime,
    isEnabled,
    sortOrder,
    icon,
    color,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PausePolicy &&
          other.id == this.id &&
          other.categoryId == this.categoryId &&
          other.name == this.name &&
          other.maxDuration == this.maxDuration &&
          other.warningBeforeEnd == this.warningBeforeEnd &&
          other.warningAfterExceeded == this.warningAfterExceeded &&
          other.autoClose == this.autoClose &&
          other.countAsWorkTime == this.countAsWorkTime &&
          other.isEnabled == this.isEnabled &&
          other.sortOrder == this.sortOrder &&
          other.icon == this.icon &&
          other.color == this.color);
}

class PausePoliciesCompanion extends UpdateCompanion<PausePolicy> {
  final Value<String> id;
  final Value<String> categoryId;
  final Value<String> name;
  final Value<int> maxDuration;
  final Value<int> warningBeforeEnd;
  final Value<int> warningAfterExceeded;
  final Value<bool> autoClose;
  final Value<bool> countAsWorkTime;
  final Value<bool> isEnabled;
  final Value<int> sortOrder;
  final Value<String?> icon;
  final Value<int?> color;
  final Value<int> rowid;
  const PausePoliciesCompanion({
    this.id = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.name = const Value.absent(),
    this.maxDuration = const Value.absent(),
    this.warningBeforeEnd = const Value.absent(),
    this.warningAfterExceeded = const Value.absent(),
    this.autoClose = const Value.absent(),
    this.countAsWorkTime = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.icon = const Value.absent(),
    this.color = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PausePoliciesCompanion.insert({
    required String id,
    required String categoryId,
    required String name,
    this.maxDuration = const Value.absent(),
    this.warningBeforeEnd = const Value.absent(),
    this.warningAfterExceeded = const Value.absent(),
    this.autoClose = const Value.absent(),
    this.countAsWorkTime = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.icon = const Value.absent(),
    this.color = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       categoryId = Value(categoryId),
       name = Value(name);
  static Insertable<PausePolicy> custom({
    Expression<String>? id,
    Expression<String>? categoryId,
    Expression<String>? name,
    Expression<int>? maxDuration,
    Expression<int>? warningBeforeEnd,
    Expression<int>? warningAfterExceeded,
    Expression<bool>? autoClose,
    Expression<bool>? countAsWorkTime,
    Expression<bool>? isEnabled,
    Expression<int>? sortOrder,
    Expression<String>? icon,
    Expression<int>? color,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (categoryId != null) 'category_id': categoryId,
      if (name != null) 'name': name,
      if (maxDuration != null) 'max_duration': maxDuration,
      if (warningBeforeEnd != null) 'warning_before_end': warningBeforeEnd,
      if (warningAfterExceeded != null)
        'warning_after_exceeded': warningAfterExceeded,
      if (autoClose != null) 'auto_close': autoClose,
      if (countAsWorkTime != null) 'count_as_work_time': countAsWorkTime,
      if (isEnabled != null) 'is_enabled': isEnabled,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (icon != null) 'icon': icon,
      if (color != null) 'color': color,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PausePoliciesCompanion copyWith({
    Value<String>? id,
    Value<String>? categoryId,
    Value<String>? name,
    Value<int>? maxDuration,
    Value<int>? warningBeforeEnd,
    Value<int>? warningAfterExceeded,
    Value<bool>? autoClose,
    Value<bool>? countAsWorkTime,
    Value<bool>? isEnabled,
    Value<int>? sortOrder,
    Value<String?>? icon,
    Value<int?>? color,
    Value<int>? rowid,
  }) {
    return PausePoliciesCompanion(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      name: name ?? this.name,
      maxDuration: maxDuration ?? this.maxDuration,
      warningBeforeEnd: warningBeforeEnd ?? this.warningBeforeEnd,
      warningAfterExceeded: warningAfterExceeded ?? this.warningAfterExceeded,
      autoClose: autoClose ?? this.autoClose,
      countAsWorkTime: countAsWorkTime ?? this.countAsWorkTime,
      isEnabled: isEnabled ?? this.isEnabled,
      sortOrder: sortOrder ?? this.sortOrder,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (maxDuration.present) {
      map['max_duration'] = Variable<int>(maxDuration.value);
    }
    if (warningBeforeEnd.present) {
      map['warning_before_end'] = Variable<int>(warningBeforeEnd.value);
    }
    if (warningAfterExceeded.present) {
      map['warning_after_exceeded'] = Variable<int>(warningAfterExceeded.value);
    }
    if (autoClose.present) {
      map['auto_close'] = Variable<bool>(autoClose.value);
    }
    if (countAsWorkTime.present) {
      map['count_as_work_time'] = Variable<bool>(countAsWorkTime.value);
    }
    if (isEnabled.present) {
      map['is_enabled'] = Variable<bool>(isEnabled.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PausePoliciesCompanion(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('name: $name, ')
          ..write('maxDuration: $maxDuration, ')
          ..write('warningBeforeEnd: $warningBeforeEnd, ')
          ..write('warningAfterExceeded: $warningAfterExceeded, ')
          ..write('autoClose: $autoClose, ')
          ..write('countAsWorkTime: $countAsWorkTime, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('icon: $icon, ')
          ..write('color: $color, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SessionsTable extends Sessions
    with TableInfo<$SessionsTable, SessionData> {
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
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categories (id)',
    ),
  );
  static const VerificationMeta _startTimeMeta = const VerificationMeta(
    'startTime',
  );
  @override
  late final GeneratedColumn<DateTime> startTime = GeneratedColumn<DateTime>(
    'start_time',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endTimeMeta = const VerificationMeta(
    'endTime',
  );
  @override
  late final GeneratedColumn<DateTime> endTime = GeneratedColumn<DateTime>(
    'end_time',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _observationMeta = const VerificationMeta(
    'observation',
  );
  @override
  late final GeneratedColumn<String> observation = GeneratedColumn<String>(
    'observation',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    categoryId,
    startTime,
    endTime,
    observation,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<SessionData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('start_time')) {
      context.handle(
        _startTimeMeta,
        startTime.isAcceptableOrUnknown(data['start_time']!, _startTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_startTimeMeta);
    }
    if (data.containsKey('end_time')) {
      context.handle(
        _endTimeMeta,
        endTime.isAcceptableOrUnknown(data['end_time']!, _endTimeMeta),
      );
    }
    if (data.containsKey('observation')) {
      context.handle(
        _observationMeta,
        observation.isAcceptableOrUnknown(
          data['observation']!,
          _observationMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SessionData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SessionData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      )!,
      startTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_time'],
      )!,
      endTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_time'],
      ),
      observation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observation'],
      ),
    );
  }

  @override
  $SessionsTable createAlias(String alias) {
    return $SessionsTable(attachedDatabase, alias);
  }
}

class SessionData extends DataClass implements Insertable<SessionData> {
  final String id;
  final String categoryId;
  final DateTime startTime;
  final DateTime? endTime;
  final String? observation;
  const SessionData({
    required this.id,
    required this.categoryId,
    required this.startTime,
    this.endTime,
    this.observation,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['category_id'] = Variable<String>(categoryId);
    map['start_time'] = Variable<DateTime>(startTime);
    if (!nullToAbsent || endTime != null) {
      map['end_time'] = Variable<DateTime>(endTime);
    }
    if (!nullToAbsent || observation != null) {
      map['observation'] = Variable<String>(observation);
    }
    return map;
  }

  SessionsCompanion toCompanion(bool nullToAbsent) {
    return SessionsCompanion(
      id: Value(id),
      categoryId: Value(categoryId),
      startTime: Value(startTime),
      endTime: endTime == null && nullToAbsent
          ? const Value.absent()
          : Value(endTime),
      observation: observation == null && nullToAbsent
          ? const Value.absent()
          : Value(observation),
    );
  }

  factory SessionData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SessionData(
      id: serializer.fromJson<String>(json['id']),
      categoryId: serializer.fromJson<String>(json['categoryId']),
      startTime: serializer.fromJson<DateTime>(json['startTime']),
      endTime: serializer.fromJson<DateTime?>(json['endTime']),
      observation: serializer.fromJson<String?>(json['observation']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'categoryId': serializer.toJson<String>(categoryId),
      'startTime': serializer.toJson<DateTime>(startTime),
      'endTime': serializer.toJson<DateTime?>(endTime),
      'observation': serializer.toJson<String?>(observation),
    };
  }

  SessionData copyWith({
    String? id,
    String? categoryId,
    DateTime? startTime,
    Value<DateTime?> endTime = const Value.absent(),
    Value<String?> observation = const Value.absent(),
  }) => SessionData(
    id: id ?? this.id,
    categoryId: categoryId ?? this.categoryId,
    startTime: startTime ?? this.startTime,
    endTime: endTime.present ? endTime.value : this.endTime,
    observation: observation.present ? observation.value : this.observation,
  );
  SessionData copyWithCompanion(SessionsCompanion data) {
    return SessionData(
      id: data.id.present ? data.id.value : this.id,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      startTime: data.startTime.present ? data.startTime.value : this.startTime,
      endTime: data.endTime.present ? data.endTime.value : this.endTime,
      observation: data.observation.present
          ? data.observation.value
          : this.observation,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SessionData(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('observation: $observation')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, categoryId, startTime, endTime, observation);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionData &&
          other.id == this.id &&
          other.categoryId == this.categoryId &&
          other.startTime == this.startTime &&
          other.endTime == this.endTime &&
          other.observation == this.observation);
}

class SessionsCompanion extends UpdateCompanion<SessionData> {
  final Value<String> id;
  final Value<String> categoryId;
  final Value<DateTime> startTime;
  final Value<DateTime?> endTime;
  final Value<String?> observation;
  final Value<int> rowid;
  const SessionsCompanion({
    this.id = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.startTime = const Value.absent(),
    this.endTime = const Value.absent(),
    this.observation = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SessionsCompanion.insert({
    required String id,
    required String categoryId,
    required DateTime startTime,
    this.endTime = const Value.absent(),
    this.observation = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       categoryId = Value(categoryId),
       startTime = Value(startTime);
  static Insertable<SessionData> custom({
    Expression<String>? id,
    Expression<String>? categoryId,
    Expression<DateTime>? startTime,
    Expression<DateTime>? endTime,
    Expression<String>? observation,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (categoryId != null) 'category_id': categoryId,
      if (startTime != null) 'start_time': startTime,
      if (endTime != null) 'end_time': endTime,
      if (observation != null) 'observation': observation,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? categoryId,
    Value<DateTime>? startTime,
    Value<DateTime?>? endTime,
    Value<String?>? observation,
    Value<int>? rowid,
  }) {
    return SessionsCompanion(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      observation: observation ?? this.observation,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (startTime.present) {
      map['start_time'] = Variable<DateTime>(startTime.value);
    }
    if (endTime.present) {
      map['end_time'] = Variable<DateTime>(endTime.value);
    }
    if (observation.present) {
      map['observation'] = Variable<String>(observation.value);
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
          ..write('categoryId: $categoryId, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('observation: $observation, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PausesTable extends Pauses with TableInfo<$PausesTable, PauseData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PausesTable(this.attachedDatabase, [this._alias]);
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
      'REFERENCES sessions (id)',
    ),
  );
  static const VerificationMeta _pausePolicyIdMeta = const VerificationMeta(
    'pausePolicyId',
  );
  @override
  late final GeneratedColumn<String> pausePolicyId = GeneratedColumn<String>(
    'pause_policy_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pause_policies (id)',
    ),
  );
  static const VerificationMeta _startTimeMeta = const VerificationMeta(
    'startTime',
  );
  @override
  late final GeneratedColumn<DateTime> startTime = GeneratedColumn<DateTime>(
    'start_time',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endTimeMeta = const VerificationMeta(
    'endTime',
  );
  @override
  late final GeneratedColumn<DateTime> endTime = GeneratedColumn<DateTime>(
    'end_time',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _countAsWorkTimeMeta = const VerificationMeta(
    'countAsWorkTime',
  );
  @override
  late final GeneratedColumn<bool> countAsWorkTime = GeneratedColumn<bool>(
    'count_as_work_time',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("count_as_work_time" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    pausePolicyId,
    startTime,
    endTime,
    countAsWorkTime,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pauses';
  @override
  VerificationContext validateIntegrity(
    Insertable<PauseData> instance, {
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
    if (data.containsKey('pause_policy_id')) {
      context.handle(
        _pausePolicyIdMeta,
        pausePolicyId.isAcceptableOrUnknown(
          data['pause_policy_id']!,
          _pausePolicyIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pausePolicyIdMeta);
    }
    if (data.containsKey('start_time')) {
      context.handle(
        _startTimeMeta,
        startTime.isAcceptableOrUnknown(data['start_time']!, _startTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_startTimeMeta);
    }
    if (data.containsKey('end_time')) {
      context.handle(
        _endTimeMeta,
        endTime.isAcceptableOrUnknown(data['end_time']!, _endTimeMeta),
      );
    }
    if (data.containsKey('count_as_work_time')) {
      context.handle(
        _countAsWorkTimeMeta,
        countAsWorkTime.isAcceptableOrUnknown(
          data['count_as_work_time']!,
          _countAsWorkTimeMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PauseData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PauseData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      pausePolicyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pause_policy_id'],
      )!,
      startTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_time'],
      )!,
      endTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_time'],
      ),
      countAsWorkTime: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}count_as_work_time'],
      )!,
    );
  }

  @override
  $PausesTable createAlias(String alias) {
    return $PausesTable(attachedDatabase, alias);
  }
}

class PauseData extends DataClass implements Insertable<PauseData> {
  final String id;
  final String sessionId;
  final String pausePolicyId;
  final DateTime startTime;
  final DateTime? endTime;
  final bool countAsWorkTime;
  const PauseData({
    required this.id,
    required this.sessionId,
    required this.pausePolicyId,
    required this.startTime,
    this.endTime,
    required this.countAsWorkTime,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['session_id'] = Variable<String>(sessionId);
    map['pause_policy_id'] = Variable<String>(pausePolicyId);
    map['start_time'] = Variable<DateTime>(startTime);
    if (!nullToAbsent || endTime != null) {
      map['end_time'] = Variable<DateTime>(endTime);
    }
    map['count_as_work_time'] = Variable<bool>(countAsWorkTime);
    return map;
  }

  PausesCompanion toCompanion(bool nullToAbsent) {
    return PausesCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      pausePolicyId: Value(pausePolicyId),
      startTime: Value(startTime),
      endTime: endTime == null && nullToAbsent
          ? const Value.absent()
          : Value(endTime),
      countAsWorkTime: Value(countAsWorkTime),
    );
  }

  factory PauseData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PauseData(
      id: serializer.fromJson<String>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      pausePolicyId: serializer.fromJson<String>(json['pausePolicyId']),
      startTime: serializer.fromJson<DateTime>(json['startTime']),
      endTime: serializer.fromJson<DateTime?>(json['endTime']),
      countAsWorkTime: serializer.fromJson<bool>(json['countAsWorkTime']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'pausePolicyId': serializer.toJson<String>(pausePolicyId),
      'startTime': serializer.toJson<DateTime>(startTime),
      'endTime': serializer.toJson<DateTime?>(endTime),
      'countAsWorkTime': serializer.toJson<bool>(countAsWorkTime),
    };
  }

  PauseData copyWith({
    String? id,
    String? sessionId,
    String? pausePolicyId,
    DateTime? startTime,
    Value<DateTime?> endTime = const Value.absent(),
    bool? countAsWorkTime,
  }) => PauseData(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    pausePolicyId: pausePolicyId ?? this.pausePolicyId,
    startTime: startTime ?? this.startTime,
    endTime: endTime.present ? endTime.value : this.endTime,
    countAsWorkTime: countAsWorkTime ?? this.countAsWorkTime,
  );
  PauseData copyWithCompanion(PausesCompanion data) {
    return PauseData(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      pausePolicyId: data.pausePolicyId.present
          ? data.pausePolicyId.value
          : this.pausePolicyId,
      startTime: data.startTime.present ? data.startTime.value : this.startTime,
      endTime: data.endTime.present ? data.endTime.value : this.endTime,
      countAsWorkTime: data.countAsWorkTime.present
          ? data.countAsWorkTime.value
          : this.countAsWorkTime,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PauseData(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('pausePolicyId: $pausePolicyId, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('countAsWorkTime: $countAsWorkTime')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sessionId,
    pausePolicyId,
    startTime,
    endTime,
    countAsWorkTime,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PauseData &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.pausePolicyId == this.pausePolicyId &&
          other.startTime == this.startTime &&
          other.endTime == this.endTime &&
          other.countAsWorkTime == this.countAsWorkTime);
}

class PausesCompanion extends UpdateCompanion<PauseData> {
  final Value<String> id;
  final Value<String> sessionId;
  final Value<String> pausePolicyId;
  final Value<DateTime> startTime;
  final Value<DateTime?> endTime;
  final Value<bool> countAsWorkTime;
  final Value<int> rowid;
  const PausesCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.pausePolicyId = const Value.absent(),
    this.startTime = const Value.absent(),
    this.endTime = const Value.absent(),
    this.countAsWorkTime = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PausesCompanion.insert({
    required String id,
    required String sessionId,
    required String pausePolicyId,
    required DateTime startTime,
    this.endTime = const Value.absent(),
    this.countAsWorkTime = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       sessionId = Value(sessionId),
       pausePolicyId = Value(pausePolicyId),
       startTime = Value(startTime);
  static Insertable<PauseData> custom({
    Expression<String>? id,
    Expression<String>? sessionId,
    Expression<String>? pausePolicyId,
    Expression<DateTime>? startTime,
    Expression<DateTime>? endTime,
    Expression<bool>? countAsWorkTime,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (pausePolicyId != null) 'pause_policy_id': pausePolicyId,
      if (startTime != null) 'start_time': startTime,
      if (endTime != null) 'end_time': endTime,
      if (countAsWorkTime != null) 'count_as_work_time': countAsWorkTime,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PausesCompanion copyWith({
    Value<String>? id,
    Value<String>? sessionId,
    Value<String>? pausePolicyId,
    Value<DateTime>? startTime,
    Value<DateTime?>? endTime,
    Value<bool>? countAsWorkTime,
    Value<int>? rowid,
  }) {
    return PausesCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      pausePolicyId: pausePolicyId ?? this.pausePolicyId,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      countAsWorkTime: countAsWorkTime ?? this.countAsWorkTime,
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
    if (pausePolicyId.present) {
      map['pause_policy_id'] = Variable<String>(pausePolicyId.value);
    }
    if (startTime.present) {
      map['start_time'] = Variable<DateTime>(startTime.value);
    }
    if (endTime.present) {
      map['end_time'] = Variable<DateTime>(endTime.value);
    }
    if (countAsWorkTime.present) {
      map['count_as_work_time'] = Variable<bool>(countAsWorkTime.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PausesCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('pausePolicyId: $pausePolicyId, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('countAsWorkTime: $countAsWorkTime, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $ActivityPoliciesTable activityPolicies = $ActivityPoliciesTable(
    this,
  );
  late final $PausePoliciesTable pausePolicies = $PausePoliciesTable(this);
  late final $SessionsTable sessions = $SessionsTable(this);
  late final $PausesTable pauses = $PausesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    categories,
    activityPolicies,
    pausePolicies,
    sessions,
    pauses,
  ];
}

typedef $$CategoriesTableCreateCompanionBuilder =
    CategoriesCompanion Function({
      required String id,
      required String name,
      required String icon,
      required bool countForWorkHours,
      Value<bool> isDefault,
      Value<bool> isArchived,
      Value<int> sortOrder,
      Value<int> rowid,
    });
typedef $$CategoriesTableUpdateCompanionBuilder =
    CategoriesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> icon,
      Value<bool> countForWorkHours,
      Value<bool> isDefault,
      Value<bool> isArchived,
      Value<int> sortOrder,
      Value<int> rowid,
    });

final class $$CategoriesTableReferences
    extends BaseReferences<_$AppDatabase, $CategoriesTable, CategoryData> {
  $$CategoriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ActivityPoliciesTable, List<ActivityPolicy>>
  _activityPoliciesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.activityPolicies,
    aliasName: 'categories__id__activity_policies__category_id',
  );

  $$ActivityPoliciesTableProcessedTableManager get activityPoliciesRefs {
    final manager = $$ActivityPoliciesTableTableManager(
      $_db,
      $_db.activityPolicies,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _activityPoliciesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PausePoliciesTable, List<PausePolicy>>
  _pausePoliciesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pausePolicies,
    aliasName: 'categories__id__pause_policies__category_id',
  );

  $$PausePoliciesTableProcessedTableManager get pausePoliciesRefs {
    final manager = $$PausePoliciesTableTableManager(
      $_db,
      $_db.pausePolicies,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pausePoliciesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SessionsTable, List<SessionData>>
  _sessionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.sessions,
    aliasName: 'categories__id__sessions__category_id',
  );

  $$SessionsTableProcessedTableManager get sessionsRefs {
    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_sessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableFilterComposer({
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

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get countForWorkHours => $composableBuilder(
    column: $table.countForWorkHours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> activityPoliciesRefs(
    Expression<bool> Function($$ActivityPoliciesTableFilterComposer f) f,
  ) {
    final $$ActivityPoliciesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.activityPolicies,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActivityPoliciesTableFilterComposer(
            $db: $db,
            $table: $db.activityPolicies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pausePoliciesRefs(
    Expression<bool> Function($$PausePoliciesTableFilterComposer f) f,
  ) {
    final $$PausePoliciesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pausePolicies,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PausePoliciesTableFilterComposer(
            $db: $db,
            $table: $db.pausePolicies,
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
      getReferencedColumn: (t) => t.categoryId,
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

class $$CategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableOrderingComposer({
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

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get countForWorkHours => $composableBuilder(
    column: $table.countForWorkHours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableAnnotationComposer({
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

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<bool> get countForWorkHours => $composableBuilder(
    column: $table.countForWorkHours,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDefault =>
      $composableBuilder(column: $table.isDefault, builder: (column) => column);

  GeneratedColumn<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  Expression<T> activityPoliciesRefs<T extends Object>(
    Expression<T> Function($$ActivityPoliciesTableAnnotationComposer a) f,
  ) {
    final $$ActivityPoliciesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.activityPolicies,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActivityPoliciesTableAnnotationComposer(
            $db: $db,
            $table: $db.activityPolicies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> pausePoliciesRefs<T extends Object>(
    Expression<T> Function($$PausePoliciesTableAnnotationComposer a) f,
  ) {
    final $$PausePoliciesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pausePolicies,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PausePoliciesTableAnnotationComposer(
            $db: $db,
            $table: $db.pausePolicies,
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
      getReferencedColumn: (t) => t.categoryId,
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

class $$CategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoriesTable,
          CategoryData,
          $$CategoriesTableFilterComposer,
          $$CategoriesTableOrderingComposer,
          $$CategoriesTableAnnotationComposer,
          $$CategoriesTableCreateCompanionBuilder,
          $$CategoriesTableUpdateCompanionBuilder,
          (CategoryData, $$CategoriesTableReferences),
          CategoryData,
          PrefetchHooks Function({
            bool activityPoliciesRefs,
            bool pausePoliciesRefs,
            bool sessionsRefs,
          })
        > {
  $$CategoriesTableTableManager(_$AppDatabase db, $CategoriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> icon = const Value.absent(),
                Value<bool> countForWorkHours = const Value.absent(),
                Value<bool> isDefault = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoriesCompanion(
                id: id,
                name: name,
                icon: icon,
                countForWorkHours: countForWorkHours,
                isDefault: isDefault,
                isArchived: isArchived,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String icon,
                required bool countForWorkHours,
                Value<bool> isDefault = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoriesCompanion.insert(
                id: id,
                name: name,
                icon: icon,
                countForWorkHours: countForWorkHours,
                isDefault: isDefault,
                isArchived: isArchived,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                activityPoliciesRefs = false,
                pausePoliciesRefs = false,
                sessionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (activityPoliciesRefs) db.activityPolicies,
                    if (pausePoliciesRefs) db.pausePolicies,
                    if (sessionsRefs) db.sessions,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (activityPoliciesRefs)
                        await $_getPrefetchedData<
                          CategoryData,
                          $CategoriesTable,
                          ActivityPolicy
                        >(
                          currentTable: table,
                          referencedTable: $$CategoriesTableReferences
                              ._activityPoliciesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CategoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).activityPoliciesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.categoryId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (pausePoliciesRefs)
                        await $_getPrefetchedData<
                          CategoryData,
                          $CategoriesTable,
                          PausePolicy
                        >(
                          currentTable: table,
                          referencedTable: $$CategoriesTableReferences
                              ._pausePoliciesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CategoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).pausePoliciesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.categoryId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (sessionsRefs)
                        await $_getPrefetchedData<
                          CategoryData,
                          $CategoriesTable,
                          SessionData
                        >(
                          currentTable: table,
                          referencedTable: $$CategoriesTableReferences
                              ._sessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CategoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).sessionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.categoryId == item.id,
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

typedef $$CategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoriesTable,
      CategoryData,
      $$CategoriesTableFilterComposer,
      $$CategoriesTableOrderingComposer,
      $$CategoriesTableAnnotationComposer,
      $$CategoriesTableCreateCompanionBuilder,
      $$CategoriesTableUpdateCompanionBuilder,
      (CategoryData, $$CategoriesTableReferences),
      CategoryData,
      PrefetchHooks Function({
        bool activityPoliciesRefs,
        bool pausePoliciesRefs,
        bool sessionsRefs,
      })
    >;
typedef $$ActivityPoliciesTableCreateCompanionBuilder =
    ActivityPoliciesCompanion Function({
      required String id,
      required String categoryId,
      Value<int> targetSessionDuration,
      Value<int> targetDailyDuration,
      Value<bool> allowOvertime,
      Value<bool> autoClosePause,
      Value<bool> notificationsEnabled,
      Value<int> rowid,
    });
typedef $$ActivityPoliciesTableUpdateCompanionBuilder =
    ActivityPoliciesCompanion Function({
      Value<String> id,
      Value<String> categoryId,
      Value<int> targetSessionDuration,
      Value<int> targetDailyDuration,
      Value<bool> allowOvertime,
      Value<bool> autoClosePause,
      Value<bool> notificationsEnabled,
      Value<int> rowid,
    });

final class $$ActivityPoliciesTableReferences
    extends
        BaseReferences<_$AppDatabase, $ActivityPoliciesTable, ActivityPolicy> {
  $$ActivityPoliciesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CategoriesTable _categoryIdTable(_$AppDatabase db) => db.categories
      .createAlias('activity_policies__category_id__categories__id');

  $$CategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<String>('category_id')!;

    final manager = $$CategoriesTableTableManager(
      $_db,
      $_db.categories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ActivityPoliciesTableFilterComposer
    extends Composer<_$AppDatabase, $ActivityPoliciesTable> {
  $$ActivityPoliciesTableFilterComposer({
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

  ColumnFilters<int> get targetSessionDuration => $composableBuilder(
    column: $table.targetSessionDuration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetDailyDuration => $composableBuilder(
    column: $table.targetDailyDuration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get allowOvertime => $composableBuilder(
    column: $table.allowOvertime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get autoClosePause => $composableBuilder(
    column: $table.autoClosePause,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnFilters(column),
  );

  $$CategoriesTableFilterComposer get categoryId {
    final $$CategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableFilterComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ActivityPoliciesTableOrderingComposer
    extends Composer<_$AppDatabase, $ActivityPoliciesTable> {
  $$ActivityPoliciesTableOrderingComposer({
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

  ColumnOrderings<int> get targetSessionDuration => $composableBuilder(
    column: $table.targetSessionDuration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetDailyDuration => $composableBuilder(
    column: $table.targetDailyDuration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get allowOvertime => $composableBuilder(
    column: $table.allowOvertime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get autoClosePause => $composableBuilder(
    column: $table.autoClosePause,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  $$CategoriesTableOrderingComposer get categoryId {
    final $$CategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ActivityPoliciesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ActivityPoliciesTable> {
  $$ActivityPoliciesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get targetSessionDuration => $composableBuilder(
    column: $table.targetSessionDuration,
    builder: (column) => column,
  );

  GeneratedColumn<int> get targetDailyDuration => $composableBuilder(
    column: $table.targetDailyDuration,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get allowOvertime => $composableBuilder(
    column: $table.allowOvertime,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get autoClosePause => $composableBuilder(
    column: $table.autoClosePause,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => column,
  );

  $$CategoriesTableAnnotationComposer get categoryId {
    final $$CategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ActivityPoliciesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ActivityPoliciesTable,
          ActivityPolicy,
          $$ActivityPoliciesTableFilterComposer,
          $$ActivityPoliciesTableOrderingComposer,
          $$ActivityPoliciesTableAnnotationComposer,
          $$ActivityPoliciesTableCreateCompanionBuilder,
          $$ActivityPoliciesTableUpdateCompanionBuilder,
          (ActivityPolicy, $$ActivityPoliciesTableReferences),
          ActivityPolicy,
          PrefetchHooks Function({bool categoryId})
        > {
  $$ActivityPoliciesTableTableManager(
    _$AppDatabase db,
    $ActivityPoliciesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActivityPoliciesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ActivityPoliciesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ActivityPoliciesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> categoryId = const Value.absent(),
                Value<int> targetSessionDuration = const Value.absent(),
                Value<int> targetDailyDuration = const Value.absent(),
                Value<bool> allowOvertime = const Value.absent(),
                Value<bool> autoClosePause = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ActivityPoliciesCompanion(
                id: id,
                categoryId: categoryId,
                targetSessionDuration: targetSessionDuration,
                targetDailyDuration: targetDailyDuration,
                allowOvertime: allowOvertime,
                autoClosePause: autoClosePause,
                notificationsEnabled: notificationsEnabled,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String categoryId,
                Value<int> targetSessionDuration = const Value.absent(),
                Value<int> targetDailyDuration = const Value.absent(),
                Value<bool> allowOvertime = const Value.absent(),
                Value<bool> autoClosePause = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ActivityPoliciesCompanion.insert(
                id: id,
                categoryId: categoryId,
                targetSessionDuration: targetSessionDuration,
                targetDailyDuration: targetDailyDuration,
                allowOvertime: allowOvertime,
                autoClosePause: autoClosePause,
                notificationsEnabled: notificationsEnabled,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ActivityPoliciesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({categoryId = false}) {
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
                    if (categoryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.categoryId,
                                referencedTable:
                                    $$ActivityPoliciesTableReferences
                                        ._categoryIdTable(db),
                                referencedColumn:
                                    $$ActivityPoliciesTableReferences
                                        ._categoryIdTable(db)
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

typedef $$ActivityPoliciesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ActivityPoliciesTable,
      ActivityPolicy,
      $$ActivityPoliciesTableFilterComposer,
      $$ActivityPoliciesTableOrderingComposer,
      $$ActivityPoliciesTableAnnotationComposer,
      $$ActivityPoliciesTableCreateCompanionBuilder,
      $$ActivityPoliciesTableUpdateCompanionBuilder,
      (ActivityPolicy, $$ActivityPoliciesTableReferences),
      ActivityPolicy,
      PrefetchHooks Function({bool categoryId})
    >;
typedef $$PausePoliciesTableCreateCompanionBuilder =
    PausePoliciesCompanion Function({
      required String id,
      required String categoryId,
      required String name,
      Value<int> maxDuration,
      Value<int> warningBeforeEnd,
      Value<int> warningAfterExceeded,
      Value<bool> autoClose,
      Value<bool> countAsWorkTime,
      Value<bool> isEnabled,
      Value<int> sortOrder,
      Value<String?> icon,
      Value<int?> color,
      Value<int> rowid,
    });
typedef $$PausePoliciesTableUpdateCompanionBuilder =
    PausePoliciesCompanion Function({
      Value<String> id,
      Value<String> categoryId,
      Value<String> name,
      Value<int> maxDuration,
      Value<int> warningBeforeEnd,
      Value<int> warningAfterExceeded,
      Value<bool> autoClose,
      Value<bool> countAsWorkTime,
      Value<bool> isEnabled,
      Value<int> sortOrder,
      Value<String?> icon,
      Value<int?> color,
      Value<int> rowid,
    });

final class $$PausePoliciesTableReferences
    extends BaseReferences<_$AppDatabase, $PausePoliciesTable, PausePolicy> {
  $$PausePoliciesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CategoriesTable _categoryIdTable(_$AppDatabase db) =>
      db.categories.createAlias('pause_policies__category_id__categories__id');

  $$CategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<String>('category_id')!;

    final manager = $$CategoriesTableTableManager(
      $_db,
      $_db.categories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PausesTable, List<PauseData>> _pausesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.pauses,
    aliasName: 'pause_policies__id__pauses__pause_policy_id',
  );

  $$PausesTableProcessedTableManager get pausesRefs {
    final manager = $$PausesTableTableManager(
      $_db,
      $_db.pauses,
    ).filter((f) => f.pausePolicyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pausesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PausePoliciesTableFilterComposer
    extends Composer<_$AppDatabase, $PausePoliciesTable> {
  $$PausePoliciesTableFilterComposer({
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

  ColumnFilters<int> get maxDuration => $composableBuilder(
    column: $table.maxDuration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get warningBeforeEnd => $composableBuilder(
    column: $table.warningBeforeEnd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get warningAfterExceeded => $composableBuilder(
    column: $table.warningAfterExceeded,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get autoClose => $composableBuilder(
    column: $table.autoClose,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get countAsWorkTime => $composableBuilder(
    column: $table.countAsWorkTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  $$CategoriesTableFilterComposer get categoryId {
    final $$CategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableFilterComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> pausesRefs(
    Expression<bool> Function($$PausesTableFilterComposer f) f,
  ) {
    final $$PausesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pauses,
      getReferencedColumn: (t) => t.pausePolicyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PausesTableFilterComposer(
            $db: $db,
            $table: $db.pauses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PausePoliciesTableOrderingComposer
    extends Composer<_$AppDatabase, $PausePoliciesTable> {
  $$PausePoliciesTableOrderingComposer({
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

  ColumnOrderings<int> get maxDuration => $composableBuilder(
    column: $table.maxDuration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get warningBeforeEnd => $composableBuilder(
    column: $table.warningBeforeEnd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get warningAfterExceeded => $composableBuilder(
    column: $table.warningAfterExceeded,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get autoClose => $composableBuilder(
    column: $table.autoClose,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get countAsWorkTime => $composableBuilder(
    column: $table.countAsWorkTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  $$CategoriesTableOrderingComposer get categoryId {
    final $$CategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PausePoliciesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PausePoliciesTable> {
  $$PausePoliciesTableAnnotationComposer({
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

  GeneratedColumn<int> get maxDuration => $composableBuilder(
    column: $table.maxDuration,
    builder: (column) => column,
  );

  GeneratedColumn<int> get warningBeforeEnd => $composableBuilder(
    column: $table.warningBeforeEnd,
    builder: (column) => column,
  );

  GeneratedColumn<int> get warningAfterExceeded => $composableBuilder(
    column: $table.warningAfterExceeded,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get autoClose =>
      $composableBuilder(column: $table.autoClose, builder: (column) => column);

  GeneratedColumn<bool> get countAsWorkTime => $composableBuilder(
    column: $table.countAsWorkTime,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isEnabled =>
      $composableBuilder(column: $table.isEnabled, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  $$CategoriesTableAnnotationComposer get categoryId {
    final $$CategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> pausesRefs<T extends Object>(
    Expression<T> Function($$PausesTableAnnotationComposer a) f,
  ) {
    final $$PausesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pauses,
      getReferencedColumn: (t) => t.pausePolicyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PausesTableAnnotationComposer(
            $db: $db,
            $table: $db.pauses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PausePoliciesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PausePoliciesTable,
          PausePolicy,
          $$PausePoliciesTableFilterComposer,
          $$PausePoliciesTableOrderingComposer,
          $$PausePoliciesTableAnnotationComposer,
          $$PausePoliciesTableCreateCompanionBuilder,
          $$PausePoliciesTableUpdateCompanionBuilder,
          (PausePolicy, $$PausePoliciesTableReferences),
          PausePolicy,
          PrefetchHooks Function({bool categoryId, bool pausesRefs})
        > {
  $$PausePoliciesTableTableManager(_$AppDatabase db, $PausePoliciesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PausePoliciesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PausePoliciesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PausePoliciesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> categoryId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> maxDuration = const Value.absent(),
                Value<int> warningBeforeEnd = const Value.absent(),
                Value<int> warningAfterExceeded = const Value.absent(),
                Value<bool> autoClose = const Value.absent(),
                Value<bool> countAsWorkTime = const Value.absent(),
                Value<bool> isEnabled = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<int?> color = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PausePoliciesCompanion(
                id: id,
                categoryId: categoryId,
                name: name,
                maxDuration: maxDuration,
                warningBeforeEnd: warningBeforeEnd,
                warningAfterExceeded: warningAfterExceeded,
                autoClose: autoClose,
                countAsWorkTime: countAsWorkTime,
                isEnabled: isEnabled,
                sortOrder: sortOrder,
                icon: icon,
                color: color,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String categoryId,
                required String name,
                Value<int> maxDuration = const Value.absent(),
                Value<int> warningBeforeEnd = const Value.absent(),
                Value<int> warningAfterExceeded = const Value.absent(),
                Value<bool> autoClose = const Value.absent(),
                Value<bool> countAsWorkTime = const Value.absent(),
                Value<bool> isEnabled = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<int?> color = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PausePoliciesCompanion.insert(
                id: id,
                categoryId: categoryId,
                name: name,
                maxDuration: maxDuration,
                warningBeforeEnd: warningBeforeEnd,
                warningAfterExceeded: warningAfterExceeded,
                autoClose: autoClose,
                countAsWorkTime: countAsWorkTime,
                isEnabled: isEnabled,
                sortOrder: sortOrder,
                icon: icon,
                color: color,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PausePoliciesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({categoryId = false, pausesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (pausesRefs) db.pauses],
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
                    if (categoryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.categoryId,
                                referencedTable: $$PausePoliciesTableReferences
                                    ._categoryIdTable(db),
                                referencedColumn: $$PausePoliciesTableReferences
                                    ._categoryIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (pausesRefs)
                    await $_getPrefetchedData<
                      PausePolicy,
                      $PausePoliciesTable,
                      PauseData
                    >(
                      currentTable: table,
                      referencedTable: $$PausePoliciesTableReferences
                          ._pausesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$PausePoliciesTableReferences(
                            db,
                            table,
                            p0,
                          ).pausesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.pausePolicyId == item.id,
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

typedef $$PausePoliciesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PausePoliciesTable,
      PausePolicy,
      $$PausePoliciesTableFilterComposer,
      $$PausePoliciesTableOrderingComposer,
      $$PausePoliciesTableAnnotationComposer,
      $$PausePoliciesTableCreateCompanionBuilder,
      $$PausePoliciesTableUpdateCompanionBuilder,
      (PausePolicy, $$PausePoliciesTableReferences),
      PausePolicy,
      PrefetchHooks Function({bool categoryId, bool pausesRefs})
    >;
typedef $$SessionsTableCreateCompanionBuilder =
    SessionsCompanion Function({
      required String id,
      required String categoryId,
      required DateTime startTime,
      Value<DateTime?> endTime,
      Value<String?> observation,
      Value<int> rowid,
    });
typedef $$SessionsTableUpdateCompanionBuilder =
    SessionsCompanion Function({
      Value<String> id,
      Value<String> categoryId,
      Value<DateTime> startTime,
      Value<DateTime?> endTime,
      Value<String?> observation,
      Value<int> rowid,
    });

final class $$SessionsTableReferences
    extends BaseReferences<_$AppDatabase, $SessionsTable, SessionData> {
  $$SessionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CategoriesTable _categoryIdTable(_$AppDatabase db) =>
      db.categories.createAlias('sessions__category_id__categories__id');

  $$CategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<String>('category_id')!;

    final manager = $$CategoriesTableTableManager(
      $_db,
      $_db.categories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PausesTable, List<PauseData>> _pausesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.pauses,
    aliasName: 'sessions__id__pauses__session_id',
  );

  $$PausesTableProcessedTableManager get pausesRefs {
    final manager = $$PausesTableTableManager(
      $_db,
      $_db.pauses,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pausesRefsTable($_db));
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

  ColumnFilters<DateTime> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observation => $composableBuilder(
    column: $table.observation,
    builder: (column) => ColumnFilters(column),
  );

  $$CategoriesTableFilterComposer get categoryId {
    final $$CategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableFilterComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> pausesRefs(
    Expression<bool> Function($$PausesTableFilterComposer f) f,
  ) {
    final $$PausesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pauses,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PausesTableFilterComposer(
            $db: $db,
            $table: $db.pauses,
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

  ColumnOrderings<DateTime> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observation => $composableBuilder(
    column: $table.observation,
    builder: (column) => ColumnOrderings(column),
  );

  $$CategoriesTableOrderingComposer get categoryId {
    final $$CategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.categories,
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

  GeneratedColumn<DateTime> get startTime =>
      $composableBuilder(column: $table.startTime, builder: (column) => column);

  GeneratedColumn<DateTime> get endTime =>
      $composableBuilder(column: $table.endTime, builder: (column) => column);

  GeneratedColumn<String> get observation => $composableBuilder(
    column: $table.observation,
    builder: (column) => column,
  );

  $$CategoriesTableAnnotationComposer get categoryId {
    final $$CategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> pausesRefs<T extends Object>(
    Expression<T> Function($$PausesTableAnnotationComposer a) f,
  ) {
    final $$PausesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pauses,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PausesTableAnnotationComposer(
            $db: $db,
            $table: $db.pauses,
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
          SessionData,
          $$SessionsTableFilterComposer,
          $$SessionsTableOrderingComposer,
          $$SessionsTableAnnotationComposer,
          $$SessionsTableCreateCompanionBuilder,
          $$SessionsTableUpdateCompanionBuilder,
          (SessionData, $$SessionsTableReferences),
          SessionData,
          PrefetchHooks Function({bool categoryId, bool pausesRefs})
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
                Value<String> categoryId = const Value.absent(),
                Value<DateTime> startTime = const Value.absent(),
                Value<DateTime?> endTime = const Value.absent(),
                Value<String?> observation = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionsCompanion(
                id: id,
                categoryId: categoryId,
                startTime: startTime,
                endTime: endTime,
                observation: observation,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String categoryId,
                required DateTime startTime,
                Value<DateTime?> endTime = const Value.absent(),
                Value<String?> observation = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionsCompanion.insert(
                id: id,
                categoryId: categoryId,
                startTime: startTime,
                endTime: endTime,
                observation: observation,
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
          prefetchHooksCallback: ({categoryId = false, pausesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (pausesRefs) db.pauses],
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
                    if (categoryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.categoryId,
                                referencedTable: $$SessionsTableReferences
                                    ._categoryIdTable(db),
                                referencedColumn: $$SessionsTableReferences
                                    ._categoryIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (pausesRefs)
                    await $_getPrefetchedData<
                      SessionData,
                      $SessionsTable,
                      PauseData
                    >(
                      currentTable: table,
                      referencedTable: $$SessionsTableReferences
                          ._pausesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$SessionsTableReferences(db, table, p0).pausesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.sessionId == item.id),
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
      SessionData,
      $$SessionsTableFilterComposer,
      $$SessionsTableOrderingComposer,
      $$SessionsTableAnnotationComposer,
      $$SessionsTableCreateCompanionBuilder,
      $$SessionsTableUpdateCompanionBuilder,
      (SessionData, $$SessionsTableReferences),
      SessionData,
      PrefetchHooks Function({bool categoryId, bool pausesRefs})
    >;
typedef $$PausesTableCreateCompanionBuilder =
    PausesCompanion Function({
      required String id,
      required String sessionId,
      required String pausePolicyId,
      required DateTime startTime,
      Value<DateTime?> endTime,
      Value<bool> countAsWorkTime,
      Value<int> rowid,
    });
typedef $$PausesTableUpdateCompanionBuilder =
    PausesCompanion Function({
      Value<String> id,
      Value<String> sessionId,
      Value<String> pausePolicyId,
      Value<DateTime> startTime,
      Value<DateTime?> endTime,
      Value<bool> countAsWorkTime,
      Value<int> rowid,
    });

final class $$PausesTableReferences
    extends BaseReferences<_$AppDatabase, $PausesTable, PauseData> {
  $$PausesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SessionsTable _sessionIdTable(_$AppDatabase db) =>
      db.sessions.createAlias('pauses__session_id__sessions__id');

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

  static $PausePoliciesTable _pausePolicyIdTable(_$AppDatabase db) => db
      .pausePolicies
      .createAlias('pauses__pause_policy_id__pause_policies__id');

  $$PausePoliciesTableProcessedTableManager get pausePolicyId {
    final $_column = $_itemColumn<String>('pause_policy_id')!;

    final manager = $$PausePoliciesTableTableManager(
      $_db,
      $_db.pausePolicies,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pausePolicyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PausesTableFilterComposer
    extends Composer<_$AppDatabase, $PausesTable> {
  $$PausesTableFilterComposer({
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

  ColumnFilters<DateTime> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get countAsWorkTime => $composableBuilder(
    column: $table.countAsWorkTime,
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

  $$PausePoliciesTableFilterComposer get pausePolicyId {
    final $$PausePoliciesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pausePolicyId,
      referencedTable: $db.pausePolicies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PausePoliciesTableFilterComposer(
            $db: $db,
            $table: $db.pausePolicies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PausesTableOrderingComposer
    extends Composer<_$AppDatabase, $PausesTable> {
  $$PausesTableOrderingComposer({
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

  ColumnOrderings<DateTime> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get countAsWorkTime => $composableBuilder(
    column: $table.countAsWorkTime,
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

  $$PausePoliciesTableOrderingComposer get pausePolicyId {
    final $$PausePoliciesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pausePolicyId,
      referencedTable: $db.pausePolicies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PausePoliciesTableOrderingComposer(
            $db: $db,
            $table: $db.pausePolicies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PausesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PausesTable> {
  $$PausesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startTime =>
      $composableBuilder(column: $table.startTime, builder: (column) => column);

  GeneratedColumn<DateTime> get endTime =>
      $composableBuilder(column: $table.endTime, builder: (column) => column);

  GeneratedColumn<bool> get countAsWorkTime => $composableBuilder(
    column: $table.countAsWorkTime,
    builder: (column) => column,
  );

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

  $$PausePoliciesTableAnnotationComposer get pausePolicyId {
    final $$PausePoliciesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pausePolicyId,
      referencedTable: $db.pausePolicies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PausePoliciesTableAnnotationComposer(
            $db: $db,
            $table: $db.pausePolicies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PausesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PausesTable,
          PauseData,
          $$PausesTableFilterComposer,
          $$PausesTableOrderingComposer,
          $$PausesTableAnnotationComposer,
          $$PausesTableCreateCompanionBuilder,
          $$PausesTableUpdateCompanionBuilder,
          (PauseData, $$PausesTableReferences),
          PauseData,
          PrefetchHooks Function({bool sessionId, bool pausePolicyId})
        > {
  $$PausesTableTableManager(_$AppDatabase db, $PausesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PausesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PausesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PausesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> pausePolicyId = const Value.absent(),
                Value<DateTime> startTime = const Value.absent(),
                Value<DateTime?> endTime = const Value.absent(),
                Value<bool> countAsWorkTime = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PausesCompanion(
                id: id,
                sessionId: sessionId,
                pausePolicyId: pausePolicyId,
                startTime: startTime,
                endTime: endTime,
                countAsWorkTime: countAsWorkTime,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String sessionId,
                required String pausePolicyId,
                required DateTime startTime,
                Value<DateTime?> endTime = const Value.absent(),
                Value<bool> countAsWorkTime = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PausesCompanion.insert(
                id: id,
                sessionId: sessionId,
                pausePolicyId: pausePolicyId,
                startTime: startTime,
                endTime: endTime,
                countAsWorkTime: countAsWorkTime,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$PausesTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({sessionId = false, pausePolicyId = false}) {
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
                    if (sessionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sessionId,
                                referencedTable: $$PausesTableReferences
                                    ._sessionIdTable(db),
                                referencedColumn: $$PausesTableReferences
                                    ._sessionIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (pausePolicyId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.pausePolicyId,
                                referencedTable: $$PausesTableReferences
                                    ._pausePolicyIdTable(db),
                                referencedColumn: $$PausesTableReferences
                                    ._pausePolicyIdTable(db)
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

typedef $$PausesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PausesTable,
      PauseData,
      $$PausesTableFilterComposer,
      $$PausesTableOrderingComposer,
      $$PausesTableAnnotationComposer,
      $$PausesTableCreateCompanionBuilder,
      $$PausesTableUpdateCompanionBuilder,
      (PauseData, $$PausesTableReferences),
      PauseData,
      PrefetchHooks Function({bool sessionId, bool pausePolicyId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$ActivityPoliciesTableTableManager get activityPolicies =>
      $$ActivityPoliciesTableTableManager(_db, _db.activityPolicies);
  $$PausePoliciesTableTableManager get pausePolicies =>
      $$PausePoliciesTableTableManager(_db, _db.pausePolicies);
  $$SessionsTableTableManager get sessions =>
      $$SessionsTableTableManager(_db, _db.sessions);
  $$PausesTableTableManager get pauses =>
      $$PausesTableTableManager(_db, _db.pauses);
}
