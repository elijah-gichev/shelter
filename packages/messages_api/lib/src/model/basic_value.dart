//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'basic_value.g.dart';

/// Значение базового типа (int, boolean, date и т.п.)
///
/// Properties:
/// * [value] - Значение
@BuiltValue()
abstract class BasicValue implements Built<BasicValue, BasicValueBuilder> {
  /// Значение
  @BuiltValueField(wireName: r'value')
  String? get value;

  BasicValue._();

  factory BasicValue([void updates(BasicValueBuilder b)]) = _$BasicValue;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BasicValueBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BasicValue> get serializer => _$BasicValueSerializer();
}

class _$BasicValueSerializer implements PrimitiveSerializer<BasicValue> {
  @override
  final Iterable<Type> types = const [BasicValue, _$BasicValue];

  @override
  final String wireName = r'BasicValue';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BasicValue object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.value != null) {
      yield r'value';
      yield serializers.serialize(
        object.value,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    BasicValue object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BasicValueBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'value':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.value = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BasicValue deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BasicValueBuilder();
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

