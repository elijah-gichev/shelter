//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'poi_request_dto.g.dart';

/// Запрос POI
///
/// Properties:
/// * [date] - Дата
@BuiltValue()
abstract class PoiRequestDto implements Built<PoiRequestDto, PoiRequestDtoBuilder> {
  /// Дата
  @BuiltValueField(wireName: r'date')
  DateTime? get date;

  PoiRequestDto._();

  factory PoiRequestDto([void updates(PoiRequestDtoBuilder b)]) = _$PoiRequestDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PoiRequestDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PoiRequestDto> get serializer => _$PoiRequestDtoSerializer();
}

class _$PoiRequestDtoSerializer implements PrimitiveSerializer<PoiRequestDto> {
  @override
  final Iterable<Type> types = const [PoiRequestDto, _$PoiRequestDto];

  @override
  final String wireName = r'PoiRequestDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PoiRequestDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.date != null) {
      yield r'date';
      yield serializers.serialize(
        object.date,
        specifiedType: const FullType(DateTime),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PoiRequestDto object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PoiRequestDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.date = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PoiRequestDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PoiRequestDtoBuilder();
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

