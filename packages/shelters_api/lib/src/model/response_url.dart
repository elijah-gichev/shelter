//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'response_url.g.dart';

/// ResponseUrl
///
/// Properties:
/// * [url] 
@BuiltValue()
abstract class ResponseUrl implements Built<ResponseUrl, ResponseUrlBuilder> {
  @BuiltValueField(wireName: r'url')
  String? get url;

  ResponseUrl._();

  factory ResponseUrl([void updates(ResponseUrlBuilder b)]) = _$ResponseUrl;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ResponseUrlBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ResponseUrl> get serializer => _$ResponseUrlSerializer();
}

class _$ResponseUrlSerializer implements PrimitiveSerializer<ResponseUrl> {
  @override
  final Iterable<Type> types = const [ResponseUrl, _$ResponseUrl];

  @override
  final String wireName = r'ResponseUrl';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ResponseUrl object, {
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
    ResponseUrl object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ResponseUrlBuilder result,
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
  ResponseUrl deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ResponseUrlBuilder();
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

