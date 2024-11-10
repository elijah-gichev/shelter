// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_type_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$EventTypeDto extends EventTypeDto {
  @override
  final int? id;
  @override
  final String? alias;
  @override
  final String? name;
  @override
  final int? level;

  factory _$EventTypeDto([void Function(EventTypeDtoBuilder)? updates]) =>
      (new EventTypeDtoBuilder()..update(updates))._build();

  _$EventTypeDto._({this.id, this.alias, this.name, this.level}) : super._();

  @override
  EventTypeDto rebuild(void Function(EventTypeDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  EventTypeDtoBuilder toBuilder() => new EventTypeDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is EventTypeDto &&
        id == other.id &&
        alias == other.alias &&
        name == other.name &&
        level == other.level;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, alias.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, level.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'EventTypeDto')
          ..add('id', id)
          ..add('alias', alias)
          ..add('name', name)
          ..add('level', level))
        .toString();
  }
}

class EventTypeDtoBuilder
    implements Builder<EventTypeDto, EventTypeDtoBuilder> {
  _$EventTypeDto? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _alias;
  String? get alias => _$this._alias;
  set alias(String? alias) => _$this._alias = alias;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  int? _level;
  int? get level => _$this._level;
  set level(int? level) => _$this._level = level;

  EventTypeDtoBuilder() {
    EventTypeDto._defaults(this);
  }

  EventTypeDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _alias = $v.alias;
      _name = $v.name;
      _level = $v.level;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(EventTypeDto other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$EventTypeDto;
  }

  @override
  void update(void Function(EventTypeDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  EventTypeDto build() => _build();

  _$EventTypeDto _build() {
    final _$result = _$v ??
        new _$EventTypeDto._(id: id, alias: alias, name: name, level: level);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
