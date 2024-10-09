// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_url_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ResponseUrlDto extends ResponseUrlDto {
  @override
  final String? url;

  factory _$ResponseUrlDto([void Function(ResponseUrlDtoBuilder)? updates]) =>
      (new ResponseUrlDtoBuilder()..update(updates))._build();

  _$ResponseUrlDto._({this.url}) : super._();

  @override
  ResponseUrlDto rebuild(void Function(ResponseUrlDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ResponseUrlDtoBuilder toBuilder() =>
      new ResponseUrlDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ResponseUrlDto && url == other.url;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, url.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ResponseUrlDto')..add('url', url))
        .toString();
  }
}

class ResponseUrlDtoBuilder
    implements Builder<ResponseUrlDto, ResponseUrlDtoBuilder> {
  _$ResponseUrlDto? _$v;

  String? _url;
  String? get url => _$this._url;
  set url(String? url) => _$this._url = url;

  ResponseUrlDtoBuilder() {
    ResponseUrlDto._defaults(this);
  }

  ResponseUrlDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _url = $v.url;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ResponseUrlDto other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ResponseUrlDto;
  }

  @override
  void update(void Function(ResponseUrlDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ResponseUrlDto build() => _build();

  _$ResponseUrlDto _build() {
    final _$result = _$v ?? new _$ResponseUrlDto._(url: url);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
