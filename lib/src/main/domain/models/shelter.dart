import 'package:belgorod_shelter/src/main/domain/models/shelter_type.dart';

class Shelter {
  const Shelter({
    required this.id,
    required this.latitude,
    required this.longitude,
    required this.description,
    required this.address,
    required this.type,
    required this.supplierName,
    required this.supplierPhone,
    required this.isActive,
  });

  final int id;

  final double latitude;

  final double longitude;

  final String description;

  final String address;

  final ShelterType type;

  final String supplierName;

  final String supplierPhone;

  final bool isActive;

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
        other.type == type &&
        other.supplierName == supplierName &&
        other.supplierPhone == supplierPhone;
  }

  @override
  // ignore: avoid_equals_and_hash_code_on_mutable_classes
  int get hashCode {
    return id.hashCode ^ latitude.hashCode ^ longitude.hashCode ^ description.hashCode ^ address.hashCode ^ type.hashCode ^ supplierName.hashCode ^ supplierPhone.hashCode;
  }
}
