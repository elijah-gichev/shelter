import 'package:belgorod_shelter/src/core/models/result.dart';
import 'package:belgorod_shelter/src/main/domain/repositories/shelters_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';

part 'shelters_state.g.dart';

@singleton
// ignore: library_private_types_in_public_api
class SheltersState = _SheltersStateBase with _$SheltersState;

abstract class _SheltersStateBase with Store {
  _SheltersStateBase(this.sheltersRepository);

  final SheltersRepository sheltersRepository;

  @action
  Future<void> loadShelters() async {
    final result = await sheltersRepository.getShelters();

    switch (result) {
      case SuccessResult(:final value):
        print(value);
        return;
      case FailedResult():
        return;
    }
  }
}
