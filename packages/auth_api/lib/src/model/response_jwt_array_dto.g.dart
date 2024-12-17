// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_jwt_array_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ResponseJwtArrayDto extends ResponseJwtArrayDto {
  @override
  final BuiltSet<String>? tokens;

  factory _$ResponseJwtArrayDto(
          [void Function(ResponseJwtArrayDtoBuilder)? updates]) =>
      (new ResponseJwtArrayDtoBuilder()..update(updates))._build();

  _$ResponseJwtArrayDto._({this.tokens}) : super._();

  @override
  ResponseJwtArrayDto rebuild(
          void Function(ResponseJwtArrayDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ResponseJwtArrayDtoBuilder toBuilder() =>
      new ResponseJwtArrayDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ResponseJwtArrayDto && tokens == other.tokens;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, tokens.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ResponseJwtArrayDto')
          ..add('tokens', tokens))
        .toString();
  }
}

class ResponseJwtArrayDtoBuilder
    implements Builder<ResponseJwtArrayDto, ResponseJwtArrayDtoBuilder> {
  _$ResponseJwtArrayDto? _$v;

  SetBuilder<String>? _tokens;
  SetBuilder<String> get tokens => _$this._tokens ??= new SetBuilder<String>();
  set tokens(SetBuilder<String>? tokens) => _$this._tokens = tokens;

  ResponseJwtArrayDtoBuilder() {
    ResponseJwtArrayDto._defaults(this);
  }

  ResponseJwtArrayDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _tokens = $v.tokens?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ResponseJwtArrayDto other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ResponseJwtArrayDto;
  }

  @override
  void update(void Function(ResponseJwtArrayDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ResponseJwtArrayDto build() => _build();

  _$ResponseJwtArrayDto _build() {
    _$ResponseJwtArrayDto _$result;
    try {
      _$result = _$v ?? new _$ResponseJwtArrayDto._(tokens: _tokens?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'tokens';
        _tokens?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'ResponseJwtArrayDto', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
