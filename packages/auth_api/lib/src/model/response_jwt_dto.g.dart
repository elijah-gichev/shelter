// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_jwt_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ResponseJwtDto extends ResponseJwtDto {
  @override
  final String? token;

  factory _$ResponseJwtDto([void Function(ResponseJwtDtoBuilder)? updates]) =>
      (new ResponseJwtDtoBuilder()..update(updates))._build();

  _$ResponseJwtDto._({this.token}) : super._();

  @override
  ResponseJwtDto rebuild(void Function(ResponseJwtDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ResponseJwtDtoBuilder toBuilder() =>
      new ResponseJwtDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ResponseJwtDto && token == other.token;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, token.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ResponseJwtDto')..add('token', token))
        .toString();
  }
}

class ResponseJwtDtoBuilder
    implements Builder<ResponseJwtDto, ResponseJwtDtoBuilder> {
  _$ResponseJwtDto? _$v;

  String? _token;
  String? get token => _$this._token;
  set token(String? token) => _$this._token = token;

  ResponseJwtDtoBuilder() {
    ResponseJwtDto._defaults(this);
  }

  ResponseJwtDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _token = $v.token;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ResponseJwtDto other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ResponseJwtDto;
  }

  @override
  void update(void Function(ResponseJwtDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ResponseJwtDto build() => _build();

  _$ResponseJwtDto _build() {
    final _$result = _$v ?? new _$ResponseJwtDto._(token: token);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
