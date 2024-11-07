//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'parameters_dto.g.dart';

/// ParametersDto
///
/// Properties:
/// * [supportBotUrl] 
/// * [softUpdateVer] 
/// * [forceUpdateVer] 
/// * [licenseUrl] 
@BuiltValue()
abstract class ParametersDto implements Built<ParametersDto, ParametersDtoBuilder> {
  @BuiltValueField(wireName: r'supportBotUrl')
  String? get supportBotUrl;

  @BuiltValueField(wireName: r'softUpdateVer')
  String? get softUpdateVer;

  @BuiltValueField(wireName: r'forceUpdateVer')
  String? get forceUpdateVer;

  @BuiltValueField(wireName: r'licenseUrl')
  String? get licenseUrl;

  ParametersDto._();

  factory ParametersDto([void updates(ParametersDtoBuilder b)]) = _$ParametersDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ParametersDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ParametersDto> get serializer => _$ParametersDtoSerializer();
}

class _$ParametersDtoSerializer implements PrimitiveSerializer<ParametersDto> {
  @override
  final Iterable<Type> types = const [ParametersDto, _$ParametersDto];

  @override
  final String wireName = r'ParametersDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ParametersDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.supportBotUrl != null) {
      yield r'supportBotUrl';
      yield serializers.serialize(
        object.supportBotUrl,
        specifiedType: const FullType(String),
      );
    }
    if (object.softUpdateVer != null) {
      yield r'softUpdateVer';
      yield serializers.serialize(
        object.softUpdateVer,
        specifiedType: const FullType(String),
      );
    }
    if (object.forceUpdateVer != null) {
      yield r'forceUpdateVer';
      yield serializers.serialize(
        object.forceUpdateVer,
        specifiedType: const FullType(String),
      );
    }
    if (object.licenseUrl != null) {
      yield r'licenseUrl';
      yield serializers.serialize(
        object.licenseUrl,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ParametersDto object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ParametersDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'supportBotUrl':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.supportBotUrl = valueDes;
          break;
        case r'softUpdateVer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.softUpdateVer = valueDes;
          break;
        case r'forceUpdateVer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.forceUpdateVer = valueDes;
          break;
        case r'licenseUrl':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.licenseUrl = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ParametersDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ParametersDtoBuilder();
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

