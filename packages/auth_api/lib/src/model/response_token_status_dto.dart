//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'response_token_status_dto.g.dart';

/// ResponseTokenStatusDto
///
/// Properties:
/// * [status] 
@BuiltValue()
abstract class ResponseTokenStatusDto implements Built<ResponseTokenStatusDto, ResponseTokenStatusDtoBuilder> {
  @BuiltValueField(wireName: r'status')
  bool? get status;

  ResponseTokenStatusDto._();

  factory ResponseTokenStatusDto([void updates(ResponseTokenStatusDtoBuilder b)]) = _$ResponseTokenStatusDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ResponseTokenStatusDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ResponseTokenStatusDto> get serializer => _$ResponseTokenStatusDtoSerializer();
}

class _$ResponseTokenStatusDtoSerializer implements PrimitiveSerializer<ResponseTokenStatusDto> {
  @override
  final Iterable<Type> types = const [ResponseTokenStatusDto, _$ResponseTokenStatusDto];

  @override
  final String wireName = r'ResponseTokenStatusDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ResponseTokenStatusDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.status != null) {
      yield r'status';
      yield serializers.serialize(
        object.status,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ResponseTokenStatusDto object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ResponseTokenStatusDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.status = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ResponseTokenStatusDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ResponseTokenStatusDtoBuilder();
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

