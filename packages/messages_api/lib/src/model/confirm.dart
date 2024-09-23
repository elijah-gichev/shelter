//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'confirm.g.dart';

/// Подтверждение
///
/// Properties:
/// * [identifier] - Уникальный идентификатор пользователя (телефон или email)
/// * [secret] - Код подтверждения
@BuiltValue()
abstract class Confirm implements Built<Confirm, ConfirmBuilder> {
  /// Уникальный идентификатор пользователя (телефон или email)
  @BuiltValueField(wireName: r'identifier')
  String? get identifier;

  /// Код подтверждения
  @BuiltValueField(wireName: r'secret')
  String? get secret;

  Confirm._();

  factory Confirm([void updates(ConfirmBuilder b)]) = _$Confirm;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ConfirmBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Confirm> get serializer => _$ConfirmSerializer();
}

class _$ConfirmSerializer implements PrimitiveSerializer<Confirm> {
  @override
  final Iterable<Type> types = const [Confirm, _$Confirm];

  @override
  final String wireName = r'Confirm';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Confirm object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.identifier != null) {
      yield r'identifier';
      yield serializers.serialize(
        object.identifier,
        specifiedType: const FullType(String),
      );
    }
    if (object.secret != null) {
      yield r'secret';
      yield serializers.serialize(
        object.secret,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    Confirm object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ConfirmBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'identifier':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.identifier = valueDes;
          break;
        case r'secret':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.secret = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Confirm deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ConfirmBuilder();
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

