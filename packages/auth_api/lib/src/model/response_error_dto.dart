//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'response_error_dto.g.dart';

/// ResponseErrorDto
///
/// Properties:
/// * [error] 
@BuiltValue()
abstract class ResponseErrorDto implements Built<ResponseErrorDto, ResponseErrorDtoBuilder> {
  @BuiltValueField(wireName: r'error')
  String? get error;

  ResponseErrorDto._();

  factory ResponseErrorDto([void updates(ResponseErrorDtoBuilder b)]) = _$ResponseErrorDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ResponseErrorDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ResponseErrorDto> get serializer => _$ResponseErrorDtoSerializer();
}

class _$ResponseErrorDtoSerializer implements PrimitiveSerializer<ResponseErrorDto> {
  @override
  final Iterable<Type> types = const [ResponseErrorDto, _$ResponseErrorDto];

  @override
  final String wireName = r'ResponseErrorDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ResponseErrorDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.error != null) {
      yield r'error';
      yield serializers.serialize(
        object.error,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ResponseErrorDto object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ResponseErrorDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'error':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.error = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ResponseErrorDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ResponseErrorDtoBuilder();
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

