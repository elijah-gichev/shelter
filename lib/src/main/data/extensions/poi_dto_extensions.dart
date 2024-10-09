import 'package:belgorod_shelter/src/main/domain/models/shelter.dart';
import 'package:belgorod_shelter/src/main/domain/models/shelter_type.dart';
import 'package:shelters_api/shelters_api.dart';

extension PoiDtoExtensions on PoiDto {
  Shelter toShelter() {
    return Shelter(
      id: id!,
      address: address!,
      description: description!,
      latitude: lat!.toDouble(),
      longitude: lon!.toDouble(),
      isActive: active!,
      type: poiType!.toType(),
    );
  }
}

extension PoiTypeDtoExtensions on PoiTypeDto {
  ShelterType toType() {
    if (alias == 'module') {
      return ShelterType.module;
    }

    if (alias == 'auto') {
      return ShelterType.auto;
    }

    if (alias == 'vault') {
      return ShelterType.vault;
    }

    return ShelterType.module;
  }
}
