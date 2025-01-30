//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:auth_api/src/model/resource_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'parameters_dto.g.dart';

/// ParametersDto
///
/// Properties:
/// * [authProvider] 
/// * [softUpdateVer] 
/// * [forceUpdateVer] 
/// * [resources] 
@BuiltValue()
abstract class ParametersDto implements Built<ParametersDto, ParametersDtoBuilder> {
  @BuiltValueField(wireName: r'authProvider')
  bool? get authProvider;

  @BuiltValueField(wireName: r'softUpdateVer')
  String? get softUpdateVer;

  @BuiltValueField(wireName: r'forceUpdateVer')
  String? get forceUpdateVer;

  @BuiltValueField(wireName: r'resources')
  BuiltSet<ResourceDto>? get resources;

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
    if (object.authProvider != null) {
      yield r'authProvider';
      yield serializers.serialize(
        object.authProvider,
        specifiedType: const FullType(bool),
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
    if (object.resources != null) {
      yield r'resources';
      yield serializers.serialize(
        object.resources,
        specifiedType: const FullType(BuiltSet, [FullType(ResourceDto)]),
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
        case r'authProvider':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.authProvider = valueDes;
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
        case r'resources':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltSet, [FullType(ResourceDto)]),
          ) as BuiltSet<ResourceDto>;
          result.resources.replace(valueDes);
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

