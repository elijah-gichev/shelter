// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ErrorDto extends ErrorDto {
  @override
  final String? error;

  factory _$ErrorDto([void Function(ErrorDtoBuilder)? updates]) =>
      (new ErrorDtoBuilder()..update(updates))._build();

  _$ErrorDto._({this.error}) : super._();

  @override
  ErrorDto rebuild(void Function(ErrorDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ErrorDtoBuilder toBuilder() => new ErrorDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ErrorDto && error == other.error;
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
    return (newBuiltValueToStringHelper(r'ErrorDto')..add('error', error))
        .toString();
  }
}

class ErrorDtoBuilder implements Builder<ErrorDto, ErrorDtoBuilder> {
  _$ErrorDto? _$v;

  String? _error;
  String? get error => _$this._error;
  set error(String? error) => _$this._error = error;

  ErrorDtoBuilder() {
    ErrorDto._defaults(this);
  }

  ErrorDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _error = $v.error;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ErrorDto other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ErrorDto;
  }

  @override
  void update(void Function(ErrorDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ErrorDto build() => _build();

  _$ErrorDto _build() {
    final _$result = _$v ?? new _$ErrorDto._(error: error);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
