// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $FoldersTable extends Folders with TableInfo<$FoldersTable, Folder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoldersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _pathMeta = const VerificationMeta('path');
  @override
  late final GeneratedColumn<String> path = GeneratedColumn<String>(
    'path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _aliasMeta = const VerificationMeta('alias');
  @override
  late final GeneratedColumn<String> alias = GeneratedColumn<String>(
    'alias',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _groupNameMeta = const VerificationMeta(
    'groupName',
  );
  @override
  late final GeneratedColumn<String> groupName = GeneratedColumn<String>(
    'group_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _securityScopedBookmarkMeta =
      const VerificationMeta('securityScopedBookmark');
  @override
  late final GeneratedColumn<String> securityScopedBookmark =
      GeneratedColumn<String>(
        'security_scoped_bookmark',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _isPrivateMeta = const VerificationMeta(
    'isPrivate',
  );
  @override
  late final GeneratedColumn<bool> isPrivate = GeneratedColumn<bool>(
    'is_private',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_private" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<DateTime> addedAt = GeneratedColumn<DateTime>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    path,
    alias,
    groupName,
    securityScopedBookmark,
    isPrivate,
    addedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'folders';
  @override
  VerificationContext validateIntegrity(
    Insertable<Folder> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('path')) {
      context.handle(
        _pathMeta,
        path.isAcceptableOrUnknown(data['path']!, _pathMeta),
      );
    } else if (isInserting) {
      context.missing(_pathMeta);
    }
    if (data.containsKey('alias')) {
      context.handle(
        _aliasMeta,
        alias.isAcceptableOrUnknown(data['alias']!, _aliasMeta),
      );
    }
    if (data.containsKey('group_name')) {
      context.handle(
        _groupNameMeta,
        groupName.isAcceptableOrUnknown(data['group_name']!, _groupNameMeta),
      );
    }
    if (data.containsKey('security_scoped_bookmark')) {
      context.handle(
        _securityScopedBookmarkMeta,
        securityScopedBookmark.isAcceptableOrUnknown(
          data['security_scoped_bookmark']!,
          _securityScopedBookmarkMeta,
        ),
      );
    }
    if (data.containsKey('is_private')) {
      context.handle(
        _isPrivateMeta,
        isPrivate.isAcceptableOrUnknown(data['is_private']!, _isPrivateMeta),
      );
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Folder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Folder(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      path: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}path'],
      )!,
      alias: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alias'],
      ),
      groupName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_name'],
      ),
      securityScopedBookmark: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}security_scoped_bookmark'],
      ),
      isPrivate: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_private'],
      )!,
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}added_at'],
      )!,
    );
  }

  @override
  $FoldersTable createAlias(String alias) {
    return $FoldersTable(attachedDatabase, alias);
  }
}

class Folder extends DataClass implements Insertable<Folder> {
  final int id;
  final String path;
  final String? alias;
  final String? groupName;
  final String? securityScopedBookmark;
  final bool isPrivate;
  final DateTime addedAt;
  const Folder({
    required this.id,
    required this.path,
    this.alias,
    this.groupName,
    this.securityScopedBookmark,
    required this.isPrivate,
    required this.addedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['path'] = Variable<String>(path);
    if (!nullToAbsent || alias != null) {
      map['alias'] = Variable<String>(alias);
    }
    if (!nullToAbsent || groupName != null) {
      map['group_name'] = Variable<String>(groupName);
    }
    if (!nullToAbsent || securityScopedBookmark != null) {
      map['security_scoped_bookmark'] = Variable<String>(
        securityScopedBookmark,
      );
    }
    map['is_private'] = Variable<bool>(isPrivate);
    map['added_at'] = Variable<DateTime>(addedAt);
    return map;
  }

  FoldersCompanion toCompanion(bool nullToAbsent) {
    return FoldersCompanion(
      id: Value(id),
      path: Value(path),
      alias: alias == null && nullToAbsent
          ? const Value.absent()
          : Value(alias),
      groupName: groupName == null && nullToAbsent
          ? const Value.absent()
          : Value(groupName),
      securityScopedBookmark: securityScopedBookmark == null && nullToAbsent
          ? const Value.absent()
          : Value(securityScopedBookmark),
      isPrivate: Value(isPrivate),
      addedAt: Value(addedAt),
    );
  }

  factory Folder.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Folder(
      id: serializer.fromJson<int>(json['id']),
      path: serializer.fromJson<String>(json['path']),
      alias: serializer.fromJson<String?>(json['alias']),
      groupName: serializer.fromJson<String?>(json['groupName']),
      securityScopedBookmark: serializer.fromJson<String?>(
        json['securityScopedBookmark'],
      ),
      isPrivate: serializer.fromJson<bool>(json['isPrivate']),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'path': serializer.toJson<String>(path),
      'alias': serializer.toJson<String?>(alias),
      'groupName': serializer.toJson<String?>(groupName),
      'securityScopedBookmark': serializer.toJson<String?>(
        securityScopedBookmark,
      ),
      'isPrivate': serializer.toJson<bool>(isPrivate),
      'addedAt': serializer.toJson<DateTime>(addedAt),
    };
  }

  Folder copyWith({
    int? id,
    String? path,
    Value<String?> alias = const Value.absent(),
    Value<String?> groupName = const Value.absent(),
    Value<String?> securityScopedBookmark = const Value.absent(),
    bool? isPrivate,
    DateTime? addedAt,
  }) => Folder(
    id: id ?? this.id,
    path: path ?? this.path,
    alias: alias.present ? alias.value : this.alias,
    groupName: groupName.present ? groupName.value : this.groupName,
    securityScopedBookmark: securityScopedBookmark.present
        ? securityScopedBookmark.value
        : this.securityScopedBookmark,
    isPrivate: isPrivate ?? this.isPrivate,
    addedAt: addedAt ?? this.addedAt,
  );
  Folder copyWithCompanion(FoldersCompanion data) {
    return Folder(
      id: data.id.present ? data.id.value : this.id,
      path: data.path.present ? data.path.value : this.path,
      alias: data.alias.present ? data.alias.value : this.alias,
      groupName: data.groupName.present ? data.groupName.value : this.groupName,
      securityScopedBookmark: data.securityScopedBookmark.present
          ? data.securityScopedBookmark.value
          : this.securityScopedBookmark,
      isPrivate: data.isPrivate.present ? data.isPrivate.value : this.isPrivate,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Folder(')
          ..write('id: $id, ')
          ..write('path: $path, ')
          ..write('alias: $alias, ')
          ..write('groupName: $groupName, ')
          ..write('securityScopedBookmark: $securityScopedBookmark, ')
          ..write('isPrivate: $isPrivate, ')
          ..write('addedAt: $addedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    path,
    alias,
    groupName,
    securityScopedBookmark,
    isPrivate,
    addedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Folder &&
          other.id == this.id &&
          other.path == this.path &&
          other.alias == this.alias &&
          other.groupName == this.groupName &&
          other.securityScopedBookmark == this.securityScopedBookmark &&
          other.isPrivate == this.isPrivate &&
          other.addedAt == this.addedAt);
}

class FoldersCompanion extends UpdateCompanion<Folder> {
  final Value<int> id;
  final Value<String> path;
  final Value<String?> alias;
  final Value<String?> groupName;
  final Value<String?> securityScopedBookmark;
  final Value<bool> isPrivate;
  final Value<DateTime> addedAt;
  const FoldersCompanion({
    this.id = const Value.absent(),
    this.path = const Value.absent(),
    this.alias = const Value.absent(),
    this.groupName = const Value.absent(),
    this.securityScopedBookmark = const Value.absent(),
    this.isPrivate = const Value.absent(),
    this.addedAt = const Value.absent(),
  });
  FoldersCompanion.insert({
    this.id = const Value.absent(),
    required String path,
    this.alias = const Value.absent(),
    this.groupName = const Value.absent(),
    this.securityScopedBookmark = const Value.absent(),
    this.isPrivate = const Value.absent(),
    this.addedAt = const Value.absent(),
  }) : path = Value(path);
  static Insertable<Folder> custom({
    Expression<int>? id,
    Expression<String>? path,
    Expression<String>? alias,
    Expression<String>? groupName,
    Expression<String>? securityScopedBookmark,
    Expression<bool>? isPrivate,
    Expression<DateTime>? addedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (path != null) 'path': path,
      if (alias != null) 'alias': alias,
      if (groupName != null) 'group_name': groupName,
      if (securityScopedBookmark != null)
        'security_scoped_bookmark': securityScopedBookmark,
      if (isPrivate != null) 'is_private': isPrivate,
      if (addedAt != null) 'added_at': addedAt,
    });
  }

  FoldersCompanion copyWith({
    Value<int>? id,
    Value<String>? path,
    Value<String?>? alias,
    Value<String?>? groupName,
    Value<String?>? securityScopedBookmark,
    Value<bool>? isPrivate,
    Value<DateTime>? addedAt,
  }) {
    return FoldersCompanion(
      id: id ?? this.id,
      path: path ?? this.path,
      alias: alias ?? this.alias,
      groupName: groupName ?? this.groupName,
      securityScopedBookmark:
          securityScopedBookmark ?? this.securityScopedBookmark,
      isPrivate: isPrivate ?? this.isPrivate,
      addedAt: addedAt ?? this.addedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (path.present) {
      map['path'] = Variable<String>(path.value);
    }
    if (alias.present) {
      map['alias'] = Variable<String>(alias.value);
    }
    if (groupName.present) {
      map['group_name'] = Variable<String>(groupName.value);
    }
    if (securityScopedBookmark.present) {
      map['security_scoped_bookmark'] = Variable<String>(
        securityScopedBookmark.value,
      );
    }
    if (isPrivate.present) {
      map['is_private'] = Variable<bool>(isPrivate.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoldersCompanion(')
          ..write('id: $id, ')
          ..write('path: $path, ')
          ..write('alias: $alias, ')
          ..write('groupName: $groupName, ')
          ..write('securityScopedBookmark: $securityScopedBookmark, ')
          ..write('isPrivate: $isPrivate, ')
          ..write('addedAt: $addedAt')
          ..write(')'))
        .toString();
  }
}

class $LibraryGroupsTable extends LibraryGroups
    with TableInfo<$LibraryGroupsTable, LibraryGroup> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LibraryGroupsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<DateTime> addedAt = GeneratedColumn<DateTime>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, addedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'library_groups';
  @override
  VerificationContext validateIntegrity(
    Insertable<LibraryGroup> instance, {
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
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LibraryGroup map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LibraryGroup(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}added_at'],
      )!,
    );
  }

  @override
  $LibraryGroupsTable createAlias(String alias) {
    return $LibraryGroupsTable(attachedDatabase, alias);
  }
}

class LibraryGroup extends DataClass implements Insertable<LibraryGroup> {
  final int id;
  final String name;
  final DateTime addedAt;
  const LibraryGroup({
    required this.id,
    required this.name,
    required this.addedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['added_at'] = Variable<DateTime>(addedAt);
    return map;
  }

  LibraryGroupsCompanion toCompanion(bool nullToAbsent) {
    return LibraryGroupsCompanion(
      id: Value(id),
      name: Value(name),
      addedAt: Value(addedAt),
    );
  }

  factory LibraryGroup.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LibraryGroup(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'addedAt': serializer.toJson<DateTime>(addedAt),
    };
  }

  LibraryGroup copyWith({int? id, String? name, DateTime? addedAt}) =>
      LibraryGroup(
        id: id ?? this.id,
        name: name ?? this.name,
        addedAt: addedAt ?? this.addedAt,
      );
  LibraryGroup copyWithCompanion(LibraryGroupsCompanion data) {
    return LibraryGroup(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LibraryGroup(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('addedAt: $addedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, addedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LibraryGroup &&
          other.id == this.id &&
          other.name == this.name &&
          other.addedAt == this.addedAt);
}

class LibraryGroupsCompanion extends UpdateCompanion<LibraryGroup> {
  final Value<int> id;
  final Value<String> name;
  final Value<DateTime> addedAt;
  const LibraryGroupsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.addedAt = const Value.absent(),
  });
  LibraryGroupsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.addedAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<LibraryGroup> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? addedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (addedAt != null) 'added_at': addedAt,
    });
  }

  LibraryGroupsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<DateTime>? addedAt,
  }) {
    return LibraryGroupsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      addedAt: addedAt ?? this.addedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LibraryGroupsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('addedAt: $addedAt')
          ..write(')'))
        .toString();
  }
}

class $VideosTable extends Videos with TableInfo<$VideosTable, Video> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VideosTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _folderIdMeta = const VerificationMeta(
    'folderId',
  );
  @override
  late final GeneratedColumn<int> folderId = GeneratedColumn<int>(
    'folder_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES folders (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _absolutePathMeta = const VerificationMeta(
    'absolutePath',
  );
  @override
  late final GeneratedColumn<String> absolutePath = GeneratedColumn<String>(
    'absolute_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationMeta = const VerificationMeta(
    'duration',
  );
  @override
  late final GeneratedColumn<int> duration = GeneratedColumn<int>(
    'duration',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _sizeMeta = const VerificationMeta('size');
  @override
  late final GeneratedColumn<int> size = GeneratedColumn<int>(
    'size',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _thumbnailBlobMeta = const VerificationMeta(
    'thumbnailBlob',
  );
  @override
  late final GeneratedColumn<Uint8List> thumbnailBlob =
      GeneratedColumn<Uint8List>(
        'thumbnail_blob',
        aliasedName,
        true,
        type: DriftSqlType.blob,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _metadataJsonMeta = const VerificationMeta(
    'metadataJson',
  );
  @override
  late final GeneratedColumn<String> metadataJson = GeneratedColumn<String>(
    'metadata_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _thumbnailPathMeta = const VerificationMeta(
    'thumbnailPath',
  );
  @override
  late final GeneratedColumn<String> thumbnailPath = GeneratedColumn<String>(
    'thumbnail_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isOfflineMeta = const VerificationMeta(
    'isOffline',
  );
  @override
  late final GeneratedColumn<bool> isOffline = GeneratedColumn<bool>(
    'is_offline',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_offline" IN (0, 1))',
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
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<DateTime> addedAt = GeneratedColumn<DateTime>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _fileCreatedAtMeta = const VerificationMeta(
    'fileCreatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> fileCreatedAt =
      GeneratedColumn<DateTime>(
        'file_created_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _aiProcessedMeta = const VerificationMeta(
    'aiProcessed',
  );
  @override
  late final GeneratedColumn<bool> aiProcessed = GeneratedColumn<bool>(
    'ai_processed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("ai_processed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    folderId,
    absolutePath,
    title,
    duration,
    size,
    thumbnailBlob,
    metadataJson,
    thumbnailPath,
    isOffline,
    isFavorite,
    addedAt,
    fileCreatedAt,
    aiProcessed,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'videos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Video> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('folder_id')) {
      context.handle(
        _folderIdMeta,
        folderId.isAcceptableOrUnknown(data['folder_id']!, _folderIdMeta),
      );
    } else if (isInserting) {
      context.missing(_folderIdMeta);
    }
    if (data.containsKey('absolute_path')) {
      context.handle(
        _absolutePathMeta,
        absolutePath.isAcceptableOrUnknown(
          data['absolute_path']!,
          _absolutePathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_absolutePathMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('duration')) {
      context.handle(
        _durationMeta,
        duration.isAcceptableOrUnknown(data['duration']!, _durationMeta),
      );
    }
    if (data.containsKey('size')) {
      context.handle(
        _sizeMeta,
        size.isAcceptableOrUnknown(data['size']!, _sizeMeta),
      );
    }
    if (data.containsKey('thumbnail_blob')) {
      context.handle(
        _thumbnailBlobMeta,
        thumbnailBlob.isAcceptableOrUnknown(
          data['thumbnail_blob']!,
          _thumbnailBlobMeta,
        ),
      );
    }
    if (data.containsKey('metadata_json')) {
      context.handle(
        _metadataJsonMeta,
        metadataJson.isAcceptableOrUnknown(
          data['metadata_json']!,
          _metadataJsonMeta,
        ),
      );
    }
    if (data.containsKey('thumbnail_path')) {
      context.handle(
        _thumbnailPathMeta,
        thumbnailPath.isAcceptableOrUnknown(
          data['thumbnail_path']!,
          _thumbnailPathMeta,
        ),
      );
    }
    if (data.containsKey('is_offline')) {
      context.handle(
        _isOfflineMeta,
        isOffline.isAcceptableOrUnknown(data['is_offline']!, _isOfflineMeta),
      );
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
        _isFavoriteMeta,
        isFavorite.isAcceptableOrUnknown(data['is_favorite']!, _isFavoriteMeta),
      );
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    }
    if (data.containsKey('file_created_at')) {
      context.handle(
        _fileCreatedAtMeta,
        fileCreatedAt.isAcceptableOrUnknown(
          data['file_created_at']!,
          _fileCreatedAtMeta,
        ),
      );
    }
    if (data.containsKey('ai_processed')) {
      context.handle(
        _aiProcessedMeta,
        aiProcessed.isAcceptableOrUnknown(
          data['ai_processed']!,
          _aiProcessedMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {absolutePath},
  ];
  @override
  Video map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Video(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      folderId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}folder_id'],
      )!,
      absolutePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}absolute_path'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      duration: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration'],
      )!,
      size: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size'],
      )!,
      thumbnailBlob: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}thumbnail_blob'],
      ),
      metadataJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metadata_json'],
      )!,
      thumbnailPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}thumbnail_path'],
      ),
      isOffline: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_offline'],
      )!,
      isFavorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favorite'],
      )!,
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}added_at'],
      )!,
      fileCreatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}file_created_at'],
      ),
      aiProcessed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}ai_processed'],
      )!,
    );
  }

  @override
  $VideosTable createAlias(String alias) {
    return $VideosTable(attachedDatabase, alias);
  }
}

class Video extends DataClass implements Insertable<Video> {
  final int id;
  final int folderId;
  final String absolutePath;
  final String title;
  final int duration;
  final int size;
  final Uint8List? thumbnailBlob;
  final String metadataJson;
  final String? thumbnailPath;
  final bool isOffline;
  final bool isFavorite;
  final DateTime addedAt;
  final DateTime? fileCreatedAt;
  final bool aiProcessed;
  const Video({
    required this.id,
    required this.folderId,
    required this.absolutePath,
    required this.title,
    required this.duration,
    required this.size,
    this.thumbnailBlob,
    required this.metadataJson,
    this.thumbnailPath,
    required this.isOffline,
    required this.isFavorite,
    required this.addedAt,
    this.fileCreatedAt,
    required this.aiProcessed,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['folder_id'] = Variable<int>(folderId);
    map['absolute_path'] = Variable<String>(absolutePath);
    map['title'] = Variable<String>(title);
    map['duration'] = Variable<int>(duration);
    map['size'] = Variable<int>(size);
    if (!nullToAbsent || thumbnailBlob != null) {
      map['thumbnail_blob'] = Variable<Uint8List>(thumbnailBlob);
    }
    map['metadata_json'] = Variable<String>(metadataJson);
    if (!nullToAbsent || thumbnailPath != null) {
      map['thumbnail_path'] = Variable<String>(thumbnailPath);
    }
    map['is_offline'] = Variable<bool>(isOffline);
    map['is_favorite'] = Variable<bool>(isFavorite);
    map['added_at'] = Variable<DateTime>(addedAt);
    if (!nullToAbsent || fileCreatedAt != null) {
      map['file_created_at'] = Variable<DateTime>(fileCreatedAt);
    }
    map['ai_processed'] = Variable<bool>(aiProcessed);
    return map;
  }

  VideosCompanion toCompanion(bool nullToAbsent) {
    return VideosCompanion(
      id: Value(id),
      folderId: Value(folderId),
      absolutePath: Value(absolutePath),
      title: Value(title),
      duration: Value(duration),
      size: Value(size),
      thumbnailBlob: thumbnailBlob == null && nullToAbsent
          ? const Value.absent()
          : Value(thumbnailBlob),
      metadataJson: Value(metadataJson),
      thumbnailPath: thumbnailPath == null && nullToAbsent
          ? const Value.absent()
          : Value(thumbnailPath),
      isOffline: Value(isOffline),
      isFavorite: Value(isFavorite),
      addedAt: Value(addedAt),
      fileCreatedAt: fileCreatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(fileCreatedAt),
      aiProcessed: Value(aiProcessed),
    );
  }

  factory Video.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Video(
      id: serializer.fromJson<int>(json['id']),
      folderId: serializer.fromJson<int>(json['folderId']),
      absolutePath: serializer.fromJson<String>(json['absolutePath']),
      title: serializer.fromJson<String>(json['title']),
      duration: serializer.fromJson<int>(json['duration']),
      size: serializer.fromJson<int>(json['size']),
      thumbnailBlob: serializer.fromJson<Uint8List?>(json['thumbnailBlob']),
      metadataJson: serializer.fromJson<String>(json['metadataJson']),
      thumbnailPath: serializer.fromJson<String?>(json['thumbnailPath']),
      isOffline: serializer.fromJson<bool>(json['isOffline']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
      fileCreatedAt: serializer.fromJson<DateTime?>(json['fileCreatedAt']),
      aiProcessed: serializer.fromJson<bool>(json['aiProcessed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'folderId': serializer.toJson<int>(folderId),
      'absolutePath': serializer.toJson<String>(absolutePath),
      'title': serializer.toJson<String>(title),
      'duration': serializer.toJson<int>(duration),
      'size': serializer.toJson<int>(size),
      'thumbnailBlob': serializer.toJson<Uint8List?>(thumbnailBlob),
      'metadataJson': serializer.toJson<String>(metadataJson),
      'thumbnailPath': serializer.toJson<String?>(thumbnailPath),
      'isOffline': serializer.toJson<bool>(isOffline),
      'isFavorite': serializer.toJson<bool>(isFavorite),
      'addedAt': serializer.toJson<DateTime>(addedAt),
      'fileCreatedAt': serializer.toJson<DateTime?>(fileCreatedAt),
      'aiProcessed': serializer.toJson<bool>(aiProcessed),
    };
  }

  Video copyWith({
    int? id,
    int? folderId,
    String? absolutePath,
    String? title,
    int? duration,
    int? size,
    Value<Uint8List?> thumbnailBlob = const Value.absent(),
    String? metadataJson,
    Value<String?> thumbnailPath = const Value.absent(),
    bool? isOffline,
    bool? isFavorite,
    DateTime? addedAt,
    Value<DateTime?> fileCreatedAt = const Value.absent(),
    bool? aiProcessed,
  }) => Video(
    id: id ?? this.id,
    folderId: folderId ?? this.folderId,
    absolutePath: absolutePath ?? this.absolutePath,
    title: title ?? this.title,
    duration: duration ?? this.duration,
    size: size ?? this.size,
    thumbnailBlob: thumbnailBlob.present
        ? thumbnailBlob.value
        : this.thumbnailBlob,
    metadataJson: metadataJson ?? this.metadataJson,
    thumbnailPath: thumbnailPath.present
        ? thumbnailPath.value
        : this.thumbnailPath,
    isOffline: isOffline ?? this.isOffline,
    isFavorite: isFavorite ?? this.isFavorite,
    addedAt: addedAt ?? this.addedAt,
    fileCreatedAt: fileCreatedAt.present
        ? fileCreatedAt.value
        : this.fileCreatedAt,
    aiProcessed: aiProcessed ?? this.aiProcessed,
  );
  Video copyWithCompanion(VideosCompanion data) {
    return Video(
      id: data.id.present ? data.id.value : this.id,
      folderId: data.folderId.present ? data.folderId.value : this.folderId,
      absolutePath: data.absolutePath.present
          ? data.absolutePath.value
          : this.absolutePath,
      title: data.title.present ? data.title.value : this.title,
      duration: data.duration.present ? data.duration.value : this.duration,
      size: data.size.present ? data.size.value : this.size,
      thumbnailBlob: data.thumbnailBlob.present
          ? data.thumbnailBlob.value
          : this.thumbnailBlob,
      metadataJson: data.metadataJson.present
          ? data.metadataJson.value
          : this.metadataJson,
      thumbnailPath: data.thumbnailPath.present
          ? data.thumbnailPath.value
          : this.thumbnailPath,
      isOffline: data.isOffline.present ? data.isOffline.value : this.isOffline,
      isFavorite: data.isFavorite.present
          ? data.isFavorite.value
          : this.isFavorite,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
      fileCreatedAt: data.fileCreatedAt.present
          ? data.fileCreatedAt.value
          : this.fileCreatedAt,
      aiProcessed: data.aiProcessed.present
          ? data.aiProcessed.value
          : this.aiProcessed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Video(')
          ..write('id: $id, ')
          ..write('folderId: $folderId, ')
          ..write('absolutePath: $absolutePath, ')
          ..write('title: $title, ')
          ..write('duration: $duration, ')
          ..write('size: $size, ')
          ..write('thumbnailBlob: $thumbnailBlob, ')
          ..write('metadataJson: $metadataJson, ')
          ..write('thumbnailPath: $thumbnailPath, ')
          ..write('isOffline: $isOffline, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('addedAt: $addedAt, ')
          ..write('fileCreatedAt: $fileCreatedAt, ')
          ..write('aiProcessed: $aiProcessed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    folderId,
    absolutePath,
    title,
    duration,
    size,
    $driftBlobEquality.hash(thumbnailBlob),
    metadataJson,
    thumbnailPath,
    isOffline,
    isFavorite,
    addedAt,
    fileCreatedAt,
    aiProcessed,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Video &&
          other.id == this.id &&
          other.folderId == this.folderId &&
          other.absolutePath == this.absolutePath &&
          other.title == this.title &&
          other.duration == this.duration &&
          other.size == this.size &&
          $driftBlobEquality.equals(other.thumbnailBlob, this.thumbnailBlob) &&
          other.metadataJson == this.metadataJson &&
          other.thumbnailPath == this.thumbnailPath &&
          other.isOffline == this.isOffline &&
          other.isFavorite == this.isFavorite &&
          other.addedAt == this.addedAt &&
          other.fileCreatedAt == this.fileCreatedAt &&
          other.aiProcessed == this.aiProcessed);
}

class VideosCompanion extends UpdateCompanion<Video> {
  final Value<int> id;
  final Value<int> folderId;
  final Value<String> absolutePath;
  final Value<String> title;
  final Value<int> duration;
  final Value<int> size;
  final Value<Uint8List?> thumbnailBlob;
  final Value<String> metadataJson;
  final Value<String?> thumbnailPath;
  final Value<bool> isOffline;
  final Value<bool> isFavorite;
  final Value<DateTime> addedAt;
  final Value<DateTime?> fileCreatedAt;
  final Value<bool> aiProcessed;
  const VideosCompanion({
    this.id = const Value.absent(),
    this.folderId = const Value.absent(),
    this.absolutePath = const Value.absent(),
    this.title = const Value.absent(),
    this.duration = const Value.absent(),
    this.size = const Value.absent(),
    this.thumbnailBlob = const Value.absent(),
    this.metadataJson = const Value.absent(),
    this.thumbnailPath = const Value.absent(),
    this.isOffline = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.fileCreatedAt = const Value.absent(),
    this.aiProcessed = const Value.absent(),
  });
  VideosCompanion.insert({
    this.id = const Value.absent(),
    required int folderId,
    required String absolutePath,
    required String title,
    this.duration = const Value.absent(),
    this.size = const Value.absent(),
    this.thumbnailBlob = const Value.absent(),
    this.metadataJson = const Value.absent(),
    this.thumbnailPath = const Value.absent(),
    this.isOffline = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.fileCreatedAt = const Value.absent(),
    this.aiProcessed = const Value.absent(),
  }) : folderId = Value(folderId),
       absolutePath = Value(absolutePath),
       title = Value(title);
  static Insertable<Video> custom({
    Expression<int>? id,
    Expression<int>? folderId,
    Expression<String>? absolutePath,
    Expression<String>? title,
    Expression<int>? duration,
    Expression<int>? size,
    Expression<Uint8List>? thumbnailBlob,
    Expression<String>? metadataJson,
    Expression<String>? thumbnailPath,
    Expression<bool>? isOffline,
    Expression<bool>? isFavorite,
    Expression<DateTime>? addedAt,
    Expression<DateTime>? fileCreatedAt,
    Expression<bool>? aiProcessed,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (folderId != null) 'folder_id': folderId,
      if (absolutePath != null) 'absolute_path': absolutePath,
      if (title != null) 'title': title,
      if (duration != null) 'duration': duration,
      if (size != null) 'size': size,
      if (thumbnailBlob != null) 'thumbnail_blob': thumbnailBlob,
      if (metadataJson != null) 'metadata_json': metadataJson,
      if (thumbnailPath != null) 'thumbnail_path': thumbnailPath,
      if (isOffline != null) 'is_offline': isOffline,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (addedAt != null) 'added_at': addedAt,
      if (fileCreatedAt != null) 'file_created_at': fileCreatedAt,
      if (aiProcessed != null) 'ai_processed': aiProcessed,
    });
  }

  VideosCompanion copyWith({
    Value<int>? id,
    Value<int>? folderId,
    Value<String>? absolutePath,
    Value<String>? title,
    Value<int>? duration,
    Value<int>? size,
    Value<Uint8List?>? thumbnailBlob,
    Value<String>? metadataJson,
    Value<String?>? thumbnailPath,
    Value<bool>? isOffline,
    Value<bool>? isFavorite,
    Value<DateTime>? addedAt,
    Value<DateTime?>? fileCreatedAt,
    Value<bool>? aiProcessed,
  }) {
    return VideosCompanion(
      id: id ?? this.id,
      folderId: folderId ?? this.folderId,
      absolutePath: absolutePath ?? this.absolutePath,
      title: title ?? this.title,
      duration: duration ?? this.duration,
      size: size ?? this.size,
      thumbnailBlob: thumbnailBlob ?? this.thumbnailBlob,
      metadataJson: metadataJson ?? this.metadataJson,
      thumbnailPath: thumbnailPath ?? this.thumbnailPath,
      isOffline: isOffline ?? this.isOffline,
      isFavorite: isFavorite ?? this.isFavorite,
      addedAt: addedAt ?? this.addedAt,
      fileCreatedAt: fileCreatedAt ?? this.fileCreatedAt,
      aiProcessed: aiProcessed ?? this.aiProcessed,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (folderId.present) {
      map['folder_id'] = Variable<int>(folderId.value);
    }
    if (absolutePath.present) {
      map['absolute_path'] = Variable<String>(absolutePath.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (duration.present) {
      map['duration'] = Variable<int>(duration.value);
    }
    if (size.present) {
      map['size'] = Variable<int>(size.value);
    }
    if (thumbnailBlob.present) {
      map['thumbnail_blob'] = Variable<Uint8List>(thumbnailBlob.value);
    }
    if (metadataJson.present) {
      map['metadata_json'] = Variable<String>(metadataJson.value);
    }
    if (thumbnailPath.present) {
      map['thumbnail_path'] = Variable<String>(thumbnailPath.value);
    }
    if (isOffline.present) {
      map['is_offline'] = Variable<bool>(isOffline.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
    }
    if (fileCreatedAt.present) {
      map['file_created_at'] = Variable<DateTime>(fileCreatedAt.value);
    }
    if (aiProcessed.present) {
      map['ai_processed'] = Variable<bool>(aiProcessed.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VideosCompanion(')
          ..write('id: $id, ')
          ..write('folderId: $folderId, ')
          ..write('absolutePath: $absolutePath, ')
          ..write('title: $title, ')
          ..write('duration: $duration, ')
          ..write('size: $size, ')
          ..write('thumbnailBlob: $thumbnailBlob, ')
          ..write('metadataJson: $metadataJson, ')
          ..write('thumbnailPath: $thumbnailPath, ')
          ..write('isOffline: $isOffline, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('addedAt: $addedAt, ')
          ..write('fileCreatedAt: $fileCreatedAt, ')
          ..write('aiProcessed: $aiProcessed')
          ..write(')'))
        .toString();
  }
}

class $TagsTable extends Tags with TableInfo<$TagsTable, Tag> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TagsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _videoIdMeta = const VerificationMeta(
    'videoId',
  );
  @override
  late final GeneratedColumn<int> videoId = GeneratedColumn<int>(
    'video_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES videos (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _tagTextMeta = const VerificationMeta(
    'tagText',
  );
  @override
  late final GeneratedColumn<String> tagText = GeneratedColumn<String>(
    'tag_text',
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
    requiredDuringInsert: false,
    defaultValue: const Constant('user'),
  );
  @override
  List<GeneratedColumn> get $columns => [id, videoId, tagText, source];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tags';
  @override
  VerificationContext validateIntegrity(
    Insertable<Tag> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('video_id')) {
      context.handle(
        _videoIdMeta,
        videoId.isAcceptableOrUnknown(data['video_id']!, _videoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_videoIdMeta);
    }
    if (data.containsKey('tag_text')) {
      context.handle(
        _tagTextMeta,
        tagText.isAcceptableOrUnknown(data['tag_text']!, _tagTextMeta),
      );
    } else if (isInserting) {
      context.missing(_tagTextMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {videoId, tagText},
  ];
  @override
  Tag map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Tag(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      videoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}video_id'],
      )!,
      tagText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tag_text'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
    );
  }

  @override
  $TagsTable createAlias(String alias) {
    return $TagsTable(attachedDatabase, alias);
  }
}

class Tag extends DataClass implements Insertable<Tag> {
  final int id;
  final int videoId;
  final String tagText;
  final String source;
  const Tag({
    required this.id,
    required this.videoId,
    required this.tagText,
    required this.source,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['video_id'] = Variable<int>(videoId);
    map['tag_text'] = Variable<String>(tagText);
    map['source'] = Variable<String>(source);
    return map;
  }

  TagsCompanion toCompanion(bool nullToAbsent) {
    return TagsCompanion(
      id: Value(id),
      videoId: Value(videoId),
      tagText: Value(tagText),
      source: Value(source),
    );
  }

  factory Tag.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Tag(
      id: serializer.fromJson<int>(json['id']),
      videoId: serializer.fromJson<int>(json['videoId']),
      tagText: serializer.fromJson<String>(json['tagText']),
      source: serializer.fromJson<String>(json['source']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'videoId': serializer.toJson<int>(videoId),
      'tagText': serializer.toJson<String>(tagText),
      'source': serializer.toJson<String>(source),
    };
  }

  Tag copyWith({int? id, int? videoId, String? tagText, String? source}) => Tag(
    id: id ?? this.id,
    videoId: videoId ?? this.videoId,
    tagText: tagText ?? this.tagText,
    source: source ?? this.source,
  );
  Tag copyWithCompanion(TagsCompanion data) {
    return Tag(
      id: data.id.present ? data.id.value : this.id,
      videoId: data.videoId.present ? data.videoId.value : this.videoId,
      tagText: data.tagText.present ? data.tagText.value : this.tagText,
      source: data.source.present ? data.source.value : this.source,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Tag(')
          ..write('id: $id, ')
          ..write('videoId: $videoId, ')
          ..write('tagText: $tagText, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, videoId, tagText, source);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Tag &&
          other.id == this.id &&
          other.videoId == this.videoId &&
          other.tagText == this.tagText &&
          other.source == this.source);
}

class TagsCompanion extends UpdateCompanion<Tag> {
  final Value<int> id;
  final Value<int> videoId;
  final Value<String> tagText;
  final Value<String> source;
  const TagsCompanion({
    this.id = const Value.absent(),
    this.videoId = const Value.absent(),
    this.tagText = const Value.absent(),
    this.source = const Value.absent(),
  });
  TagsCompanion.insert({
    this.id = const Value.absent(),
    required int videoId,
    required String tagText,
    this.source = const Value.absent(),
  }) : videoId = Value(videoId),
       tagText = Value(tagText);
  static Insertable<Tag> custom({
    Expression<int>? id,
    Expression<int>? videoId,
    Expression<String>? tagText,
    Expression<String>? source,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (videoId != null) 'video_id': videoId,
      if (tagText != null) 'tag_text': tagText,
      if (source != null) 'source': source,
    });
  }

  TagsCompanion copyWith({
    Value<int>? id,
    Value<int>? videoId,
    Value<String>? tagText,
    Value<String>? source,
  }) {
    return TagsCompanion(
      id: id ?? this.id,
      videoId: videoId ?? this.videoId,
      tagText: tagText ?? this.tagText,
      source: source ?? this.source,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (videoId.present) {
      map['video_id'] = Variable<int>(videoId.value);
    }
    if (tagText.present) {
      map['tag_text'] = Variable<String>(tagText.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TagsCompanion(')
          ..write('id: $id, ')
          ..write('videoId: $videoId, ')
          ..write('tagText: $tagText, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }
}

class $TagDefinitionsTable extends TagDefinitions
    with TableInfo<$TagDefinitionsTable, TagDefinition> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TagDefinitionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('user'),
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
  List<GeneratedColumn> get $columns => [id, name, source, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tag_definitions';
  @override
  VerificationContext validateIntegrity(
    Insertable<TagDefinition> instance, {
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
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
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
  TagDefinition map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TagDefinition(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $TagDefinitionsTable createAlias(String alias) {
    return $TagDefinitionsTable(attachedDatabase, alias);
  }
}

class TagDefinition extends DataClass implements Insertable<TagDefinition> {
  final int id;
  final String name;
  final String source;
  final DateTime createdAt;
  const TagDefinition({
    required this.id,
    required this.name,
    required this.source,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['source'] = Variable<String>(source);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  TagDefinitionsCompanion toCompanion(bool nullToAbsent) {
    return TagDefinitionsCompanion(
      id: Value(id),
      name: Value(name),
      source: Value(source),
      createdAt: Value(createdAt),
    );
  }

  factory TagDefinition.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TagDefinition(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      source: serializer.fromJson<String>(json['source']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'source': serializer.toJson<String>(source),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  TagDefinition copyWith({
    int? id,
    String? name,
    String? source,
    DateTime? createdAt,
  }) => TagDefinition(
    id: id ?? this.id,
    name: name ?? this.name,
    source: source ?? this.source,
    createdAt: createdAt ?? this.createdAt,
  );
  TagDefinition copyWithCompanion(TagDefinitionsCompanion data) {
    return TagDefinition(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      source: data.source.present ? data.source.value : this.source,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TagDefinition(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('source: $source, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, source, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TagDefinition &&
          other.id == this.id &&
          other.name == this.name &&
          other.source == this.source &&
          other.createdAt == this.createdAt);
}

class TagDefinitionsCompanion extends UpdateCompanion<TagDefinition> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> source;
  final Value<DateTime> createdAt;
  const TagDefinitionsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.source = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  TagDefinitionsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.source = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<TagDefinition> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? source,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (source != null) 'source': source,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  TagDefinitionsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? source,
    Value<DateTime>? createdAt,
  }) {
    return TagDefinitionsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      source: source ?? this.source,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TagDefinitionsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('source: $source, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $VideoTagsTable extends VideoTags
    with TableInfo<$VideoTagsTable, VideoTag> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VideoTagsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _videoIdMeta = const VerificationMeta(
    'videoId',
  );
  @override
  late final GeneratedColumn<int> videoId = GeneratedColumn<int>(
    'video_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES videos (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _tagIdMeta = const VerificationMeta('tagId');
  @override
  late final GeneratedColumn<int> tagId = GeneratedColumn<int>(
    'tag_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tag_definitions (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [videoId, tagId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'video_tags';
  @override
  VerificationContext validateIntegrity(
    Insertable<VideoTag> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('video_id')) {
      context.handle(
        _videoIdMeta,
        videoId.isAcceptableOrUnknown(data['video_id']!, _videoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_videoIdMeta);
    }
    if (data.containsKey('tag_id')) {
      context.handle(
        _tagIdMeta,
        tagId.isAcceptableOrUnknown(data['tag_id']!, _tagIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tagIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {videoId, tagId};
  @override
  VideoTag map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VideoTag(
      videoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}video_id'],
      )!,
      tagId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tag_id'],
      )!,
    );
  }

  @override
  $VideoTagsTable createAlias(String alias) {
    return $VideoTagsTable(attachedDatabase, alias);
  }
}

class VideoTag extends DataClass implements Insertable<VideoTag> {
  final int videoId;
  final int tagId;
  const VideoTag({required this.videoId, required this.tagId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['video_id'] = Variable<int>(videoId);
    map['tag_id'] = Variable<int>(tagId);
    return map;
  }

  VideoTagsCompanion toCompanion(bool nullToAbsent) {
    return VideoTagsCompanion(videoId: Value(videoId), tagId: Value(tagId));
  }

  factory VideoTag.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VideoTag(
      videoId: serializer.fromJson<int>(json['videoId']),
      tagId: serializer.fromJson<int>(json['tagId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'videoId': serializer.toJson<int>(videoId),
      'tagId': serializer.toJson<int>(tagId),
    };
  }

  VideoTag copyWith({int? videoId, int? tagId}) =>
      VideoTag(videoId: videoId ?? this.videoId, tagId: tagId ?? this.tagId);
  VideoTag copyWithCompanion(VideoTagsCompanion data) {
    return VideoTag(
      videoId: data.videoId.present ? data.videoId.value : this.videoId,
      tagId: data.tagId.present ? data.tagId.value : this.tagId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VideoTag(')
          ..write('videoId: $videoId, ')
          ..write('tagId: $tagId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(videoId, tagId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VideoTag &&
          other.videoId == this.videoId &&
          other.tagId == this.tagId);
}

class VideoTagsCompanion extends UpdateCompanion<VideoTag> {
  final Value<int> videoId;
  final Value<int> tagId;
  final Value<int> rowid;
  const VideoTagsCompanion({
    this.videoId = const Value.absent(),
    this.tagId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VideoTagsCompanion.insert({
    required int videoId,
    required int tagId,
    this.rowid = const Value.absent(),
  }) : videoId = Value(videoId),
       tagId = Value(tagId);
  static Insertable<VideoTag> custom({
    Expression<int>? videoId,
    Expression<int>? tagId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (videoId != null) 'video_id': videoId,
      if (tagId != null) 'tag_id': tagId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VideoTagsCompanion copyWith({
    Value<int>? videoId,
    Value<int>? tagId,
    Value<int>? rowid,
  }) {
    return VideoTagsCompanion(
      videoId: videoId ?? this.videoId,
      tagId: tagId ?? this.tagId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (videoId.present) {
      map['video_id'] = Variable<int>(videoId.value);
    }
    if (tagId.present) {
      map['tag_id'] = Variable<int>(tagId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VideoTagsCompanion(')
          ..write('videoId: $videoId, ')
          ..write('tagId: $tagId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VideoSummariesTable extends VideoSummaries
    with TableInfo<$VideoSummariesTable, VideoSummary> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VideoSummariesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _videoIdMeta = const VerificationMeta(
    'videoId',
  );
  @override
  late final GeneratedColumn<int> videoId = GeneratedColumn<int>(
    'video_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES videos (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _transcriptTextMeta = const VerificationMeta(
    'transcriptText',
  );
  @override
  late final GeneratedColumn<String> transcriptText = GeneratedColumn<String>(
    'transcript_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _summaryJsonMeta = const VerificationMeta(
    'summaryJson',
  );
  @override
  late final GeneratedColumn<String> summaryJson = GeneratedColumn<String>(
    'summary_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _transcriptModelMeta = const VerificationMeta(
    'transcriptModel',
  );
  @override
  late final GeneratedColumn<String> transcriptModel = GeneratedColumn<String>(
    'transcript_model',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _summaryModelMeta = const VerificationMeta(
    'summaryModel',
  );
  @override
  late final GeneratedColumn<String> summaryModel = GeneratedColumn<String>(
    'summary_model',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceVideoSizeMeta = const VerificationMeta(
    'sourceVideoSize',
  );
  @override
  late final GeneratedColumn<int> sourceVideoSize = GeneratedColumn<int>(
    'source_video_size',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceVideoModifiedAtMeta =
      const VerificationMeta('sourceVideoModifiedAt');
  @override
  late final GeneratedColumn<DateTime> sourceVideoModifiedAt =
      GeneratedColumn<DateTime>(
        'source_video_modified_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _generatedAtMeta = const VerificationMeta(
    'generatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> generatedAt = GeneratedColumn<DateTime>(
    'generated_at',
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
    videoId,
    transcriptText,
    summaryJson,
    transcriptModel,
    summaryModel,
    sourceVideoSize,
    sourceVideoModifiedAt,
    generatedAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'video_summaries';
  @override
  VerificationContext validateIntegrity(
    Insertable<VideoSummary> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('video_id')) {
      context.handle(
        _videoIdMeta,
        videoId.isAcceptableOrUnknown(data['video_id']!, _videoIdMeta),
      );
    }
    if (data.containsKey('transcript_text')) {
      context.handle(
        _transcriptTextMeta,
        transcriptText.isAcceptableOrUnknown(
          data['transcript_text']!,
          _transcriptTextMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transcriptTextMeta);
    }
    if (data.containsKey('summary_json')) {
      context.handle(
        _summaryJsonMeta,
        summaryJson.isAcceptableOrUnknown(
          data['summary_json']!,
          _summaryJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_summaryJsonMeta);
    }
    if (data.containsKey('transcript_model')) {
      context.handle(
        _transcriptModelMeta,
        transcriptModel.isAcceptableOrUnknown(
          data['transcript_model']!,
          _transcriptModelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transcriptModelMeta);
    }
    if (data.containsKey('summary_model')) {
      context.handle(
        _summaryModelMeta,
        summaryModel.isAcceptableOrUnknown(
          data['summary_model']!,
          _summaryModelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_summaryModelMeta);
    }
    if (data.containsKey('source_video_size')) {
      context.handle(
        _sourceVideoSizeMeta,
        sourceVideoSize.isAcceptableOrUnknown(
          data['source_video_size']!,
          _sourceVideoSizeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceVideoSizeMeta);
    }
    if (data.containsKey('source_video_modified_at')) {
      context.handle(
        _sourceVideoModifiedAtMeta,
        sourceVideoModifiedAt.isAcceptableOrUnknown(
          data['source_video_modified_at']!,
          _sourceVideoModifiedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceVideoModifiedAtMeta);
    }
    if (data.containsKey('generated_at')) {
      context.handle(
        _generatedAtMeta,
        generatedAt.isAcceptableOrUnknown(
          data['generated_at']!,
          _generatedAtMeta,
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
  Set<GeneratedColumn> get $primaryKey => {videoId};
  @override
  VideoSummary map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VideoSummary(
      videoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}video_id'],
      )!,
      transcriptText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transcript_text'],
      )!,
      summaryJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary_json'],
      )!,
      transcriptModel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transcript_model'],
      )!,
      summaryModel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary_model'],
      )!,
      sourceVideoSize: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_video_size'],
      )!,
      sourceVideoModifiedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}source_video_modified_at'],
      )!,
      generatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}generated_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $VideoSummariesTable createAlias(String alias) {
    return $VideoSummariesTable(attachedDatabase, alias);
  }
}

class VideoSummary extends DataClass implements Insertable<VideoSummary> {
  final int videoId;
  final String transcriptText;
  final String summaryJson;
  final String transcriptModel;
  final String summaryModel;
  final int sourceVideoSize;
  final DateTime sourceVideoModifiedAt;
  final DateTime generatedAt;
  final DateTime updatedAt;
  const VideoSummary({
    required this.videoId,
    required this.transcriptText,
    required this.summaryJson,
    required this.transcriptModel,
    required this.summaryModel,
    required this.sourceVideoSize,
    required this.sourceVideoModifiedAt,
    required this.generatedAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['video_id'] = Variable<int>(videoId);
    map['transcript_text'] = Variable<String>(transcriptText);
    map['summary_json'] = Variable<String>(summaryJson);
    map['transcript_model'] = Variable<String>(transcriptModel);
    map['summary_model'] = Variable<String>(summaryModel);
    map['source_video_size'] = Variable<int>(sourceVideoSize);
    map['source_video_modified_at'] = Variable<DateTime>(sourceVideoModifiedAt);
    map['generated_at'] = Variable<DateTime>(generatedAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  VideoSummariesCompanion toCompanion(bool nullToAbsent) {
    return VideoSummariesCompanion(
      videoId: Value(videoId),
      transcriptText: Value(transcriptText),
      summaryJson: Value(summaryJson),
      transcriptModel: Value(transcriptModel),
      summaryModel: Value(summaryModel),
      sourceVideoSize: Value(sourceVideoSize),
      sourceVideoModifiedAt: Value(sourceVideoModifiedAt),
      generatedAt: Value(generatedAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory VideoSummary.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VideoSummary(
      videoId: serializer.fromJson<int>(json['videoId']),
      transcriptText: serializer.fromJson<String>(json['transcriptText']),
      summaryJson: serializer.fromJson<String>(json['summaryJson']),
      transcriptModel: serializer.fromJson<String>(json['transcriptModel']),
      summaryModel: serializer.fromJson<String>(json['summaryModel']),
      sourceVideoSize: serializer.fromJson<int>(json['sourceVideoSize']),
      sourceVideoModifiedAt: serializer.fromJson<DateTime>(
        json['sourceVideoModifiedAt'],
      ),
      generatedAt: serializer.fromJson<DateTime>(json['generatedAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'videoId': serializer.toJson<int>(videoId),
      'transcriptText': serializer.toJson<String>(transcriptText),
      'summaryJson': serializer.toJson<String>(summaryJson),
      'transcriptModel': serializer.toJson<String>(transcriptModel),
      'summaryModel': serializer.toJson<String>(summaryModel),
      'sourceVideoSize': serializer.toJson<int>(sourceVideoSize),
      'sourceVideoModifiedAt': serializer.toJson<DateTime>(
        sourceVideoModifiedAt,
      ),
      'generatedAt': serializer.toJson<DateTime>(generatedAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  VideoSummary copyWith({
    int? videoId,
    String? transcriptText,
    String? summaryJson,
    String? transcriptModel,
    String? summaryModel,
    int? sourceVideoSize,
    DateTime? sourceVideoModifiedAt,
    DateTime? generatedAt,
    DateTime? updatedAt,
  }) => VideoSummary(
    videoId: videoId ?? this.videoId,
    transcriptText: transcriptText ?? this.transcriptText,
    summaryJson: summaryJson ?? this.summaryJson,
    transcriptModel: transcriptModel ?? this.transcriptModel,
    summaryModel: summaryModel ?? this.summaryModel,
    sourceVideoSize: sourceVideoSize ?? this.sourceVideoSize,
    sourceVideoModifiedAt: sourceVideoModifiedAt ?? this.sourceVideoModifiedAt,
    generatedAt: generatedAt ?? this.generatedAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  VideoSummary copyWithCompanion(VideoSummariesCompanion data) {
    return VideoSummary(
      videoId: data.videoId.present ? data.videoId.value : this.videoId,
      transcriptText: data.transcriptText.present
          ? data.transcriptText.value
          : this.transcriptText,
      summaryJson: data.summaryJson.present
          ? data.summaryJson.value
          : this.summaryJson,
      transcriptModel: data.transcriptModel.present
          ? data.transcriptModel.value
          : this.transcriptModel,
      summaryModel: data.summaryModel.present
          ? data.summaryModel.value
          : this.summaryModel,
      sourceVideoSize: data.sourceVideoSize.present
          ? data.sourceVideoSize.value
          : this.sourceVideoSize,
      sourceVideoModifiedAt: data.sourceVideoModifiedAt.present
          ? data.sourceVideoModifiedAt.value
          : this.sourceVideoModifiedAt,
      generatedAt: data.generatedAt.present
          ? data.generatedAt.value
          : this.generatedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VideoSummary(')
          ..write('videoId: $videoId, ')
          ..write('transcriptText: $transcriptText, ')
          ..write('summaryJson: $summaryJson, ')
          ..write('transcriptModel: $transcriptModel, ')
          ..write('summaryModel: $summaryModel, ')
          ..write('sourceVideoSize: $sourceVideoSize, ')
          ..write('sourceVideoModifiedAt: $sourceVideoModifiedAt, ')
          ..write('generatedAt: $generatedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    videoId,
    transcriptText,
    summaryJson,
    transcriptModel,
    summaryModel,
    sourceVideoSize,
    sourceVideoModifiedAt,
    generatedAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VideoSummary &&
          other.videoId == this.videoId &&
          other.transcriptText == this.transcriptText &&
          other.summaryJson == this.summaryJson &&
          other.transcriptModel == this.transcriptModel &&
          other.summaryModel == this.summaryModel &&
          other.sourceVideoSize == this.sourceVideoSize &&
          other.sourceVideoModifiedAt == this.sourceVideoModifiedAt &&
          other.generatedAt == this.generatedAt &&
          other.updatedAt == this.updatedAt);
}

class VideoSummariesCompanion extends UpdateCompanion<VideoSummary> {
  final Value<int> videoId;
  final Value<String> transcriptText;
  final Value<String> summaryJson;
  final Value<String> transcriptModel;
  final Value<String> summaryModel;
  final Value<int> sourceVideoSize;
  final Value<DateTime> sourceVideoModifiedAt;
  final Value<DateTime> generatedAt;
  final Value<DateTime> updatedAt;
  const VideoSummariesCompanion({
    this.videoId = const Value.absent(),
    this.transcriptText = const Value.absent(),
    this.summaryJson = const Value.absent(),
    this.transcriptModel = const Value.absent(),
    this.summaryModel = const Value.absent(),
    this.sourceVideoSize = const Value.absent(),
    this.sourceVideoModifiedAt = const Value.absent(),
    this.generatedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  VideoSummariesCompanion.insert({
    this.videoId = const Value.absent(),
    required String transcriptText,
    required String summaryJson,
    required String transcriptModel,
    required String summaryModel,
    required int sourceVideoSize,
    required DateTime sourceVideoModifiedAt,
    this.generatedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : transcriptText = Value(transcriptText),
       summaryJson = Value(summaryJson),
       transcriptModel = Value(transcriptModel),
       summaryModel = Value(summaryModel),
       sourceVideoSize = Value(sourceVideoSize),
       sourceVideoModifiedAt = Value(sourceVideoModifiedAt);
  static Insertable<VideoSummary> custom({
    Expression<int>? videoId,
    Expression<String>? transcriptText,
    Expression<String>? summaryJson,
    Expression<String>? transcriptModel,
    Expression<String>? summaryModel,
    Expression<int>? sourceVideoSize,
    Expression<DateTime>? sourceVideoModifiedAt,
    Expression<DateTime>? generatedAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (videoId != null) 'video_id': videoId,
      if (transcriptText != null) 'transcript_text': transcriptText,
      if (summaryJson != null) 'summary_json': summaryJson,
      if (transcriptModel != null) 'transcript_model': transcriptModel,
      if (summaryModel != null) 'summary_model': summaryModel,
      if (sourceVideoSize != null) 'source_video_size': sourceVideoSize,
      if (sourceVideoModifiedAt != null)
        'source_video_modified_at': sourceVideoModifiedAt,
      if (generatedAt != null) 'generated_at': generatedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  VideoSummariesCompanion copyWith({
    Value<int>? videoId,
    Value<String>? transcriptText,
    Value<String>? summaryJson,
    Value<String>? transcriptModel,
    Value<String>? summaryModel,
    Value<int>? sourceVideoSize,
    Value<DateTime>? sourceVideoModifiedAt,
    Value<DateTime>? generatedAt,
    Value<DateTime>? updatedAt,
  }) {
    return VideoSummariesCompanion(
      videoId: videoId ?? this.videoId,
      transcriptText: transcriptText ?? this.transcriptText,
      summaryJson: summaryJson ?? this.summaryJson,
      transcriptModel: transcriptModel ?? this.transcriptModel,
      summaryModel: summaryModel ?? this.summaryModel,
      sourceVideoSize: sourceVideoSize ?? this.sourceVideoSize,
      sourceVideoModifiedAt:
          sourceVideoModifiedAt ?? this.sourceVideoModifiedAt,
      generatedAt: generatedAt ?? this.generatedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (videoId.present) {
      map['video_id'] = Variable<int>(videoId.value);
    }
    if (transcriptText.present) {
      map['transcript_text'] = Variable<String>(transcriptText.value);
    }
    if (summaryJson.present) {
      map['summary_json'] = Variable<String>(summaryJson.value);
    }
    if (transcriptModel.present) {
      map['transcript_model'] = Variable<String>(transcriptModel.value);
    }
    if (summaryModel.present) {
      map['summary_model'] = Variable<String>(summaryModel.value);
    }
    if (sourceVideoSize.present) {
      map['source_video_size'] = Variable<int>(sourceVideoSize.value);
    }
    if (sourceVideoModifiedAt.present) {
      map['source_video_modified_at'] = Variable<DateTime>(
        sourceVideoModifiedAt.value,
      );
    }
    if (generatedAt.present) {
      map['generated_at'] = Variable<DateTime>(generatedAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VideoSummariesCompanion(')
          ..write('videoId: $videoId, ')
          ..write('transcriptText: $transcriptText, ')
          ..write('summaryJson: $summaryJson, ')
          ..write('transcriptModel: $transcriptModel, ')
          ..write('summaryModel: $summaryModel, ')
          ..write('sourceVideoSize: $sourceVideoSize, ')
          ..write('sourceVideoModifiedAt: $sourceVideoModifiedAt, ')
          ..write('generatedAt: $generatedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $VideoVersionsTable extends VideoVersions
    with TableInfo<$VideoVersionsTable, VideoVersion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VideoVersionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _videoIdMeta = const VerificationMeta(
    'videoId',
  );
  @override
  late final GeneratedColumn<int> videoId = GeneratedColumn<int>(
    'video_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES videos (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _absolutePathMeta = const VerificationMeta(
    'absolutePath',
  );
  @override
  late final GeneratedColumn<String> absolutePath = GeneratedColumn<String>(
    'absolute_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _widthMeta = const VerificationMeta('width');
  @override
  late final GeneratedColumn<int> width = GeneratedColumn<int>(
    'width',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heightMeta = const VerificationMeta('height');
  @override
  late final GeneratedColumn<int> height = GeneratedColumn<int>(
    'height',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationMeta = const VerificationMeta(
    'duration',
  );
  @override
  late final GeneratedColumn<int> duration = GeneratedColumn<int>(
    'duration',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _sizeMeta = const VerificationMeta('size');
  @override
  late final GeneratedColumn<int> size = GeneratedColumn<int>(
    'size',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _metadataJsonMeta = const VerificationMeta(
    'metadataJson',
  );
  @override
  late final GeneratedColumn<String> metadataJson = GeneratedColumn<String>(
    'metadata_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _isOriginalMeta = const VerificationMeta(
    'isOriginal',
  );
  @override
  late final GeneratedColumn<bool> isOriginal = GeneratedColumn<bool>(
    'is_original',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_original" IN (0, 1))',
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    videoId,
    absolutePath,
    width,
    height,
    duration,
    size,
    metadataJson,
    isOriginal,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'video_versions';
  @override
  VerificationContext validateIntegrity(
    Insertable<VideoVersion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('video_id')) {
      context.handle(
        _videoIdMeta,
        videoId.isAcceptableOrUnknown(data['video_id']!, _videoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_videoIdMeta);
    }
    if (data.containsKey('absolute_path')) {
      context.handle(
        _absolutePathMeta,
        absolutePath.isAcceptableOrUnknown(
          data['absolute_path']!,
          _absolutePathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_absolutePathMeta);
    }
    if (data.containsKey('width')) {
      context.handle(
        _widthMeta,
        width.isAcceptableOrUnknown(data['width']!, _widthMeta),
      );
    }
    if (data.containsKey('height')) {
      context.handle(
        _heightMeta,
        height.isAcceptableOrUnknown(data['height']!, _heightMeta),
      );
    }
    if (data.containsKey('duration')) {
      context.handle(
        _durationMeta,
        duration.isAcceptableOrUnknown(data['duration']!, _durationMeta),
      );
    }
    if (data.containsKey('size')) {
      context.handle(
        _sizeMeta,
        size.isAcceptableOrUnknown(data['size']!, _sizeMeta),
      );
    }
    if (data.containsKey('metadata_json')) {
      context.handle(
        _metadataJsonMeta,
        metadataJson.isAcceptableOrUnknown(
          data['metadata_json']!,
          _metadataJsonMeta,
        ),
      );
    }
    if (data.containsKey('is_original')) {
      context.handle(
        _isOriginalMeta,
        isOriginal.isAcceptableOrUnknown(data['is_original']!, _isOriginalMeta),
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
  VideoVersion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VideoVersion(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      videoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}video_id'],
      )!,
      absolutePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}absolute_path'],
      )!,
      width: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}width'],
      ),
      height: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}height'],
      ),
      duration: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration'],
      )!,
      size: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size'],
      )!,
      metadataJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metadata_json'],
      )!,
      isOriginal: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_original'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $VideoVersionsTable createAlias(String alias) {
    return $VideoVersionsTable(attachedDatabase, alias);
  }
}

class VideoVersion extends DataClass implements Insertable<VideoVersion> {
  final int id;
  final int videoId;
  final String absolutePath;
  final int? width;
  final int? height;
  final int duration;
  final int size;
  final String metadataJson;
  final bool isOriginal;
  final DateTime createdAt;
  const VideoVersion({
    required this.id,
    required this.videoId,
    required this.absolutePath,
    this.width,
    this.height,
    required this.duration,
    required this.size,
    required this.metadataJson,
    required this.isOriginal,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['video_id'] = Variable<int>(videoId);
    map['absolute_path'] = Variable<String>(absolutePath);
    if (!nullToAbsent || width != null) {
      map['width'] = Variable<int>(width);
    }
    if (!nullToAbsent || height != null) {
      map['height'] = Variable<int>(height);
    }
    map['duration'] = Variable<int>(duration);
    map['size'] = Variable<int>(size);
    map['metadata_json'] = Variable<String>(metadataJson);
    map['is_original'] = Variable<bool>(isOriginal);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  VideoVersionsCompanion toCompanion(bool nullToAbsent) {
    return VideoVersionsCompanion(
      id: Value(id),
      videoId: Value(videoId),
      absolutePath: Value(absolutePath),
      width: width == null && nullToAbsent
          ? const Value.absent()
          : Value(width),
      height: height == null && nullToAbsent
          ? const Value.absent()
          : Value(height),
      duration: Value(duration),
      size: Value(size),
      metadataJson: Value(metadataJson),
      isOriginal: Value(isOriginal),
      createdAt: Value(createdAt),
    );
  }

  factory VideoVersion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VideoVersion(
      id: serializer.fromJson<int>(json['id']),
      videoId: serializer.fromJson<int>(json['videoId']),
      absolutePath: serializer.fromJson<String>(json['absolutePath']),
      width: serializer.fromJson<int?>(json['width']),
      height: serializer.fromJson<int?>(json['height']),
      duration: serializer.fromJson<int>(json['duration']),
      size: serializer.fromJson<int>(json['size']),
      metadataJson: serializer.fromJson<String>(json['metadataJson']),
      isOriginal: serializer.fromJson<bool>(json['isOriginal']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'videoId': serializer.toJson<int>(videoId),
      'absolutePath': serializer.toJson<String>(absolutePath),
      'width': serializer.toJson<int?>(width),
      'height': serializer.toJson<int?>(height),
      'duration': serializer.toJson<int>(duration),
      'size': serializer.toJson<int>(size),
      'metadataJson': serializer.toJson<String>(metadataJson),
      'isOriginal': serializer.toJson<bool>(isOriginal),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  VideoVersion copyWith({
    int? id,
    int? videoId,
    String? absolutePath,
    Value<int?> width = const Value.absent(),
    Value<int?> height = const Value.absent(),
    int? duration,
    int? size,
    String? metadataJson,
    bool? isOriginal,
    DateTime? createdAt,
  }) => VideoVersion(
    id: id ?? this.id,
    videoId: videoId ?? this.videoId,
    absolutePath: absolutePath ?? this.absolutePath,
    width: width.present ? width.value : this.width,
    height: height.present ? height.value : this.height,
    duration: duration ?? this.duration,
    size: size ?? this.size,
    metadataJson: metadataJson ?? this.metadataJson,
    isOriginal: isOriginal ?? this.isOriginal,
    createdAt: createdAt ?? this.createdAt,
  );
  VideoVersion copyWithCompanion(VideoVersionsCompanion data) {
    return VideoVersion(
      id: data.id.present ? data.id.value : this.id,
      videoId: data.videoId.present ? data.videoId.value : this.videoId,
      absolutePath: data.absolutePath.present
          ? data.absolutePath.value
          : this.absolutePath,
      width: data.width.present ? data.width.value : this.width,
      height: data.height.present ? data.height.value : this.height,
      duration: data.duration.present ? data.duration.value : this.duration,
      size: data.size.present ? data.size.value : this.size,
      metadataJson: data.metadataJson.present
          ? data.metadataJson.value
          : this.metadataJson,
      isOriginal: data.isOriginal.present
          ? data.isOriginal.value
          : this.isOriginal,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VideoVersion(')
          ..write('id: $id, ')
          ..write('videoId: $videoId, ')
          ..write('absolutePath: $absolutePath, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('duration: $duration, ')
          ..write('size: $size, ')
          ..write('metadataJson: $metadataJson, ')
          ..write('isOriginal: $isOriginal, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    videoId,
    absolutePath,
    width,
    height,
    duration,
    size,
    metadataJson,
    isOriginal,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VideoVersion &&
          other.id == this.id &&
          other.videoId == this.videoId &&
          other.absolutePath == this.absolutePath &&
          other.width == this.width &&
          other.height == this.height &&
          other.duration == this.duration &&
          other.size == this.size &&
          other.metadataJson == this.metadataJson &&
          other.isOriginal == this.isOriginal &&
          other.createdAt == this.createdAt);
}

class VideoVersionsCompanion extends UpdateCompanion<VideoVersion> {
  final Value<int> id;
  final Value<int> videoId;
  final Value<String> absolutePath;
  final Value<int?> width;
  final Value<int?> height;
  final Value<int> duration;
  final Value<int> size;
  final Value<String> metadataJson;
  final Value<bool> isOriginal;
  final Value<DateTime> createdAt;
  const VideoVersionsCompanion({
    this.id = const Value.absent(),
    this.videoId = const Value.absent(),
    this.absolutePath = const Value.absent(),
    this.width = const Value.absent(),
    this.height = const Value.absent(),
    this.duration = const Value.absent(),
    this.size = const Value.absent(),
    this.metadataJson = const Value.absent(),
    this.isOriginal = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  VideoVersionsCompanion.insert({
    this.id = const Value.absent(),
    required int videoId,
    required String absolutePath,
    this.width = const Value.absent(),
    this.height = const Value.absent(),
    this.duration = const Value.absent(),
    this.size = const Value.absent(),
    this.metadataJson = const Value.absent(),
    this.isOriginal = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : videoId = Value(videoId),
       absolutePath = Value(absolutePath);
  static Insertable<VideoVersion> custom({
    Expression<int>? id,
    Expression<int>? videoId,
    Expression<String>? absolutePath,
    Expression<int>? width,
    Expression<int>? height,
    Expression<int>? duration,
    Expression<int>? size,
    Expression<String>? metadataJson,
    Expression<bool>? isOriginal,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (videoId != null) 'video_id': videoId,
      if (absolutePath != null) 'absolute_path': absolutePath,
      if (width != null) 'width': width,
      if (height != null) 'height': height,
      if (duration != null) 'duration': duration,
      if (size != null) 'size': size,
      if (metadataJson != null) 'metadata_json': metadataJson,
      if (isOriginal != null) 'is_original': isOriginal,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  VideoVersionsCompanion copyWith({
    Value<int>? id,
    Value<int>? videoId,
    Value<String>? absolutePath,
    Value<int?>? width,
    Value<int?>? height,
    Value<int>? duration,
    Value<int>? size,
    Value<String>? metadataJson,
    Value<bool>? isOriginal,
    Value<DateTime>? createdAt,
  }) {
    return VideoVersionsCompanion(
      id: id ?? this.id,
      videoId: videoId ?? this.videoId,
      absolutePath: absolutePath ?? this.absolutePath,
      width: width ?? this.width,
      height: height ?? this.height,
      duration: duration ?? this.duration,
      size: size ?? this.size,
      metadataJson: metadataJson ?? this.metadataJson,
      isOriginal: isOriginal ?? this.isOriginal,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (videoId.present) {
      map['video_id'] = Variable<int>(videoId.value);
    }
    if (absolutePath.present) {
      map['absolute_path'] = Variable<String>(absolutePath.value);
    }
    if (width.present) {
      map['width'] = Variable<int>(width.value);
    }
    if (height.present) {
      map['height'] = Variable<int>(height.value);
    }
    if (duration.present) {
      map['duration'] = Variable<int>(duration.value);
    }
    if (size.present) {
      map['size'] = Variable<int>(size.value);
    }
    if (metadataJson.present) {
      map['metadata_json'] = Variable<String>(metadataJson.value);
    }
    if (isOriginal.present) {
      map['is_original'] = Variable<bool>(isOriginal.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VideoVersionsCompanion(')
          ..write('id: $id, ')
          ..write('videoId: $videoId, ')
          ..write('absolutePath: $absolutePath, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('duration: $duration, ')
          ..write('size: $size, ')
          ..write('metadataJson: $metadataJson, ')
          ..write('isOriginal: $isOriginal, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FoldersTable folders = $FoldersTable(this);
  late final $LibraryGroupsTable libraryGroups = $LibraryGroupsTable(this);
  late final $VideosTable videos = $VideosTable(this);
  late final $TagsTable tags = $TagsTable(this);
  late final $TagDefinitionsTable tagDefinitions = $TagDefinitionsTable(this);
  late final $VideoTagsTable videoTags = $VideoTagsTable(this);
  late final $VideoSummariesTable videoSummaries = $VideoSummariesTable(this);
  late final $VideoVersionsTable videoVersions = $VideoVersionsTable(this);
  late final Index videoVersionsVideoId = Index(
    'video_versions_video_id',
    'CREATE INDEX video_versions_video_id ON video_versions (video_id)',
  );
  late final VideosDao videosDao = VideosDao(this as AppDatabase);
  late final FoldersDao foldersDao = FoldersDao(this as AppDatabase);
  late final LibraryGroupsDao libraryGroupsDao = LibraryGroupsDao(
    this as AppDatabase,
  );
  late final TagsDao tagsDao = TagsDao(this as AppDatabase);
  late final VideoSummariesDao videoSummariesDao = VideoSummariesDao(
    this as AppDatabase,
  );
  late final VideoVersionsDao videoVersionsDao = VideoVersionsDao(
    this as AppDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    folders,
    libraryGroups,
    videos,
    tags,
    tagDefinitions,
    videoTags,
    videoSummaries,
    videoVersions,
    videoVersionsVideoId,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'folders',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('videos', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'videos',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('tags', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'videos',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('video_tags', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'tag_definitions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('video_tags', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'videos',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('video_summaries', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'videos',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('video_versions', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$FoldersTableCreateCompanionBuilder =
    FoldersCompanion Function({
      Value<int> id,
      required String path,
      Value<String?> alias,
      Value<String?> groupName,
      Value<String?> securityScopedBookmark,
      Value<bool> isPrivate,
      Value<DateTime> addedAt,
    });
typedef $$FoldersTableUpdateCompanionBuilder =
    FoldersCompanion Function({
      Value<int> id,
      Value<String> path,
      Value<String?> alias,
      Value<String?> groupName,
      Value<String?> securityScopedBookmark,
      Value<bool> isPrivate,
      Value<DateTime> addedAt,
    });

final class $$FoldersTableReferences
    extends BaseReferences<_$AppDatabase, $FoldersTable, Folder> {
  $$FoldersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$VideosTable, List<Video>> _videosRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.videos,
    aliasName: 'folders__id__videos__folder_id',
  );

  $$VideosTableProcessedTableManager get videosRefs {
    final manager = $$VideosTableTableManager(
      $_db,
      $_db.videos,
    ).filter((f) => f.folderId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_videosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$FoldersTableFilterComposer
    extends Composer<_$AppDatabase, $FoldersTable> {
  $$FoldersTableFilterComposer({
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

  ColumnFilters<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alias => $composableBuilder(
    column: $table.alias,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get groupName => $composableBuilder(
    column: $table.groupName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get securityScopedBookmark => $composableBuilder(
    column: $table.securityScopedBookmark,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPrivate => $composableBuilder(
    column: $table.isPrivate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> videosRefs(
    Expression<bool> Function($$VideosTableFilterComposer f) f,
  ) {
    final $$VideosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.videos,
      getReferencedColumn: (t) => t.folderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideosTableFilterComposer(
            $db: $db,
            $table: $db.videos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FoldersTableOrderingComposer
    extends Composer<_$AppDatabase, $FoldersTable> {
  $$FoldersTableOrderingComposer({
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

  ColumnOrderings<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alias => $composableBuilder(
    column: $table.alias,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get groupName => $composableBuilder(
    column: $table.groupName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get securityScopedBookmark => $composableBuilder(
    column: $table.securityScopedBookmark,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPrivate => $composableBuilder(
    column: $table.isPrivate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FoldersTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoldersTable> {
  $$FoldersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get path =>
      $composableBuilder(column: $table.path, builder: (column) => column);

  GeneratedColumn<String> get alias =>
      $composableBuilder(column: $table.alias, builder: (column) => column);

  GeneratedColumn<String> get groupName =>
      $composableBuilder(column: $table.groupName, builder: (column) => column);

  GeneratedColumn<String> get securityScopedBookmark => $composableBuilder(
    column: $table.securityScopedBookmark,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isPrivate =>
      $composableBuilder(column: $table.isPrivate, builder: (column) => column);

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);

  Expression<T> videosRefs<T extends Object>(
    Expression<T> Function($$VideosTableAnnotationComposer a) f,
  ) {
    final $$VideosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.videos,
      getReferencedColumn: (t) => t.folderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideosTableAnnotationComposer(
            $db: $db,
            $table: $db.videos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FoldersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FoldersTable,
          Folder,
          $$FoldersTableFilterComposer,
          $$FoldersTableOrderingComposer,
          $$FoldersTableAnnotationComposer,
          $$FoldersTableCreateCompanionBuilder,
          $$FoldersTableUpdateCompanionBuilder,
          (Folder, $$FoldersTableReferences),
          Folder,
          PrefetchHooks Function({bool videosRefs})
        > {
  $$FoldersTableTableManager(_$AppDatabase db, $FoldersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoldersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoldersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoldersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> path = const Value.absent(),
                Value<String?> alias = const Value.absent(),
                Value<String?> groupName = const Value.absent(),
                Value<String?> securityScopedBookmark = const Value.absent(),
                Value<bool> isPrivate = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
              }) => FoldersCompanion(
                id: id,
                path: path,
                alias: alias,
                groupName: groupName,
                securityScopedBookmark: securityScopedBookmark,
                isPrivate: isPrivate,
                addedAt: addedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String path,
                Value<String?> alias = const Value.absent(),
                Value<String?> groupName = const Value.absent(),
                Value<String?> securityScopedBookmark = const Value.absent(),
                Value<bool> isPrivate = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
              }) => FoldersCompanion.insert(
                id: id,
                path: path,
                alias: alias,
                groupName: groupName,
                securityScopedBookmark: securityScopedBookmark,
                isPrivate: isPrivate,
                addedAt: addedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FoldersTable, Folder>(table),
                  $$FoldersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({videosRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (videosRefs) db.videos],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (videosRefs)
                    await $_getPrefetchedDataByColumns<
                      Folder,
                      $FoldersTable,
                      Video,
                      $VideosTable
                    >(
                      currentTable: table,
                      referencedTable: $$FoldersTableReferences
                          ._videosRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$FoldersTableReferences(db, table, p0).videosRefs,
                      currentColumn: 'id',
                      referencedColumn: 'folder_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$FoldersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FoldersTable,
      Folder,
      $$FoldersTableFilterComposer,
      $$FoldersTableOrderingComposer,
      $$FoldersTableAnnotationComposer,
      $$FoldersTableCreateCompanionBuilder,
      $$FoldersTableUpdateCompanionBuilder,
      (Folder, $$FoldersTableReferences),
      Folder,
      PrefetchHooks Function({bool videosRefs})
    >;
typedef $$LibraryGroupsTableCreateCompanionBuilder =
    LibraryGroupsCompanion Function({
      Value<int> id,
      required String name,
      Value<DateTime> addedAt,
    });
typedef $$LibraryGroupsTableUpdateCompanionBuilder =
    LibraryGroupsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<DateTime> addedAt,
    });

class $$LibraryGroupsTableFilterComposer
    extends Composer<_$AppDatabase, $LibraryGroupsTable> {
  $$LibraryGroupsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LibraryGroupsTableOrderingComposer
    extends Composer<_$AppDatabase, $LibraryGroupsTable> {
  $$LibraryGroupsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LibraryGroupsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LibraryGroupsTable> {
  $$LibraryGroupsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);
}

class $$LibraryGroupsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LibraryGroupsTable,
          LibraryGroup,
          $$LibraryGroupsTableFilterComposer,
          $$LibraryGroupsTableOrderingComposer,
          $$LibraryGroupsTableAnnotationComposer,
          $$LibraryGroupsTableCreateCompanionBuilder,
          $$LibraryGroupsTableUpdateCompanionBuilder,
          (
            LibraryGroup,
            BaseReferences<_$AppDatabase, $LibraryGroupsTable, LibraryGroup>,
          ),
          LibraryGroup,
          PrefetchHooks Function()
        > {
  $$LibraryGroupsTableTableManager(_$AppDatabase db, $LibraryGroupsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LibraryGroupsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LibraryGroupsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LibraryGroupsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
              }) =>
                  LibraryGroupsCompanion(id: id, name: name, addedAt: addedAt),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<DateTime> addedAt = const Value.absent(),
              }) => LibraryGroupsCompanion.insert(
                id: id,
                name: name,
                addedAt: addedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LibraryGroupsTable, LibraryGroup>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LibraryGroupsTable,
                    LibraryGroup
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LibraryGroupsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LibraryGroupsTable,
      LibraryGroup,
      $$LibraryGroupsTableFilterComposer,
      $$LibraryGroupsTableOrderingComposer,
      $$LibraryGroupsTableAnnotationComposer,
      $$LibraryGroupsTableCreateCompanionBuilder,
      $$LibraryGroupsTableUpdateCompanionBuilder,
      (
        LibraryGroup,
        BaseReferences<_$AppDatabase, $LibraryGroupsTable, LibraryGroup>,
      ),
      LibraryGroup,
      PrefetchHooks Function()
    >;
typedef $$VideosTableCreateCompanionBuilder =
    VideosCompanion Function({
      Value<int> id,
      required int folderId,
      required String absolutePath,
      required String title,
      Value<int> duration,
      Value<int> size,
      Value<Uint8List?> thumbnailBlob,
      Value<String> metadataJson,
      Value<String?> thumbnailPath,
      Value<bool> isOffline,
      Value<bool> isFavorite,
      Value<DateTime> addedAt,
      Value<DateTime?> fileCreatedAt,
      Value<bool> aiProcessed,
    });
typedef $$VideosTableUpdateCompanionBuilder =
    VideosCompanion Function({
      Value<int> id,
      Value<int> folderId,
      Value<String> absolutePath,
      Value<String> title,
      Value<int> duration,
      Value<int> size,
      Value<Uint8List?> thumbnailBlob,
      Value<String> metadataJson,
      Value<String?> thumbnailPath,
      Value<bool> isOffline,
      Value<bool> isFavorite,
      Value<DateTime> addedAt,
      Value<DateTime?> fileCreatedAt,
      Value<bool> aiProcessed,
    });

final class $$VideosTableReferences
    extends BaseReferences<_$AppDatabase, $VideosTable, Video> {
  $$VideosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $FoldersTable _folderIdTable(_$AppDatabase db) =>
      db.folders.createAlias('videos__folder_id__folders__id');

  $$FoldersTableProcessedTableManager get folderId {
    final $_column = $_itemColumn<int>('folder_id')!;

    final manager = $$FoldersTableTableManager(
      $_db,
      $_db.folders,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_folderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$TagsTable, List<Tag>> _tagsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.tags,
    aliasName: 'videos__id__tags__video_id',
  );

  $$TagsTableProcessedTableManager get tagsRefs {
    final manager = $$TagsTableTableManager(
      $_db,
      $_db.tags,
    ).filter((f) => f.videoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_tagsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$VideoTagsTable, List<VideoTag>>
  _videoTagsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.videoTags,
    aliasName: 'videos__id__video_tags__video_id',
  );

  $$VideoTagsTableProcessedTableManager get videoTagsRefs {
    final manager = $$VideoTagsTableTableManager(
      $_db,
      $_db.videoTags,
    ).filter((f) => f.videoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_videoTagsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$VideoSummariesTable, List<VideoSummary>>
  _videoSummariesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.videoSummaries,
    aliasName: 'videos__id__video_summaries__video_id',
  );

  $$VideoSummariesTableProcessedTableManager get videoSummariesRefs {
    final manager = $$VideoSummariesTableTableManager(
      $_db,
      $_db.videoSummaries,
    ).filter((f) => f.videoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_videoSummariesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$VideoVersionsTable, List<VideoVersion>>
  _videoVersionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.videoVersions,
    aliasName: 'videos__id__video_versions__video_id',
  );

  $$VideoVersionsTableProcessedTableManager get videoVersionsRefs {
    final manager = $$VideoVersionsTableTableManager(
      $_db,
      $_db.videoVersions,
    ).filter((f) => f.videoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_videoVersionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$VideosTableFilterComposer
    extends Composer<_$AppDatabase, $VideosTable> {
  $$VideosTableFilterComposer({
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

  ColumnFilters<String> get absolutePath => $composableBuilder(
    column: $table.absolutePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get duration => $composableBuilder(
    column: $table.duration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get size => $composableBuilder(
    column: $table.size,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get thumbnailBlob => $composableBuilder(
    column: $table.thumbnailBlob,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get thumbnailPath => $composableBuilder(
    column: $table.thumbnailPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isOffline => $composableBuilder(
    column: $table.isOffline,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fileCreatedAt => $composableBuilder(
    column: $table.fileCreatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get aiProcessed => $composableBuilder(
    column: $table.aiProcessed,
    builder: (column) => ColumnFilters(column),
  );

  $$FoldersTableFilterComposer get folderId {
    final $$FoldersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.folderId,
      referencedTable: $db.folders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoldersTableFilterComposer(
            $db: $db,
            $table: $db.folders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> tagsRefs(
    Expression<bool> Function($$TagsTableFilterComposer f) f,
  ) {
    final $$TagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tags,
      getReferencedColumn: (t) => t.videoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagsTableFilterComposer(
            $db: $db,
            $table: $db.tags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> videoTagsRefs(
    Expression<bool> Function($$VideoTagsTableFilterComposer f) f,
  ) {
    final $$VideoTagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.videoTags,
      getReferencedColumn: (t) => t.videoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideoTagsTableFilterComposer(
            $db: $db,
            $table: $db.videoTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> videoSummariesRefs(
    Expression<bool> Function($$VideoSummariesTableFilterComposer f) f,
  ) {
    final $$VideoSummariesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.videoSummaries,
      getReferencedColumn: (t) => t.videoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideoSummariesTableFilterComposer(
            $db: $db,
            $table: $db.videoSummaries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> videoVersionsRefs(
    Expression<bool> Function($$VideoVersionsTableFilterComposer f) f,
  ) {
    final $$VideoVersionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.videoVersions,
      getReferencedColumn: (t) => t.videoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideoVersionsTableFilterComposer(
            $db: $db,
            $table: $db.videoVersions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VideosTableOrderingComposer
    extends Composer<_$AppDatabase, $VideosTable> {
  $$VideosTableOrderingComposer({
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

  ColumnOrderings<String> get absolutePath => $composableBuilder(
    column: $table.absolutePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get duration => $composableBuilder(
    column: $table.duration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get size => $composableBuilder(
    column: $table.size,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get thumbnailBlob => $composableBuilder(
    column: $table.thumbnailBlob,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get thumbnailPath => $composableBuilder(
    column: $table.thumbnailPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isOffline => $composableBuilder(
    column: $table.isOffline,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fileCreatedAt => $composableBuilder(
    column: $table.fileCreatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get aiProcessed => $composableBuilder(
    column: $table.aiProcessed,
    builder: (column) => ColumnOrderings(column),
  );

  $$FoldersTableOrderingComposer get folderId {
    final $$FoldersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.folderId,
      referencedTable: $db.folders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoldersTableOrderingComposer(
            $db: $db,
            $table: $db.folders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VideosTableAnnotationComposer
    extends Composer<_$AppDatabase, $VideosTable> {
  $$VideosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get absolutePath => $composableBuilder(
    column: $table.absolutePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get duration =>
      $composableBuilder(column: $table.duration, builder: (column) => column);

  GeneratedColumn<int> get size =>
      $composableBuilder(column: $table.size, builder: (column) => column);

  GeneratedColumn<Uint8List> get thumbnailBlob => $composableBuilder(
    column: $table.thumbnailBlob,
    builder: (column) => column,
  );

  GeneratedColumn<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get thumbnailPath => $composableBuilder(
    column: $table.thumbnailPath,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isOffline =>
      $composableBuilder(column: $table.isOffline, builder: (column) => column);

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get fileCreatedAt => $composableBuilder(
    column: $table.fileCreatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get aiProcessed => $composableBuilder(
    column: $table.aiProcessed,
    builder: (column) => column,
  );

  $$FoldersTableAnnotationComposer get folderId {
    final $$FoldersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.folderId,
      referencedTable: $db.folders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoldersTableAnnotationComposer(
            $db: $db,
            $table: $db.folders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> tagsRefs<T extends Object>(
    Expression<T> Function($$TagsTableAnnotationComposer a) f,
  ) {
    final $$TagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tags,
      getReferencedColumn: (t) => t.videoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagsTableAnnotationComposer(
            $db: $db,
            $table: $db.tags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> videoTagsRefs<T extends Object>(
    Expression<T> Function($$VideoTagsTableAnnotationComposer a) f,
  ) {
    final $$VideoTagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.videoTags,
      getReferencedColumn: (t) => t.videoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideoTagsTableAnnotationComposer(
            $db: $db,
            $table: $db.videoTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> videoSummariesRefs<T extends Object>(
    Expression<T> Function($$VideoSummariesTableAnnotationComposer a) f,
  ) {
    final $$VideoSummariesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.videoSummaries,
      getReferencedColumn: (t) => t.videoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideoSummariesTableAnnotationComposer(
            $db: $db,
            $table: $db.videoSummaries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> videoVersionsRefs<T extends Object>(
    Expression<T> Function($$VideoVersionsTableAnnotationComposer a) f,
  ) {
    final $$VideoVersionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.videoVersions,
      getReferencedColumn: (t) => t.videoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideoVersionsTableAnnotationComposer(
            $db: $db,
            $table: $db.videoVersions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VideosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VideosTable,
          Video,
          $$VideosTableFilterComposer,
          $$VideosTableOrderingComposer,
          $$VideosTableAnnotationComposer,
          $$VideosTableCreateCompanionBuilder,
          $$VideosTableUpdateCompanionBuilder,
          (Video, $$VideosTableReferences),
          Video,
          PrefetchHooks Function({
            bool folderId,
            bool tagsRefs,
            bool videoTagsRefs,
            bool videoSummariesRefs,
            bool videoVersionsRefs,
          })
        > {
  $$VideosTableTableManager(_$AppDatabase db, $VideosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VideosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VideosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VideosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> folderId = const Value.absent(),
                Value<String> absolutePath = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> duration = const Value.absent(),
                Value<int> size = const Value.absent(),
                Value<Uint8List?> thumbnailBlob = const Value.absent(),
                Value<String> metadataJson = const Value.absent(),
                Value<String?> thumbnailPath = const Value.absent(),
                Value<bool> isOffline = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
                Value<DateTime?> fileCreatedAt = const Value.absent(),
                Value<bool> aiProcessed = const Value.absent(),
              }) => VideosCompanion(
                id: id,
                folderId: folderId,
                absolutePath: absolutePath,
                title: title,
                duration: duration,
                size: size,
                thumbnailBlob: thumbnailBlob,
                metadataJson: metadataJson,
                thumbnailPath: thumbnailPath,
                isOffline: isOffline,
                isFavorite: isFavorite,
                addedAt: addedAt,
                fileCreatedAt: fileCreatedAt,
                aiProcessed: aiProcessed,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int folderId,
                required String absolutePath,
                required String title,
                Value<int> duration = const Value.absent(),
                Value<int> size = const Value.absent(),
                Value<Uint8List?> thumbnailBlob = const Value.absent(),
                Value<String> metadataJson = const Value.absent(),
                Value<String?> thumbnailPath = const Value.absent(),
                Value<bool> isOffline = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
                Value<DateTime?> fileCreatedAt = const Value.absent(),
                Value<bool> aiProcessed = const Value.absent(),
              }) => VideosCompanion.insert(
                id: id,
                folderId: folderId,
                absolutePath: absolutePath,
                title: title,
                duration: duration,
                size: size,
                thumbnailBlob: thumbnailBlob,
                metadataJson: metadataJson,
                thumbnailPath: thumbnailPath,
                isOffline: isOffline,
                isFavorite: isFavorite,
                addedAt: addedAt,
                fileCreatedAt: fileCreatedAt,
                aiProcessed: aiProcessed,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VideosTable, Video>(table),
                  $$VideosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                folderId = false,
                tagsRefs = false,
                videoTagsRefs = false,
                videoSummariesRefs = false,
                videoVersionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (tagsRefs) db.tags,
                    if (videoTagsRefs) db.videoTags,
                    if (videoSummariesRefs) db.videoSummaries,
                    if (videoVersionsRefs) db.videoVersions,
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
                        if (folderId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.folderId,
                                    referencedTable: $$VideosTableReferences
                                        ._folderIdTable(db),
                                    referencedColumn: $$VideosTableReferences
                                        ._folderIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (tagsRefs)
                        await $_getPrefetchedDataByColumns<
                          Video,
                          $VideosTable,
                          Tag,
                          $TagsTable
                        >(
                          currentTable: table,
                          referencedTable: $$VideosTableReferences
                              ._tagsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VideosTableReferences(db, table, p0).tagsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'video_id',
                          typedResults: items,
                        ),
                      if (videoTagsRefs)
                        await $_getPrefetchedDataByColumns<
                          Video,
                          $VideosTable,
                          VideoTag,
                          $VideoTagsTable
                        >(
                          currentTable: table,
                          referencedTable: $$VideosTableReferences
                              ._videoTagsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VideosTableReferences(
                                db,
                                table,
                                p0,
                              ).videoTagsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'video_id',
                          typedResults: items,
                        ),
                      if (videoSummariesRefs)
                        await $_getPrefetchedDataByColumns<
                          Video,
                          $VideosTable,
                          VideoSummary,
                          $VideoSummariesTable
                        >(
                          currentTable: table,
                          referencedTable: $$VideosTableReferences
                              ._videoSummariesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VideosTableReferences(
                                db,
                                table,
                                p0,
                              ).videoSummariesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'video_id',
                          typedResults: items,
                        ),
                      if (videoVersionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Video,
                          $VideosTable,
                          VideoVersion,
                          $VideoVersionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$VideosTableReferences
                              ._videoVersionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VideosTableReferences(
                                db,
                                table,
                                p0,
                              ).videoVersionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'video_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$VideosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VideosTable,
      Video,
      $$VideosTableFilterComposer,
      $$VideosTableOrderingComposer,
      $$VideosTableAnnotationComposer,
      $$VideosTableCreateCompanionBuilder,
      $$VideosTableUpdateCompanionBuilder,
      (Video, $$VideosTableReferences),
      Video,
      PrefetchHooks Function({
        bool folderId,
        bool tagsRefs,
        bool videoTagsRefs,
        bool videoSummariesRefs,
        bool videoVersionsRefs,
      })
    >;
typedef $$TagsTableCreateCompanionBuilder =
    TagsCompanion Function({
      Value<int> id,
      required int videoId,
      required String tagText,
      Value<String> source,
    });
typedef $$TagsTableUpdateCompanionBuilder =
    TagsCompanion Function({
      Value<int> id,
      Value<int> videoId,
      Value<String> tagText,
      Value<String> source,
    });

final class $$TagsTableReferences
    extends BaseReferences<_$AppDatabase, $TagsTable, Tag> {
  $$TagsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VideosTable _videoIdTable(_$AppDatabase db) =>
      db.videos.createAlias('tags__video_id__videos__id');

  $$VideosTableProcessedTableManager get videoId {
    final $_column = $_itemColumn<int>('video_id')!;

    final manager = $$VideosTableTableManager(
      $_db,
      $_db.videos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_videoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TagsTableFilterComposer extends Composer<_$AppDatabase, $TagsTable> {
  $$TagsTableFilterComposer({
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

  ColumnFilters<String> get tagText => $composableBuilder(
    column: $table.tagText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  $$VideosTableFilterComposer get videoId {
    final $$VideosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.videoId,
      referencedTable: $db.videos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideosTableFilterComposer(
            $db: $db,
            $table: $db.videos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TagsTableOrderingComposer extends Composer<_$AppDatabase, $TagsTable> {
  $$TagsTableOrderingComposer({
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

  ColumnOrderings<String> get tagText => $composableBuilder(
    column: $table.tagText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  $$VideosTableOrderingComposer get videoId {
    final $$VideosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.videoId,
      referencedTable: $db.videos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideosTableOrderingComposer(
            $db: $db,
            $table: $db.videos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TagsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TagsTable> {
  $$TagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tagText =>
      $composableBuilder(column: $table.tagText, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  $$VideosTableAnnotationComposer get videoId {
    final $$VideosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.videoId,
      referencedTable: $db.videos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideosTableAnnotationComposer(
            $db: $db,
            $table: $db.videos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TagsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TagsTable,
          Tag,
          $$TagsTableFilterComposer,
          $$TagsTableOrderingComposer,
          $$TagsTableAnnotationComposer,
          $$TagsTableCreateCompanionBuilder,
          $$TagsTableUpdateCompanionBuilder,
          (Tag, $$TagsTableReferences),
          Tag,
          PrefetchHooks Function({bool videoId})
        > {
  $$TagsTableTableManager(_$AppDatabase db, $TagsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> videoId = const Value.absent(),
                Value<String> tagText = const Value.absent(),
                Value<String> source = const Value.absent(),
              }) => TagsCompanion(
                id: id,
                videoId: videoId,
                tagText: tagText,
                source: source,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int videoId,
                required String tagText,
                Value<String> source = const Value.absent(),
              }) => TagsCompanion.insert(
                id: id,
                videoId: videoId,
                tagText: tagText,
                source: source,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TagsTable, Tag>(table),
                  $$TagsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({videoId = false}) {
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
                    if (videoId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.videoId,
                                referencedTable: $$TagsTableReferences
                                    ._videoIdTable(db),
                                referencedColumn: $$TagsTableReferences
                                    ._videoIdTable(db)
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

typedef $$TagsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TagsTable,
      Tag,
      $$TagsTableFilterComposer,
      $$TagsTableOrderingComposer,
      $$TagsTableAnnotationComposer,
      $$TagsTableCreateCompanionBuilder,
      $$TagsTableUpdateCompanionBuilder,
      (Tag, $$TagsTableReferences),
      Tag,
      PrefetchHooks Function({bool videoId})
    >;
typedef $$TagDefinitionsTableCreateCompanionBuilder =
    TagDefinitionsCompanion Function({
      Value<int> id,
      required String name,
      Value<String> source,
      Value<DateTime> createdAt,
    });
typedef $$TagDefinitionsTableUpdateCompanionBuilder =
    TagDefinitionsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> source,
      Value<DateTime> createdAt,
    });

final class $$TagDefinitionsTableReferences
    extends BaseReferences<_$AppDatabase, $TagDefinitionsTable, TagDefinition> {
  $$TagDefinitionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$VideoTagsTable, List<VideoTag>>
  _videoTagsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.videoTags,
    aliasName: 'tag_definitions__id__video_tags__tag_id',
  );

  $$VideoTagsTableProcessedTableManager get videoTagsRefs {
    final manager = $$VideoTagsTableTableManager(
      $_db,
      $_db.videoTags,
    ).filter((f) => f.tagId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_videoTagsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TagDefinitionsTableFilterComposer
    extends Composer<_$AppDatabase, $TagDefinitionsTable> {
  $$TagDefinitionsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> videoTagsRefs(
    Expression<bool> Function($$VideoTagsTableFilterComposer f) f,
  ) {
    final $$VideoTagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.videoTags,
      getReferencedColumn: (t) => t.tagId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideoTagsTableFilterComposer(
            $db: $db,
            $table: $db.videoTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TagDefinitionsTableOrderingComposer
    extends Composer<_$AppDatabase, $TagDefinitionsTable> {
  $$TagDefinitionsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TagDefinitionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TagDefinitionsTable> {
  $$TagDefinitionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> videoTagsRefs<T extends Object>(
    Expression<T> Function($$VideoTagsTableAnnotationComposer a) f,
  ) {
    final $$VideoTagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.videoTags,
      getReferencedColumn: (t) => t.tagId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideoTagsTableAnnotationComposer(
            $db: $db,
            $table: $db.videoTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TagDefinitionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TagDefinitionsTable,
          TagDefinition,
          $$TagDefinitionsTableFilterComposer,
          $$TagDefinitionsTableOrderingComposer,
          $$TagDefinitionsTableAnnotationComposer,
          $$TagDefinitionsTableCreateCompanionBuilder,
          $$TagDefinitionsTableUpdateCompanionBuilder,
          (TagDefinition, $$TagDefinitionsTableReferences),
          TagDefinition,
          PrefetchHooks Function({bool videoTagsRefs})
        > {
  $$TagDefinitionsTableTableManager(
    _$AppDatabase db,
    $TagDefinitionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TagDefinitionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TagDefinitionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TagDefinitionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => TagDefinitionsCompanion(
                id: id,
                name: name,
                source: source,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> source = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => TagDefinitionsCompanion.insert(
                id: id,
                name: name,
                source: source,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TagDefinitionsTable, TagDefinition>(table),
                  $$TagDefinitionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({videoTagsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (videoTagsRefs) db.videoTags],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (videoTagsRefs)
                    await $_getPrefetchedDataByColumns<
                      TagDefinition,
                      $TagDefinitionsTable,
                      VideoTag,
                      $VideoTagsTable
                    >(
                      currentTable: table,
                      referencedTable: $$TagDefinitionsTableReferences
                          ._videoTagsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$TagDefinitionsTableReferences(
                            db,
                            table,
                            p0,
                          ).videoTagsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'tag_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TagDefinitionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TagDefinitionsTable,
      TagDefinition,
      $$TagDefinitionsTableFilterComposer,
      $$TagDefinitionsTableOrderingComposer,
      $$TagDefinitionsTableAnnotationComposer,
      $$TagDefinitionsTableCreateCompanionBuilder,
      $$TagDefinitionsTableUpdateCompanionBuilder,
      (TagDefinition, $$TagDefinitionsTableReferences),
      TagDefinition,
      PrefetchHooks Function({bool videoTagsRefs})
    >;
typedef $$VideoTagsTableCreateCompanionBuilder =
    VideoTagsCompanion Function({
      required int videoId,
      required int tagId,
      Value<int> rowid,
    });
typedef $$VideoTagsTableUpdateCompanionBuilder =
    VideoTagsCompanion Function({
      Value<int> videoId,
      Value<int> tagId,
      Value<int> rowid,
    });

final class $$VideoTagsTableReferences
    extends BaseReferences<_$AppDatabase, $VideoTagsTable, VideoTag> {
  $$VideoTagsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VideosTable _videoIdTable(_$AppDatabase db) =>
      db.videos.createAlias('video_tags__video_id__videos__id');

  $$VideosTableProcessedTableManager get videoId {
    final $_column = $_itemColumn<int>('video_id')!;

    final manager = $$VideosTableTableManager(
      $_db,
      $_db.videos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_videoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TagDefinitionsTable _tagIdTable(_$AppDatabase db) =>
      db.tagDefinitions.createAlias('video_tags__tag_id__tag_definitions__id');

  $$TagDefinitionsTableProcessedTableManager get tagId {
    final $_column = $_itemColumn<int>('tag_id')!;

    final manager = $$TagDefinitionsTableTableManager(
      $_db,
      $_db.tagDefinitions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tagIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$VideoTagsTableFilterComposer
    extends Composer<_$AppDatabase, $VideoTagsTable> {
  $$VideoTagsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$VideosTableFilterComposer get videoId {
    final $$VideosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.videoId,
      referencedTable: $db.videos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideosTableFilterComposer(
            $db: $db,
            $table: $db.videos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TagDefinitionsTableFilterComposer get tagId {
    final $$TagDefinitionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.tagDefinitions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagDefinitionsTableFilterComposer(
            $db: $db,
            $table: $db.tagDefinitions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VideoTagsTableOrderingComposer
    extends Composer<_$AppDatabase, $VideoTagsTable> {
  $$VideoTagsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$VideosTableOrderingComposer get videoId {
    final $$VideosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.videoId,
      referencedTable: $db.videos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideosTableOrderingComposer(
            $db: $db,
            $table: $db.videos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TagDefinitionsTableOrderingComposer get tagId {
    final $$TagDefinitionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.tagDefinitions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagDefinitionsTableOrderingComposer(
            $db: $db,
            $table: $db.tagDefinitions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VideoTagsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VideoTagsTable> {
  $$VideoTagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$VideosTableAnnotationComposer get videoId {
    final $$VideosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.videoId,
      referencedTable: $db.videos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideosTableAnnotationComposer(
            $db: $db,
            $table: $db.videos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TagDefinitionsTableAnnotationComposer get tagId {
    final $$TagDefinitionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.tagDefinitions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagDefinitionsTableAnnotationComposer(
            $db: $db,
            $table: $db.tagDefinitions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VideoTagsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VideoTagsTable,
          VideoTag,
          $$VideoTagsTableFilterComposer,
          $$VideoTagsTableOrderingComposer,
          $$VideoTagsTableAnnotationComposer,
          $$VideoTagsTableCreateCompanionBuilder,
          $$VideoTagsTableUpdateCompanionBuilder,
          (VideoTag, $$VideoTagsTableReferences),
          VideoTag,
          PrefetchHooks Function({bool videoId, bool tagId})
        > {
  $$VideoTagsTableTableManager(_$AppDatabase db, $VideoTagsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VideoTagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VideoTagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VideoTagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> videoId = const Value.absent(),
                Value<int> tagId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VideoTagsCompanion(
                videoId: videoId,
                tagId: tagId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int videoId,
                required int tagId,
                Value<int> rowid = const Value.absent(),
              }) => VideoTagsCompanion.insert(
                videoId: videoId,
                tagId: tagId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VideoTagsTable, VideoTag>(table),
                  $$VideoTagsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({videoId = false, tagId = false}) {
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
                    if (videoId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.videoId,
                                referencedTable: $$VideoTagsTableReferences
                                    ._videoIdTable(db),
                                referencedColumn: $$VideoTagsTableReferences
                                    ._videoIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (tagId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.tagId,
                                referencedTable: $$VideoTagsTableReferences
                                    ._tagIdTable(db),
                                referencedColumn: $$VideoTagsTableReferences
                                    ._tagIdTable(db)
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

typedef $$VideoTagsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VideoTagsTable,
      VideoTag,
      $$VideoTagsTableFilterComposer,
      $$VideoTagsTableOrderingComposer,
      $$VideoTagsTableAnnotationComposer,
      $$VideoTagsTableCreateCompanionBuilder,
      $$VideoTagsTableUpdateCompanionBuilder,
      (VideoTag, $$VideoTagsTableReferences),
      VideoTag,
      PrefetchHooks Function({bool videoId, bool tagId})
    >;
typedef $$VideoSummariesTableCreateCompanionBuilder =
    VideoSummariesCompanion Function({
      Value<int> videoId,
      required String transcriptText,
      required String summaryJson,
      required String transcriptModel,
      required String summaryModel,
      required int sourceVideoSize,
      required DateTime sourceVideoModifiedAt,
      Value<DateTime> generatedAt,
      Value<DateTime> updatedAt,
    });
typedef $$VideoSummariesTableUpdateCompanionBuilder =
    VideoSummariesCompanion Function({
      Value<int> videoId,
      Value<String> transcriptText,
      Value<String> summaryJson,
      Value<String> transcriptModel,
      Value<String> summaryModel,
      Value<int> sourceVideoSize,
      Value<DateTime> sourceVideoModifiedAt,
      Value<DateTime> generatedAt,
      Value<DateTime> updatedAt,
    });

final class $$VideoSummariesTableReferences
    extends BaseReferences<_$AppDatabase, $VideoSummariesTable, VideoSummary> {
  $$VideoSummariesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VideosTable _videoIdTable(_$AppDatabase db) =>
      db.videos.createAlias('video_summaries__video_id__videos__id');

  $$VideosTableProcessedTableManager get videoId {
    final $_column = $_itemColumn<int>('video_id')!;

    final manager = $$VideosTableTableManager(
      $_db,
      $_db.videos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_videoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$VideoSummariesTableFilterComposer
    extends Composer<_$AppDatabase, $VideoSummariesTable> {
  $$VideoSummariesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get transcriptText => $composableBuilder(
    column: $table.transcriptText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summaryJson => $composableBuilder(
    column: $table.summaryJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transcriptModel => $composableBuilder(
    column: $table.transcriptModel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summaryModel => $composableBuilder(
    column: $table.summaryModel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sourceVideoSize => $composableBuilder(
    column: $table.sourceVideoSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get sourceVideoModifiedAt => $composableBuilder(
    column: $table.sourceVideoModifiedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get generatedAt => $composableBuilder(
    column: $table.generatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$VideosTableFilterComposer get videoId {
    final $$VideosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.videoId,
      referencedTable: $db.videos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideosTableFilterComposer(
            $db: $db,
            $table: $db.videos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VideoSummariesTableOrderingComposer
    extends Composer<_$AppDatabase, $VideoSummariesTable> {
  $$VideoSummariesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get transcriptText => $composableBuilder(
    column: $table.transcriptText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summaryJson => $composableBuilder(
    column: $table.summaryJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transcriptModel => $composableBuilder(
    column: $table.transcriptModel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summaryModel => $composableBuilder(
    column: $table.summaryModel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sourceVideoSize => $composableBuilder(
    column: $table.sourceVideoSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get sourceVideoModifiedAt => $composableBuilder(
    column: $table.sourceVideoModifiedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get generatedAt => $composableBuilder(
    column: $table.generatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$VideosTableOrderingComposer get videoId {
    final $$VideosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.videoId,
      referencedTable: $db.videos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideosTableOrderingComposer(
            $db: $db,
            $table: $db.videos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VideoSummariesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VideoSummariesTable> {
  $$VideoSummariesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get transcriptText => $composableBuilder(
    column: $table.transcriptText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get summaryJson => $composableBuilder(
    column: $table.summaryJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transcriptModel => $composableBuilder(
    column: $table.transcriptModel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get summaryModel => $composableBuilder(
    column: $table.summaryModel,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sourceVideoSize => $composableBuilder(
    column: $table.sourceVideoSize,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get sourceVideoModifiedAt => $composableBuilder(
    column: $table.sourceVideoModifiedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get generatedAt => $composableBuilder(
    column: $table.generatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$VideosTableAnnotationComposer get videoId {
    final $$VideosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.videoId,
      referencedTable: $db.videos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideosTableAnnotationComposer(
            $db: $db,
            $table: $db.videos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VideoSummariesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VideoSummariesTable,
          VideoSummary,
          $$VideoSummariesTableFilterComposer,
          $$VideoSummariesTableOrderingComposer,
          $$VideoSummariesTableAnnotationComposer,
          $$VideoSummariesTableCreateCompanionBuilder,
          $$VideoSummariesTableUpdateCompanionBuilder,
          (VideoSummary, $$VideoSummariesTableReferences),
          VideoSummary,
          PrefetchHooks Function({bool videoId})
        > {
  $$VideoSummariesTableTableManager(
    _$AppDatabase db,
    $VideoSummariesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VideoSummariesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VideoSummariesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VideoSummariesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> videoId = const Value.absent(),
                Value<String> transcriptText = const Value.absent(),
                Value<String> summaryJson = const Value.absent(),
                Value<String> transcriptModel = const Value.absent(),
                Value<String> summaryModel = const Value.absent(),
                Value<int> sourceVideoSize = const Value.absent(),
                Value<DateTime> sourceVideoModifiedAt = const Value.absent(),
                Value<DateTime> generatedAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => VideoSummariesCompanion(
                videoId: videoId,
                transcriptText: transcriptText,
                summaryJson: summaryJson,
                transcriptModel: transcriptModel,
                summaryModel: summaryModel,
                sourceVideoSize: sourceVideoSize,
                sourceVideoModifiedAt: sourceVideoModifiedAt,
                generatedAt: generatedAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> videoId = const Value.absent(),
                required String transcriptText,
                required String summaryJson,
                required String transcriptModel,
                required String summaryModel,
                required int sourceVideoSize,
                required DateTime sourceVideoModifiedAt,
                Value<DateTime> generatedAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => VideoSummariesCompanion.insert(
                videoId: videoId,
                transcriptText: transcriptText,
                summaryJson: summaryJson,
                transcriptModel: transcriptModel,
                summaryModel: summaryModel,
                sourceVideoSize: sourceVideoSize,
                sourceVideoModifiedAt: sourceVideoModifiedAt,
                generatedAt: generatedAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VideoSummariesTable, VideoSummary>(table),
                  $$VideoSummariesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({videoId = false}) {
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
                    if (videoId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.videoId,
                                referencedTable: $$VideoSummariesTableReferences
                                    ._videoIdTable(db),
                                referencedColumn:
                                    $$VideoSummariesTableReferences
                                        ._videoIdTable(db)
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

typedef $$VideoSummariesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VideoSummariesTable,
      VideoSummary,
      $$VideoSummariesTableFilterComposer,
      $$VideoSummariesTableOrderingComposer,
      $$VideoSummariesTableAnnotationComposer,
      $$VideoSummariesTableCreateCompanionBuilder,
      $$VideoSummariesTableUpdateCompanionBuilder,
      (VideoSummary, $$VideoSummariesTableReferences),
      VideoSummary,
      PrefetchHooks Function({bool videoId})
    >;
typedef $$VideoVersionsTableCreateCompanionBuilder =
    VideoVersionsCompanion Function({
      Value<int> id,
      required int videoId,
      required String absolutePath,
      Value<int?> width,
      Value<int?> height,
      Value<int> duration,
      Value<int> size,
      Value<String> metadataJson,
      Value<bool> isOriginal,
      Value<DateTime> createdAt,
    });
typedef $$VideoVersionsTableUpdateCompanionBuilder =
    VideoVersionsCompanion Function({
      Value<int> id,
      Value<int> videoId,
      Value<String> absolutePath,
      Value<int?> width,
      Value<int?> height,
      Value<int> duration,
      Value<int> size,
      Value<String> metadataJson,
      Value<bool> isOriginal,
      Value<DateTime> createdAt,
    });

final class $$VideoVersionsTableReferences
    extends BaseReferences<_$AppDatabase, $VideoVersionsTable, VideoVersion> {
  $$VideoVersionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VideosTable _videoIdTable(_$AppDatabase db) =>
      db.videos.createAlias('video_versions__video_id__videos__id');

  $$VideosTableProcessedTableManager get videoId {
    final $_column = $_itemColumn<int>('video_id')!;

    final manager = $$VideosTableTableManager(
      $_db,
      $_db.videos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_videoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$VideoVersionsTableFilterComposer
    extends Composer<_$AppDatabase, $VideoVersionsTable> {
  $$VideoVersionsTableFilterComposer({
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

  ColumnFilters<String> get absolutePath => $composableBuilder(
    column: $table.absolutePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get width => $composableBuilder(
    column: $table.width,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get duration => $composableBuilder(
    column: $table.duration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get size => $composableBuilder(
    column: $table.size,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isOriginal => $composableBuilder(
    column: $table.isOriginal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$VideosTableFilterComposer get videoId {
    final $$VideosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.videoId,
      referencedTable: $db.videos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideosTableFilterComposer(
            $db: $db,
            $table: $db.videos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VideoVersionsTableOrderingComposer
    extends Composer<_$AppDatabase, $VideoVersionsTable> {
  $$VideoVersionsTableOrderingComposer({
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

  ColumnOrderings<String> get absolutePath => $composableBuilder(
    column: $table.absolutePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get width => $composableBuilder(
    column: $table.width,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get duration => $composableBuilder(
    column: $table.duration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get size => $composableBuilder(
    column: $table.size,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isOriginal => $composableBuilder(
    column: $table.isOriginal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$VideosTableOrderingComposer get videoId {
    final $$VideosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.videoId,
      referencedTable: $db.videos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideosTableOrderingComposer(
            $db: $db,
            $table: $db.videos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VideoVersionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VideoVersionsTable> {
  $$VideoVersionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get absolutePath => $composableBuilder(
    column: $table.absolutePath,
    builder: (column) => column,
  );

  GeneratedColumn<int> get width =>
      $composableBuilder(column: $table.width, builder: (column) => column);

  GeneratedColumn<int> get height =>
      $composableBuilder(column: $table.height, builder: (column) => column);

  GeneratedColumn<int> get duration =>
      $composableBuilder(column: $table.duration, builder: (column) => column);

  GeneratedColumn<int> get size =>
      $composableBuilder(column: $table.size, builder: (column) => column);

  GeneratedColumn<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isOriginal => $composableBuilder(
    column: $table.isOriginal,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$VideosTableAnnotationComposer get videoId {
    final $$VideosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.videoId,
      referencedTable: $db.videos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideosTableAnnotationComposer(
            $db: $db,
            $table: $db.videos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VideoVersionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VideoVersionsTable,
          VideoVersion,
          $$VideoVersionsTableFilterComposer,
          $$VideoVersionsTableOrderingComposer,
          $$VideoVersionsTableAnnotationComposer,
          $$VideoVersionsTableCreateCompanionBuilder,
          $$VideoVersionsTableUpdateCompanionBuilder,
          (VideoVersion, $$VideoVersionsTableReferences),
          VideoVersion,
          PrefetchHooks Function({bool videoId})
        > {
  $$VideoVersionsTableTableManager(_$AppDatabase db, $VideoVersionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VideoVersionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VideoVersionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VideoVersionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> videoId = const Value.absent(),
                Value<String> absolutePath = const Value.absent(),
                Value<int?> width = const Value.absent(),
                Value<int?> height = const Value.absent(),
                Value<int> duration = const Value.absent(),
                Value<int> size = const Value.absent(),
                Value<String> metadataJson = const Value.absent(),
                Value<bool> isOriginal = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => VideoVersionsCompanion(
                id: id,
                videoId: videoId,
                absolutePath: absolutePath,
                width: width,
                height: height,
                duration: duration,
                size: size,
                metadataJson: metadataJson,
                isOriginal: isOriginal,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int videoId,
                required String absolutePath,
                Value<int?> width = const Value.absent(),
                Value<int?> height = const Value.absent(),
                Value<int> duration = const Value.absent(),
                Value<int> size = const Value.absent(),
                Value<String> metadataJson = const Value.absent(),
                Value<bool> isOriginal = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => VideoVersionsCompanion.insert(
                id: id,
                videoId: videoId,
                absolutePath: absolutePath,
                width: width,
                height: height,
                duration: duration,
                size: size,
                metadataJson: metadataJson,
                isOriginal: isOriginal,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VideoVersionsTable, VideoVersion>(table),
                  $$VideoVersionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({videoId = false}) {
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
                    if (videoId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.videoId,
                                referencedTable: $$VideoVersionsTableReferences
                                    ._videoIdTable(db),
                                referencedColumn: $$VideoVersionsTableReferences
                                    ._videoIdTable(db)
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

typedef $$VideoVersionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VideoVersionsTable,
      VideoVersion,
      $$VideoVersionsTableFilterComposer,
      $$VideoVersionsTableOrderingComposer,
      $$VideoVersionsTableAnnotationComposer,
      $$VideoVersionsTableCreateCompanionBuilder,
      $$VideoVersionsTableUpdateCompanionBuilder,
      (VideoVersion, $$VideoVersionsTableReferences),
      VideoVersion,
      PrefetchHooks Function({bool videoId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FoldersTableTableManager get folders =>
      $$FoldersTableTableManager(_db, _db.folders);
  $$LibraryGroupsTableTableManager get libraryGroups =>
      $$LibraryGroupsTableTableManager(_db, _db.libraryGroups);
  $$VideosTableTableManager get videos =>
      $$VideosTableTableManager(_db, _db.videos);
  $$TagsTableTableManager get tags => $$TagsTableTableManager(_db, _db.tags);
  $$TagDefinitionsTableTableManager get tagDefinitions =>
      $$TagDefinitionsTableTableManager(_db, _db.tagDefinitions);
  $$VideoTagsTableTableManager get videoTags =>
      $$VideoTagsTableTableManager(_db, _db.videoTags);
  $$VideoSummariesTableTableManager get videoSummaries =>
      $$VideoSummariesTableTableManager(_db, _db.videoSummaries);
  $$VideoVersionsTableTableManager get videoVersions =>
      $$VideoVersionsTableTableManager(_db, _db.videoVersions);
}

mixin _$VideosDaoMixin on DatabaseAccessor<AppDatabase> {
  $FoldersTable get folders => attachedDatabase.folders;
  $VideosTable get videos => attachedDatabase.videos;
  $TagDefinitionsTable get tagDefinitions => attachedDatabase.tagDefinitions;
  $VideoTagsTable get videoTags => attachedDatabase.videoTags;
  VideosDaoManager get managers => VideosDaoManager(this);
}

class VideosDaoManager {
  final _$VideosDaoMixin _db;
  VideosDaoManager(this._db);
  $$FoldersTableTableManager get folders =>
      $$FoldersTableTableManager(_db.attachedDatabase, _db.folders);
  $$VideosTableTableManager get videos =>
      $$VideosTableTableManager(_db.attachedDatabase, _db.videos);
  $$TagDefinitionsTableTableManager get tagDefinitions =>
      $$TagDefinitionsTableTableManager(
        _db.attachedDatabase,
        _db.tagDefinitions,
      );
  $$VideoTagsTableTableManager get videoTags =>
      $$VideoTagsTableTableManager(_db.attachedDatabase, _db.videoTags);
}

mixin _$FoldersDaoMixin on DatabaseAccessor<AppDatabase> {
  $FoldersTable get folders => attachedDatabase.folders;
  FoldersDaoManager get managers => FoldersDaoManager(this);
}

class FoldersDaoManager {
  final _$FoldersDaoMixin _db;
  FoldersDaoManager(this._db);
  $$FoldersTableTableManager get folders =>
      $$FoldersTableTableManager(_db.attachedDatabase, _db.folders);
}

mixin _$LibraryGroupsDaoMixin on DatabaseAccessor<AppDatabase> {
  $LibraryGroupsTable get libraryGroups => attachedDatabase.libraryGroups;
  LibraryGroupsDaoManager get managers => LibraryGroupsDaoManager(this);
}

class LibraryGroupsDaoManager {
  final _$LibraryGroupsDaoMixin _db;
  LibraryGroupsDaoManager(this._db);
  $$LibraryGroupsTableTableManager get libraryGroups =>
      $$LibraryGroupsTableTableManager(_db.attachedDatabase, _db.libraryGroups);
}

mixin _$TagsDaoMixin on DatabaseAccessor<AppDatabase> {
  $FoldersTable get folders => attachedDatabase.folders;
  $VideosTable get videos => attachedDatabase.videos;
  $TagDefinitionsTable get tagDefinitions => attachedDatabase.tagDefinitions;
  $VideoTagsTable get videoTags => attachedDatabase.videoTags;
  TagsDaoManager get managers => TagsDaoManager(this);
}

class TagsDaoManager {
  final _$TagsDaoMixin _db;
  TagsDaoManager(this._db);
  $$FoldersTableTableManager get folders =>
      $$FoldersTableTableManager(_db.attachedDatabase, _db.folders);
  $$VideosTableTableManager get videos =>
      $$VideosTableTableManager(_db.attachedDatabase, _db.videos);
  $$TagDefinitionsTableTableManager get tagDefinitions =>
      $$TagDefinitionsTableTableManager(
        _db.attachedDatabase,
        _db.tagDefinitions,
      );
  $$VideoTagsTableTableManager get videoTags =>
      $$VideoTagsTableTableManager(_db.attachedDatabase, _db.videoTags);
}

mixin _$VideoSummariesDaoMixin on DatabaseAccessor<AppDatabase> {
  $FoldersTable get folders => attachedDatabase.folders;
  $VideosTable get videos => attachedDatabase.videos;
  $VideoSummariesTable get videoSummaries => attachedDatabase.videoSummaries;
  VideoSummariesDaoManager get managers => VideoSummariesDaoManager(this);
}

class VideoSummariesDaoManager {
  final _$VideoSummariesDaoMixin _db;
  VideoSummariesDaoManager(this._db);
  $$FoldersTableTableManager get folders =>
      $$FoldersTableTableManager(_db.attachedDatabase, _db.folders);
  $$VideosTableTableManager get videos =>
      $$VideosTableTableManager(_db.attachedDatabase, _db.videos);
  $$VideoSummariesTableTableManager get videoSummaries =>
      $$VideoSummariesTableTableManager(
        _db.attachedDatabase,
        _db.videoSummaries,
      );
}

mixin _$VideoVersionsDaoMixin on DatabaseAccessor<AppDatabase> {
  $FoldersTable get folders => attachedDatabase.folders;
  $VideosTable get videos => attachedDatabase.videos;
  $VideoVersionsTable get videoVersions => attachedDatabase.videoVersions;
  VideoVersionsDaoManager get managers => VideoVersionsDaoManager(this);
}

class VideoVersionsDaoManager {
  final _$VideoVersionsDaoMixin _db;
  VideoVersionsDaoManager(this._db);
  $$FoldersTableTableManager get folders =>
      $$FoldersTableTableManager(_db.attachedDatabase, _db.folders);
  $$VideosTableTableManager get videos =>
      $$VideosTableTableManager(_db.attachedDatabase, _db.videos);
  $$VideoVersionsTableTableManager get videoVersions =>
      $$VideoVersionsTableTableManager(_db.attachedDatabase, _db.videoVersions);
}
