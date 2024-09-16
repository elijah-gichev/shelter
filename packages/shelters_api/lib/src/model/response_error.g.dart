// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_error.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ResponseError extends ResponseError {
  @override
  final String? error;

  factory _$ResponseError([void Function(ResponseErrorBuilder)? updates]) =>
      (new ResponseErrorBuilder()..update(updates))._build();

  _$ResponseError._({this.error}) : super._();

  @override
  ResponseError rebuild(void Function(ResponseErrorBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ResponseErrorBuilder toBuilder() => new ResponseErrorBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ResponseError && error == other.error;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, error.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ResponseError')..add('error', error))
        .toString();
  }
}

class ResponseErrorBuilder
    implements Builder<ResponseError, ResponseErrorBuilder> {
  _$ResponseError? _$v;

  String? _error;
  String? get error => _$this._error;
  set error(String? error) => _$this._error = error;

  ResponseErrorBuilder() {
    ResponseError._defaults(this);
  }

  ResponseErrorBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _error = $v.error;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ResponseError other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ResponseError;
  }

  @override
  void update(void Function(ResponseErrorBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ResponseError build() => _build();

  _$ResponseError _build() {
    final _$result = _$v ?? new _$ResponseError._(error: error);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
