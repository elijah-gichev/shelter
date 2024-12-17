//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'response_jwt_array_dto.g.dart';

/// ResponseJwtArrayDto
///
/// Properties:
/// * [tokens] 
@BuiltValue()
abstract class ResponseJwtArrayDto implements Built<ResponseJwtArrayDto, ResponseJwtArrayDtoBuilder> {
  @BuiltValueField(wireName: r'tokens')
  BuiltSet<String>? get tokens;

  ResponseJwtArrayDto._();

  factory ResponseJwtArrayDto([void updates(ResponseJwtArrayDtoBuilder b)]) = _$ResponseJwtArrayDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ResponseJwtArrayDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ResponseJwtArrayDto> get serializer => _$ResponseJwtArrayDtoSerializer();
}

class _$ResponseJwtArrayDtoSerializer implements PrimitiveSerializer<ResponseJwtArrayDto> {
  @override
  final Iterable<Type> types = const [ResponseJwtArrayDto, _$ResponseJwtArrayDto];

  @override
  final String wireName = r'ResponseJwtArrayDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ResponseJwtArrayDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.tokens != null) {
      yield r'tokens';
      yield serializers.serialize(
        object.tokens,
        specifiedType: const FullType(BuiltSet, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ResponseJwtArrayDto object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ResponseJwtArrayDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'tokens':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltSet, [FullType(String)]),
          ) as BuiltSet<String>;
          result.tokens.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ResponseJwtArrayDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ResponseJwtArrayDtoBuilder();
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

