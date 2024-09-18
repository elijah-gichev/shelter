// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'poi_request_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PoiRequestDto extends PoiRequestDto {
  @override
  final DateTime? date;

  factory _$PoiRequestDto([void Function(PoiRequestDtoBuilder)? updates]) =>
      (new PoiRequestDtoBuilder()..update(updates))._build();

  _$PoiRequestDto._({this.date}) : super._();

  @override
  PoiRequestDto rebuild(void Function(PoiRequestDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PoiRequestDtoBuilder toBuilder() => new PoiRequestDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PoiRequestDto && date == other.date;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PoiRequestDto')..add('date', date))
        .toString();
  }
}

class PoiRequestDtoBuilder
    implements Builder<PoiRequestDto, PoiRequestDtoBuilder> {
  _$PoiRequestDto? _$v;

  DateTime? _date;
  DateTime? get date => _$this._date;
  set date(DateTime? date) => _$this._date = date;

  PoiRequestDtoBuilder() {
    PoiRequestDto._defaults(this);
  }

  PoiRequestDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _date = $v.date;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PoiRequestDto other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$PoiRequestDto;
  }

  @override
  void update(void Function(PoiRequestDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PoiRequestDto build() => _build();

  _$PoiRequestDto _build() {
    final _$result = _$v ?? new _$PoiRequestDto._(date: date);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
