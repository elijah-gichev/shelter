//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'random.g.dart';

/// Случайная последовательность
///
/// Properties:
/// * [value] - Значение
@BuiltValue()
abstract class Random implements Built<Random, RandomBuilder> {
  /// Значение
  @BuiltValueField(wireName: r'value')
  String? get value;

  Random._();

  factory Random([void updates(RandomBuilder b)]) = _$Random;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RandomBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Random> get serializer => _$RandomSerializer();
}

class _$RandomSerializer implements PrimitiveSerializer<Random> {
  @override
  final Iterable<Type> types = const [Random, _$Random];

  @override
  final String wireName = r'Random';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Random object, {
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
    Random object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RandomBuilder result,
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
  Random deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RandomBuilder();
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

