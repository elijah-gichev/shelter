//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'response_url_dto.g.dart';

/// ResponseUrlDto
///
/// Properties:
/// * [url] 
@BuiltValue()
abstract class ResponseUrlDto implements Built<ResponseUrlDto, ResponseUrlDtoBuilder> {
  @BuiltValueField(wireName: r'url')
  String? get url;

  ResponseUrlDto._();

  factory ResponseUrlDto([void updates(ResponseUrlDtoBuilder b)]) = _$ResponseUrlDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ResponseUrlDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ResponseUrlDto> get serializer => _$ResponseUrlDtoSerializer();
}

class _$ResponseUrlDtoSerializer implements PrimitiveSerializer<ResponseUrlDto> {
  @override
  final Iterable<Type> types = const [ResponseUrlDto, _$ResponseUrlDto];

  @override
  final String wireName = r'ResponseUrlDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ResponseUrlDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.url != null) {
      yield r'url';
      yield serializers.serialize(
        object.url,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ResponseUrlDto object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ResponseUrlDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.url = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ResponseUrlDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ResponseUrlDtoBuilder();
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

