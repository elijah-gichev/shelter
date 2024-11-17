//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'firebase_token.g.dart';

/// Токен Firebase
///
/// Properties:
/// * [firebaseToken] - Токен Firebase
/// * [pushEnabled] - Разрешить уведомления
@BuiltValue()
abstract class FirebaseToken implements Built<FirebaseToken, FirebaseTokenBuilder> {
  /// Токен Firebase
  @BuiltValueField(wireName: r'firebaseToken')
  String? get firebaseToken;

  /// Разрешить уведомления
  @BuiltValueField(wireName: r'pushEnabled')
  bool? get pushEnabled;

  FirebaseToken._();

  factory FirebaseToken([void updates(FirebaseTokenBuilder b)]) = _$FirebaseToken;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FirebaseTokenBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FirebaseToken> get serializer => _$FirebaseTokenSerializer();
}

class _$FirebaseTokenSerializer implements PrimitiveSerializer<FirebaseToken> {
  @override
  final Iterable<Type> types = const [FirebaseToken, _$FirebaseToken];

  @override
  final String wireName = r'FirebaseToken';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FirebaseToken object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.firebaseToken != null) {
      yield r'firebaseToken';
      yield serializers.serialize(
        object.firebaseToken,
        specifiedType: const FullType(String),
      );
    }
    if (object.pushEnabled != null) {
      yield r'pushEnabled';
      yield serializers.serialize(
        object.pushEnabled,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    FirebaseToken object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FirebaseTokenBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'firebaseToken':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.firebaseToken = valueDes;
          break;
        case r'pushEnabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.pushEnabled = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FirebaseToken deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FirebaseTokenBuilder();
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

