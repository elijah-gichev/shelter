// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_error_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ResponseErrorDto extends ResponseErrorDto {
  @override
  final String? error;

  factory _$ResponseErrorDto(
          [void Function(ResponseErrorDtoBuilder)? updates]) =>
      (new ResponseErrorDtoBuilder()..update(updates))._build();

  _$ResponseErrorDto._({this.error}) : super._();

  @override
  ResponseErrorDto rebuild(void Function(ResponseErrorDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ResponseErrorDtoBuilder toBuilder() =>
      new ResponseErrorDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ResponseErrorDto && error == other.error;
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
    return (newBuiltValueToStringHelper(r'ResponseErrorDto')
          ..add('error', error))
        .toString();
  }
}

class ResponseErrorDtoBuilder
    implements Builder<ResponseErrorDto, ResponseErrorDtoBuilder> {
  _$ResponseErrorDto? _$v;

  String? _error;
  String? get error => _$this._error;
  set error(String? error) => _$this._error = error;

  ResponseErrorDtoBuilder() {
    ResponseErrorDto._defaults(this);
  }

  ResponseErrorDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _error = $v.error;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ResponseErrorDto other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ResponseErrorDto;
  }

  @override
  void update(void Function(ResponseErrorDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ResponseErrorDto build() => _build();

  _$ResponseErrorDto _build() {
    final _$result = _$v ?? new _$ResponseErrorDto._(error: error);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
