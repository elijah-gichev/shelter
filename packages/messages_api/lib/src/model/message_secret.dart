//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'message_secret.g.dart';

/// Код подтверждения
///
/// Properties:
/// * [from] - Отправитель
/// * [to] - Получатель
/// * [subject] - Тема сообщения
/// * [text] - Текст сообщения
/// * [length] - Длина кода подтверждения
/// * [lifetime] - Срок жизни подтверждения (сек.) (0-бессрочно)
@BuiltValue()
abstract class MessageSecret implements Built<MessageSecret, MessageSecretBuilder> {
  /// Отправитель
  @BuiltValueField(wireName: r'from')
  String? get from;

  /// Получатель
  @BuiltValueField(wireName: r'to')
  String? get to;

  /// Тема сообщения
  @BuiltValueField(wireName: r'subject')
  String? get subject;

  /// Текст сообщения
  @BuiltValueField(wireName: r'text')
  String? get text;

  /// Длина кода подтверждения
  @BuiltValueField(wireName: r'length')
  int? get length;

  /// Срок жизни подтверждения (сек.) (0-бессрочно)
  @BuiltValueField(wireName: r'lifetime')
  int? get lifetime;

  MessageSecret._();

  factory MessageSecret([void updates(MessageSecretBuilder b)]) = _$MessageSecret;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MessageSecretBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MessageSecret> get serializer => _$MessageSecretSerializer();
}

class _$MessageSecretSerializer implements PrimitiveSerializer<MessageSecret> {
  @override
  final Iterable<Type> types = const [MessageSecret, _$MessageSecret];

  @override
  final String wireName = r'MessageSecret';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MessageSecret object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.from != null) {
      yield r'from';
      yield serializers.serialize(
        object.from,
        specifiedType: const FullType(String),
      );
    }
    if (object.to != null) {
      yield r'to';
      yield serializers.serialize(
        object.to,
        specifiedType: const FullType(String),
      );
    }
    if (object.subject != null) {
      yield r'subject';
      yield serializers.serialize(
        object.subject,
        specifiedType: const FullType(String),
      );
    }
    if (object.text != null) {
      yield r'text';
      yield serializers.serialize(
        object.text,
        specifiedType: const FullType(String),
      );
    }
    if (object.length != null) {
      yield r'length';
      yield serializers.serialize(
        object.length,
        specifiedType: const FullType(int),
      );
    }
    if (object.lifetime != null) {
      yield r'lifetime';
      yield serializers.serialize(
        object.lifetime,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    MessageSecret object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MessageSecretBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'from':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.from = valueDes;
          break;
        case r'to':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.to = valueDes;
          break;
        case r'subject':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.subject = valueDes;
          break;
        case r'text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.text = valueDes;
          break;
        case r'length':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.length = valueDes;
          break;
        case r'lifetime':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.lifetime = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MessageSecret deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MessageSecretBuilder();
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

