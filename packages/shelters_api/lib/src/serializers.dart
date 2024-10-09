//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_import

import 'package:one_of_serializer/any_of_serializer.dart';
import 'package:one_of_serializer/one_of_serializer.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';
import 'package:built_value/iso_8601_date_time_serializer.dart';
import 'package:shelters_api/src/date_serializer.dart';
import 'package:shelters_api/src/model/date.dart';

import 'package:shelters_api/src/model/exception.dart';
import 'package:shelters_api/src/model/geo_point.dart';
import 'package:shelters_api/src/model/poi_dto.dart';
import 'package:shelters_api/src/model/poi_request_dto.dart';
import 'package:shelters_api/src/model/poi_type_dto.dart';
import 'package:shelters_api/src/model/poi_types_geo_point_dto.dart';
import 'package:shelters_api/src/model/supplier_dto.dart';

part 'serializers.g.dart';

@SerializersFor([
  Exception,
  GeoPoint,
  PoiDto,
  PoiRequestDto,
  PoiTypeDto,
  PoiTypesGeoPointDto,
  SupplierDto,
])
Serializers serializers = (_$serializers.toBuilder()
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(PoiTypeDto)]),
        () => ListBuilder<PoiTypeDto>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(PoiDto)]),
        () => ListBuilder<PoiDto>(),
      )
      ..add(const OneOfSerializer())
      ..add(const AnyOfSerializer())
      ..add(const DateSerializer())
      ..add(Iso8601DateTimeSerializer()))
    .build();

Serializers standardSerializers =
    (serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();
