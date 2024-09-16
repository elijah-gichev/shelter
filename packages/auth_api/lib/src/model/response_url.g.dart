// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_url.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ResponseUrl extends ResponseUrl {
  @override
  final String? url;

  factory _$ResponseUrl([void Function(ResponseUrlBuilder)? updates]) =>
      (new ResponseUrlBuilder()..update(updates))._build();

  _$ResponseUrl._({this.url}) : super._();

  @override
  ResponseUrl rebuild(void Function(ResponseUrlBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ResponseUrlBuilder toBuilder() => new ResponseUrlBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ResponseUrl && url == other.url;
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
    return (newBuiltValueToStringHelper(r'ResponseUrl')..add('url', url))
        .toString();
  }
}

class ResponseUrlBuilder implements Builder<ResponseUrl, ResponseUrlBuilder> {
  _$ResponseUrl? _$v;

  String? _url;
  String? get url => _$this._url;
  set url(String? url) => _$this._url = url;

  ResponseUrlBuilder() {
    ResponseUrl._defaults(this);
  }

  ResponseUrlBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _url = $v.url;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ResponseUrl other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ResponseUrl;
  }

  @override
  void update(void Function(ResponseUrlBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ResponseUrl build() => _build();

  _$ResponseUrl _build() {
    final _$result = _$v ?? new _$ResponseUrl._(url: url);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
