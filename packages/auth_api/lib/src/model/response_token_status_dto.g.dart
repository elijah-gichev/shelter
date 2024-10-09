// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_token_status_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ResponseTokenStatusDto extends ResponseTokenStatusDto {
  @override
  final bool? status;

  factory _$ResponseTokenStatusDto(
          [void Function(ResponseTokenStatusDtoBuilder)? updates]) =>
      (new ResponseTokenStatusDtoBuilder()..update(updates))._build();

  _$ResponseTokenStatusDto._({this.status}) : super._();

  @override
  ResponseTokenStatusDto rebuild(
          void Function(ResponseTokenStatusDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ResponseTokenStatusDtoBuilder toBuilder() =>
      new ResponseTokenStatusDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ResponseTokenStatusDto && status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ResponseTokenStatusDto')
          ..add('status', status))
        .toString();
  }
}

class ResponseTokenStatusDtoBuilder
    implements Builder<ResponseTokenStatusDto, ResponseTokenStatusDtoBuilder> {
  _$ResponseTokenStatusDto? _$v;

  bool? _status;
  bool? get status => _$this._status;
  set status(bool? status) => _$this._status = status;

  ResponseTokenStatusDtoBuilder() {
    ResponseTokenStatusDto._defaults(this);
  }

  ResponseTokenStatusDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ResponseTokenStatusDto other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ResponseTokenStatusDto;
  }

  @override
  void update(void Function(ResponseTokenStatusDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ResponseTokenStatusDto build() => _build();

  _$ResponseTokenStatusDto _build() {
    final _$result = _$v ?? new _$ResponseTokenStatusDto._(status: status);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
