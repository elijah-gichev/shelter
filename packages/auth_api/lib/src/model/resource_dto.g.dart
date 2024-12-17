// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resource_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ResourceDto extends ResourceDto {
  @override
  final String? id;
  @override
  final String? name;
  @override
  final String? url;

  factory _$ResourceDto([void Function(ResourceDtoBuilder)? updates]) =>
      (new ResourceDtoBuilder()..update(updates))._build();

  _$ResourceDto._({this.id, this.name, this.url}) : super._();

  @override
  ResourceDto rebuild(void Function(ResourceDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ResourceDtoBuilder toBuilder() => new ResourceDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ResourceDto &&
        id == other.id &&
        name == other.name &&
        url == other.url;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, url.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ResourceDto')
          ..add('id', id)
          ..add('name', name)
          ..add('url', url))
        .toString();
  }
}

class ResourceDtoBuilder implements Builder<ResourceDto, ResourceDtoBuilder> {
  _$ResourceDto? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _url;
  String? get url => _$this._url;
  set url(String? url) => _$this._url = url;

  ResourceDtoBuilder() {
    ResourceDto._defaults(this);
  }

  ResourceDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _url = $v.url;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ResourceDto other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ResourceDto;
  }

  @override
  void update(void Function(ResourceDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ResourceDto build() => _build();

  _$ResourceDto _build() {
    final _$result = _$v ?? new _$ResourceDto._(id: id, name: name, url: url);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
