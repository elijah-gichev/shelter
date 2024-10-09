//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'response_jwt_dto.g.dart';

/// ResponseJwtDto
///
/// Properties:
/// * [token] 
@BuiltValue()
abstract class ResponseJwtDto implements Built<ResponseJwtDto, ResponseJwtDtoBuilder> {
  @BuiltValueField(wireName: r'token')
  String? get token;

  ResponseJwtDto._();

  factory ResponseJwtDto([void updates(ResponseJwtDtoBuilder b)]) = _$ResponseJwtDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ResponseJwtDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ResponseJwtDto> get serializer => _$ResponseJwtDtoSerializer();
}

class _$ResponseJwtDtoSerializer implements PrimitiveSerializer<ResponseJwtDto> {
  @override
  final Iterable<Type> types = const [ResponseJwtDto, _$ResponseJwtDto];

  @override
  final String wireName = r'ResponseJwtDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ResponseJwtDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.token != null) {
      yield r'token';
      yield serializers.serialize(
        object.token,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ResponseJwtDto object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ResponseJwtDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'token':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.token = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ResponseJwtDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ResponseJwtDtoBuilder();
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

