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
import 'package:auth_api/src/date_serializer.dart';
import 'package:auth_api/src/model/date.dart';

import 'package:auth_api/src/model/firebase_token.dart';
import 'package:auth_api/src/model/parameters_dto.dart';
import 'package:auth_api/src/model/resource_dto.dart';
import 'package:auth_api/src/model/response_error_dto.dart';
import 'package:auth_api/src/model/response_jwt_array_dto.dart';
import 'package:auth_api/src/model/response_jwt_dto.dart';
import 'package:auth_api/src/model/response_token_status_dto.dart';
import 'package:auth_api/src/model/response_url_dto.dart';

part 'serializers.g.dart';

@SerializersFor([
  FirebaseToken,
  ParametersDto,
  ResourceDto,
  ResponseErrorDto,
  ResponseJwtArrayDto,
  ResponseJwtDto,
  ResponseTokenStatusDto,
  ResponseUrlDto,
])
Serializers serializers = (_$serializers.toBuilder()
      ..add(const OneOfSerializer())
      ..add(const AnyOfSerializer())
      ..add(const DateSerializer())
      ..add(Iso8601DateTimeSerializer()))
    .build();

Serializers standardSerializers =
    (serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();
