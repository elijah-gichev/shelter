import 'package:belgorod_shelter/src/main/domain/models/shelter_type.dart';

class Shelter {
  const Shelter({
    required this.id,
    required this.latitude,
    required this.longitude,
    required this.description,
    required this.address,
    required this.isActive,
    required this.type,
  });

  final int id;

  final double latitude;

  final double longitude;

  final String description;

  final String address;

  final bool isActive;

  final ShelterType type;

  @override
  // ignore: avoid_equals_and_hash_code_on_mutable_classes
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Shelter &&
        other.id == id &&
        other.latitude == latitude &&
        other.longitude == longitude &&
        other.description == description &&
        other.address == address &&
        other.isActive == isActive;
  }

  @override
  // ignore: avoid_equals_and_hash_code_on_mutable_classes
  int get hashCode {
    return id.hashCode ^ latitude.hashCode ^ longitude.hashCode ^ description.hashCode ^ address.hashCode ^ isActive.hashCode;
  }
}
