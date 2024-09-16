//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'response_token_status.g.dart';

/// ResponseTokenStatus
///
/// Properties:
/// * [status] 
@BuiltValue()
abstract class ResponseTokenStatus implements Built<ResponseTokenStatus, ResponseTokenStatusBuilder> {
  @BuiltValueField(wireName: r'status')
  bool? get status;

  ResponseTokenStatus._();

  factory ResponseTokenStatus([void updates(ResponseTokenStatusBuilder b)]) = _$ResponseTokenStatus;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ResponseTokenStatusBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ResponseTokenStatus> get serializer => _$ResponseTokenStatusSerializer();
}

class _$ResponseTokenStatusSerializer implements PrimitiveSerializer<ResponseTokenStatus> {
  @override
  final Iterable<Type> types = const [ResponseTokenStatus, _$ResponseTokenStatus];

  @override
  final String wireName = r'ResponseTokenStatus';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ResponseTokenStatus object, {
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
    ResponseTokenStatus object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ResponseTokenStatusBuilder result,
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
  ResponseTokenStatus deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ResponseTokenStatusBuilder();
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

