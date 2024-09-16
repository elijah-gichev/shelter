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

import 'package:shelters_api/src/model/response_error.dart';
import 'package:shelters_api/src/model/response_jwt.dart';
import 'package:shelters_api/src/model/response_token_status.dart';
import 'package:shelters_api/src/model/response_url.dart';

part 'serializers.g.dart';

@SerializersFor([
  ResponseError,
  ResponseJwt,
  ResponseTokenStatus,
  ResponseUrl,
])
Serializers serializers = (_$serializers.toBuilder()
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ResponseUrl)]),
        () => ListBuilder<ResponseUrl>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ResponseTokenStatus)]),
        () => ListBuilder<ResponseTokenStatus>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ResponseJwt)]),
        () => ListBuilder<ResponseJwt>(),
      )
      ..add(const OneOfSerializer())
      ..add(const AnyOfSerializer())
      ..add(const DateSerializer())
      ..add(Iso8601DateTimeSerializer()))
    .build();

Serializers standardSerializers =
    (serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();
