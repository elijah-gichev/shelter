import 'package:belgorod_shelter/src/main/data/database/database.dart';
import 'package:belgorod_shelter/src/main/domain/models/shelter.dart';
import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

@singleton
class SheltersStorage {
  SheltersStorage(this.appDatabase);

  final AppDatabase appDatabase;

  Future<bool> get exists => appDatabase.managers.sheltersTable.exists();

  Future<void> saveShelters(Iterable<Shelter> shelters) async {
    await clear();
    await appDatabase.batch((batch) {
      batch.insertAll(
        appDatabase.sheltersTable,
        shelters.map(_shelterToCompanion),
      );
    });
  }

  Future<void> saveAndUpdateShelters(Iterable<Shelter> shelters) async {
    await appDatabase.batch((batch) {
      batch.insertAllOnConflictUpdate(
        appDatabase.sheltersTable,
        shelters.map(_shelterToCompanion),
      );
    });
  }

  Future<void> deleteShelters(Iterable<Shelter> shelters) async {
    await appDatabase.batch((batch) {
      batch.deleteWhere(
        appDatabase.sheltersTable,
        (t) => t.id.isIn(shelters.map((s) => s.id)),
      );
    });
  }

  Future<Iterable<Shelter>> getActiveShelters() async {
    final allItems = await (appDatabase.select(appDatabase.sheltersTable)..where((t) => t.isActive)).get();
    return allItems.map(_sheltersTableDataToShelter);
  }

  Future<void> clear() {
    return appDatabase.delete(appDatabase.sheltersTable).go();
  }

  Shelter _sheltersTableDataToShelter(SheltersTableData sheltersTableData) {
    return Shelter(
      id: sheltersTableData.id,
      address: sheltersTableData.address,
      description: sheltersTableData.description,
      latitude: sheltersTableData.latitude,
      longitude: sheltersTableData.longitude,
      type: sheltersTableData.type,
      supplierName: sheltersTableData.supplierName,
      supplierPhone: sheltersTableData.supplierPhone,
      isActive: sheltersTableData.isActive,
    );
  }

  SheltersTableCompanion _shelterToCompanion(Shelter shelter) {
    return SheltersTableCompanion.insert(
      id: Value(shelter.id),
      latitude: shelter.latitude,
      longitude: shelter.longitude,
      type: shelter.type,
      address: shelter.address,
      description: shelter.description,
      supplierName: Value(shelter.supplierName),
      supplierPhone: Value(shelter.supplierPhone),
    );
  }
}
