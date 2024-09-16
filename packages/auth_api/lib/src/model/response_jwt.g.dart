// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_jwt.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ResponseJwt extends ResponseJwt {
  @override
  final String? token;

  factory _$ResponseJwt([void Function(ResponseJwtBuilder)? updates]) =>
      (new ResponseJwtBuilder()..update(updates))._build();

  _$ResponseJwt._({this.token}) : super._();

  @override
  ResponseJwt rebuild(void Function(ResponseJwtBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ResponseJwtBuilder toBuilder() => new ResponseJwtBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ResponseJwt && token == other.token;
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
    return (newBuiltValueToStringHelper(r'ResponseJwt')..add('token', token))
        .toString();
  }
}

class ResponseJwtBuilder implements Builder<ResponseJwt, ResponseJwtBuilder> {
  _$ResponseJwt? _$v;

  String? _token;
  String? get token => _$this._token;
  set token(String? token) => _$this._token = token;

  ResponseJwtBuilder() {
    ResponseJwt._defaults(this);
  }

  ResponseJwtBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _token = $v.token;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ResponseJwt other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ResponseJwt;
  }

  @override
  void update(void Function(ResponseJwtBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ResponseJwt build() => _build();

  _$ResponseJwt _build() {
    final _$result = _$v ?? new _$ResponseJwt._(token: token);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
