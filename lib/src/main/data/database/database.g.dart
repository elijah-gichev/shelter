// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $SheltersTableTable extends SheltersTable
    with TableInfo<$SheltersTableTable, SheltersTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SheltersTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _latitudeMeta =
      const VerificationMeta('latitude');
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
      'latitude', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _longitudeMeta =
      const VerificationMeta('longitude');
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
      'longitude', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _addressMeta =
      const VerificationMeta('address');
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
      'address', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumnWithTypeConverter<ShelterType, int> type =
      GeneratedColumn<int>('type', aliasedName, false,
              type: DriftSqlType.int, requiredDuringInsert: true)
          .withConverter<ShelterType>($SheltersTableTable.$convertertype);
  @override
  List<GeneratedColumn> get $columns =>
      [id, latitude, longitude, description, address, type];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shelters_table';
  @override
  VerificationContext validateIntegrity(Insertable<SheltersTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(_latitudeMeta,
          latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta));
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(_longitudeMeta,
          longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta));
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('address')) {
      context.handle(_addressMeta,
          address.isAcceptableOrUnknown(data['address']!, _addressMeta));
    } else if (isInserting) {
      context.missing(_addressMeta);
    }
    context.handle(_typeMeta, const VerificationResult.success());
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  SheltersTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SheltersTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      latitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}latitude'])!,
      longitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}longitude'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
      address: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}address'])!,
      type: $SheltersTableTable.$convertertype.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}type'])!),
    );
  }

  @override
  $SheltersTableTable createAlias(String alias) {
    return $SheltersTableTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ShelterType, int, int> $convertertype =
      const EnumIndexConverter<ShelterType>(ShelterType.values);
}

class SheltersTableData extends DataClass
    implements Insertable<SheltersTableData> {
  final int id;
  final double latitude;
  final double longitude;
  final String description;
  final String address;
  final ShelterType type;
  const SheltersTableData(
      {required this.id,
      required this.latitude,
      required this.longitude,
      required this.description,
      required this.address,
      required this.type});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    map['description'] = Variable<String>(description);
    map['address'] = Variable<String>(address);
    {
      map['type'] =
          Variable<int>($SheltersTableTable.$convertertype.toSql(type));
    }
    return map;
  }

  SheltersTableCompanion toCompanion(bool nullToAbsent) {
    return SheltersTableCompanion(
      id: Value(id),
      latitude: Value(latitude),
      longitude: Value(longitude),
      description: Value(description),
      address: Value(address),
      type: Value(type),
    );
  }

  factory SheltersTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SheltersTableData(
      id: serializer.fromJson<int>(json['id']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      description: serializer.fromJson<String>(json['description']),
      address: serializer.fromJson<String>(json['address']),
      type: $SheltersTableTable.$convertertype
          .fromJson(serializer.fromJson<int>(json['type'])),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'description': serializer.toJson<String>(description),
      'address': serializer.toJson<String>(address),
      'type': serializer
          .toJson<int>($SheltersTableTable.$convertertype.toJson(type)),
    };
  }

  SheltersTableData copyWith(
          {int? id,
          double? latitude,
          double? longitude,
          String? description,
          String? address,
          ShelterType? type}) =>
      SheltersTableData(
        id: id ?? this.id,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
        description: description ?? this.description,
        address: address ?? this.address,
        type: type ?? this.type,
      );
  SheltersTableData copyWithCompanion(SheltersTableCompanion data) {
    return SheltersTableData(
      id: data.id.present ? data.id.value : this.id,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      description:
          data.description.present ? data.description.value : this.description,
      address: data.address.present ? data.address.value : this.address,
      type: data.type.present ? data.type.value : this.type,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SheltersTableData(')
          ..write('id: $id, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('description: $description, ')
          ..write('address: $address, ')
          ..write('type: $type')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, latitude, longitude, description, address, type);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SheltersTableData &&
          other.id == this.id &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.description == this.description &&
          other.address == this.address &&
          other.type == this.type);
}

class SheltersTableCompanion extends UpdateCompanion<SheltersTableData> {
  final Value<int> id;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<String> description;
  final Value<String> address;
  final Value<ShelterType> type;
  final Value<int> rowid;
  const SheltersTableCompanion({
    this.id = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.description = const Value.absent(),
    this.address = const Value.absent(),
    this.type = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SheltersTableCompanion.insert({
    required int id,
    required double latitude,
    required double longitude,
    required String description,
    required String address,
    required ShelterType type,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        latitude = Value(latitude),
        longitude = Value(longitude),
        description = Value(description),
        address = Value(address),
        type = Value(type);
  static Insertable<SheltersTableData> custom({
    Expression<int>? id,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? description,
    Expression<String>? address,
    Expression<int>? type,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (description != null) 'description': description,
      if (address != null) 'address': address,
      if (type != null) 'type': type,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SheltersTableCompanion copyWith(
      {Value<int>? id,
      Value<double>? latitude,
      Value<double>? longitude,
      Value<String>? description,
      Value<String>? address,
      Value<ShelterType>? type,
      Value<int>? rowid}) {
    return SheltersTableCompanion(
      id: id ?? this.id,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      description: description ?? this.description,
      address: address ?? this.address,
      type: type ?? this.type,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (type.present) {
      map['type'] =
          Variable<int>($SheltersTableTable.$convertertype.toSql(type.value));
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SheltersTableCompanion(')
          ..write('id: $id, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('description: $description, ')
          ..write('address: $address, ')
          ..write('type: $type, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SheltersTableTable sheltersTable = $SheltersTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [sheltersTable];
}

typedef $$SheltersTableTableCreateCompanionBuilder = SheltersTableCompanion
    Function({
  required int id,
  required double latitude,
  required double longitude,
  required String description,
  required String address,
  required ShelterType type,
  Value<int> rowid,
});
typedef $$SheltersTableTableUpdateCompanionBuilder = SheltersTableCompanion
    Function({
  Value<int> id,
  Value<double> latitude,
  Value<double> longitude,
  Value<String> description,
  Value<String> address,
  Value<ShelterType> type,
  Value<int> rowid,
});

class $$SheltersTableTableFilterComposer
    extends Composer<_$AppDatabase, $SheltersTableTable> {
  $$SheltersTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<ShelterType, ShelterType, int> get type =>
      $composableBuilder(
          column: $table.type,
          builder: (column) => ColumnWithTypeConverterFilters(column));
}

class $$SheltersTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SheltersTableTable> {
  $$SheltersTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));
}

class $$SheltersTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SheltersTableTable> {
  $$SheltersTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ShelterType, int> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);
}

class $$SheltersTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SheltersTableTable,
    SheltersTableData,
    $$SheltersTableTableFilterComposer,
    $$SheltersTableTableOrderingComposer,
    $$SheltersTableTableAnnotationComposer,
    $$SheltersTableTableCreateCompanionBuilder,
    $$SheltersTableTableUpdateCompanionBuilder,
    (
      SheltersTableData,
      BaseReferences<_$AppDatabase, $SheltersTableTable, SheltersTableData>
    ),
    SheltersTableData,
    PrefetchHooks Function()> {
  $$SheltersTableTableTableManager(_$AppDatabase db, $SheltersTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SheltersTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SheltersTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SheltersTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<double> latitude = const Value.absent(),
            Value<double> longitude = const Value.absent(),
            Value<String> description = const Value.absent(),
            Value<String> address = const Value.absent(),
            Value<ShelterType> type = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SheltersTableCompanion(
            id: id,
            latitude: latitude,
            longitude: longitude,
            description: description,
            address: address,
            type: type,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int id,
            required double latitude,
            required double longitude,
            required String description,
            required String address,
            required ShelterType type,
            Value<int> rowid = const Value.absent(),
          }) =>
              SheltersTableCompanion.insert(
            id: id,
            latitude: latitude,
            longitude: longitude,
            description: description,
            address: address,
            type: type,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SheltersTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SheltersTableTable,
    SheltersTableData,
    $$SheltersTableTableFilterComposer,
    $$SheltersTableTableOrderingComposer,
    $$SheltersTableTableAnnotationComposer,
    $$SheltersTableTableCreateCompanionBuilder,
    $$SheltersTableTableUpdateCompanionBuilder,
    (
      SheltersTableData,
      BaseReferences<_$AppDatabase, $SheltersTableTable, SheltersTableData>
    ),
    SheltersTableData,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SheltersTableTableTableManager get sheltersTable =>
      $$SheltersTableTableTableManager(_db, _db.sheltersTable);
}
