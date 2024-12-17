import 'package:belgorod_shelter/src/main/domain/models/shelter_type.dart';
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:injectable/injectable.dart';

part 'database.g.dart';

class SheltersTable extends Table {
  IntColumn get id => integer()();
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  TextColumn get description => text()();
  TextColumn get address => text()();
  IntColumn get type => intEnum<ShelterType>()();
  TextColumn get supplierName => text().withDefault(const Constant(''))();
  TextColumn get supplierPhone => text().withDefault(const Constant(''))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

@singleton
@DriftDatabase(tables: [SheltersTable])
class AppDatabase extends _$AppDatabase {
  // After generating code, this class needs to define a schemaVersion getter
  // and a constructor telling drift where the database should be stored.
  // These are described in the getting started guide: https://drift.simonbinder.eu/getting-started/#open
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (m) async {
        await m.createAll();
      },
      onUpgrade: (m, from, to) async {
        if (from < 2) {
          await m.addColumn(sheltersTable, sheltersTable.supplierName);
          await m.addColumn(sheltersTable, sheltersTable.supplierPhone);
        }

        if (from < 3) {
          await m.addColumn(sheltersTable, sheltersTable.isActive);
        }
      },
    );
  }

  static QueryExecutor _openConnection() {
    // driftDatabase from package:drift_flutter stores the database in
    // getApplicationDocumentsDirectory().
    return driftDatabase(name: 'shelters_database');
  }
}
