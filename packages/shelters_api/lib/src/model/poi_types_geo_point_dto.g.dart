// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'poi_types_geo_point_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PoiTypesGeoPointDto extends PoiTypesGeoPointDto {
  @override
  final BuiltList<PoiTypeDto>? poiTypes;
  @override
  final GeoPoint? geoPoint;

  factory _$PoiTypesGeoPointDto(
          [void Function(PoiTypesGeoPointDtoBuilder)? updates]) =>
      (new PoiTypesGeoPointDtoBuilder()..update(updates))._build();

  _$PoiTypesGeoPointDto._({this.poiTypes, this.geoPoint}) : super._();

  @override
  PoiTypesGeoPointDto rebuild(
          void Function(PoiTypesGeoPointDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PoiTypesGeoPointDtoBuilder toBuilder() =>
      new PoiTypesGeoPointDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PoiTypesGeoPointDto &&
        poiTypes == other.poiTypes &&
        geoPoint == other.geoPoint;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, poiTypes.hashCode);
    _$hash = $jc(_$hash, geoPoint.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PoiTypesGeoPointDto')
          ..add('poiTypes', poiTypes)
          ..add('geoPoint', geoPoint))
        .toString();
  }
}

class PoiTypesGeoPointDtoBuilder
    implements Builder<PoiTypesGeoPointDto, PoiTypesGeoPointDtoBuilder> {
  _$PoiTypesGeoPointDto? _$v;

  ListBuilder<PoiTypeDto>? _poiTypes;
  ListBuilder<PoiTypeDto> get poiTypes =>
      _$this._poiTypes ??= new ListBuilder<PoiTypeDto>();
  set poiTypes(ListBuilder<PoiTypeDto>? poiTypes) =>
      _$this._poiTypes = poiTypes;

  GeoPointBuilder? _geoPoint;
  GeoPointBuilder get geoPoint => _$this._geoPoint ??= new GeoPointBuilder();
  set geoPoint(GeoPointBuilder? geoPoint) => _$this._geoPoint = geoPoint;

  PoiTypesGeoPointDtoBuilder() {
    PoiTypesGeoPointDto._defaults(this);
  }

  PoiTypesGeoPointDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _poiTypes = $v.poiTypes?.toBuilder();
      _geoPoint = $v.geoPoint?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PoiTypesGeoPointDto other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$PoiTypesGeoPointDto;
  }

  @override
  void update(void Function(PoiTypesGeoPointDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PoiTypesGeoPointDto build() => _build();

  _$PoiTypesGeoPointDto _build() {
    _$PoiTypesGeoPointDto _$result;
    try {
      _$result = _$v ??
          new _$PoiTypesGeoPointDto._(
              poiTypes: _poiTypes?.build(), geoPoint: _geoPoint?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'poiTypes';
        _poiTypes?.build();
        _$failedField = 'geoPoint';
        _geoPoint?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'PoiTypesGeoPointDto', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
