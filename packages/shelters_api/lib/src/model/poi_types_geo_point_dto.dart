//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:shelters_api/src/model/poi_type_dto.dart';
import 'package:built_collection/built_collection.dart';
import 'package:shelters_api/src/model/geo_point.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'poi_types_geo_point_dto.g.dart';

/// Запрос POI заданных типов рядом с укзанным местоположением
///
/// Properties:
/// * [poiTypes] - Список типов POI
/// * [geoPoint] 
@BuiltValue()
abstract class PoiTypesGeoPointDto implements Built<PoiTypesGeoPointDto, PoiTypesGeoPointDtoBuilder> {
  /// Список типов POI
  @BuiltValueField(wireName: r'poiTypes')
  BuiltList<PoiTypeDto>? get poiTypes;

  @BuiltValueField(wireName: r'geoPoint')
  GeoPoint? get geoPoint;

  PoiTypesGeoPointDto._();

  factory PoiTypesGeoPointDto([void updates(PoiTypesGeoPointDtoBuilder b)]) = _$PoiTypesGeoPointDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PoiTypesGeoPointDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PoiTypesGeoPointDto> get serializer => _$PoiTypesGeoPointDtoSerializer();
}

class _$PoiTypesGeoPointDtoSerializer implements PrimitiveSerializer<PoiTypesGeoPointDto> {
  @override
  final Iterable<Type> types = const [PoiTypesGeoPointDto, _$PoiTypesGeoPointDto];

  @override
  final String wireName = r'PoiTypesGeoPointDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PoiTypesGeoPointDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.poiTypes != null) {
      yield r'poiTypes';
      yield serializers.serialize(
        object.poiTypes,
        specifiedType: const FullType(BuiltList, [FullType(PoiTypeDto)]),
      );
    }
    if (object.geoPoint != null) {
      yield r'geoPoint';
      yield serializers.serialize(
        object.geoPoint,
        specifiedType: const FullType(GeoPoint),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PoiTypesGeoPointDto object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PoiTypesGeoPointDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'poiTypes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(PoiTypeDto)]),
          ) as BuiltList<PoiTypeDto>;
          result.poiTypes.replace(valueDes);
          break;
        case r'geoPoint':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(GeoPoint),
          ) as GeoPoint;
          result.geoPoint.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PoiTypesGeoPointDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PoiTypesGeoPointDtoBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}

