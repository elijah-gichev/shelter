import 'package:belgorod_shelter/src/core/models/result.dart';
import 'package:injectable/injectable.dart';
import 'package:shelters_api/shelters_api.dart';

@singleton
class SheltersRepository {
  const SheltersRepository(this.sheltersApi);

  final PoiControllerApi sheltersApi;

  Future<Result<String>> getShelters() async {
    try {
      final res = await sheltersApi.getAllPoi();
      // ignore: unused_local_variable
      final data = res.data!;

      return SuccessResult(data);
    } catch (e, s) {
      return FailedResult(e, stackTrace: s);
    }
  }
}
