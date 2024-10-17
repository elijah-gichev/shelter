import 'package:belgorod_shelter/src/core/models/result.dart';
import 'package:belgorod_shelter/src/main/data/extensions/poi_dto_extensions.dart';
import 'package:belgorod_shelter/src/main/domain/models/shelter.dart';
import 'package:injectable/injectable.dart';
import 'package:shelters_api/shelters_api.dart';

@singleton
class SheltersRepository {
  const SheltersRepository(this.sheltersApi);

  final PoiControllerApi sheltersApi;

  Future<Result<List<Shelter>>> getShelters() async {
    try {
      final res = await sheltersApi.getAllPoi();

      final data = res.data!.where((s) => s.active == true).map((s) => s.toShelter()).toList();

      return SuccessResult(data);
    } catch (e, s) {
      return FailedResult(e, stackTrace: s);
    }
  }

  Future<Result<List<Shelter>>> getUpdatedShelters(DateTime date) async {
    try {
      final builder = PoiRequestDtoBuilder()..date = date.toUtc();

      final res = await sheltersApi.getAllPoiAfterDate(
        poiRequestDto: builder.build(),
      );

      final data = res.data!.where((s) => s.active == true).map((s) => s.toShelter()).toList();

      return SuccessResult(data);
    } catch (e, s) {
      return FailedResult(e, stackTrace: s);
    }
  }
}
