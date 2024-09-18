// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'poi_type_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PoiTypeDto extends PoiTypeDto {
  @override
  final int? id;
  @override
  final String? alias;
  @override
  final String? title;
  @override
  final String? description;

  factory _$PoiTypeDto([void Function(PoiTypeDtoBuilder)? updates]) =>
      (new PoiTypeDtoBuilder()..update(updates))._build();

  _$PoiTypeDto._({this.id, this.alias, this.title, this.description})
      : super._();

  @override
  PoiTypeDto rebuild(void Function(PoiTypeDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PoiTypeDtoBuilder toBuilder() => new PoiTypeDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PoiTypeDto &&
        id == other.id &&
        alias == other.alias &&
        title == other.title &&
        description == other.description;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, alias.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PoiTypeDto')
          ..add('id', id)
          ..add('alias', alias)
          ..add('title', title)
          ..add('description', description))
        .toString();
  }
}

class PoiTypeDtoBuilder implements Builder<PoiTypeDto, PoiTypeDtoBuilder> {
  _$PoiTypeDto? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _alias;
  String? get alias => _$this._alias;
  set alias(String? alias) => _$this._alias = alias;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  PoiTypeDtoBuilder() {
    PoiTypeDto._defaults(this);
  }

  PoiTypeDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _alias = $v.alias;
      _title = $v.title;
      _description = $v.description;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PoiTypeDto other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$PoiTypeDto;
  }

  @override
  void update(void Function(PoiTypeDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PoiTypeDto build() => _build();

  _$PoiTypeDto _build() {
    final _$result = _$v ??
        new _$PoiTypeDto._(
            id: id, alias: alias, title: title, description: description);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
