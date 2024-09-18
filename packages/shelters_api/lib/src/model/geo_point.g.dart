// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'geo_point.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GeoPoint extends GeoPoint {
  @override
  final double? lat;
  @override
  final double? lon;

  factory _$GeoPoint([void Function(GeoPointBuilder)? updates]) =>
      (new GeoPointBuilder()..update(updates))._build();

  _$GeoPoint._({this.lat, this.lon}) : super._();

  @override
  GeoPoint rebuild(void Function(GeoPointBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GeoPointBuilder toBuilder() => new GeoPointBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GeoPoint && lat == other.lat && lon == other.lon;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, lat.hashCode);
    _$hash = $jc(_$hash, lon.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GeoPoint')
          ..add('lat', lat)
          ..add('lon', lon))
        .toString();
  }
}

class GeoPointBuilder implements Builder<GeoPoint, GeoPointBuilder> {
  _$GeoPoint? _$v;

  double? _lat;
  double? get lat => _$this._lat;
  set lat(double? lat) => _$this._lat = lat;

  double? _lon;
  double? get lon => _$this._lon;
  set lon(double? lon) => _$this._lon = lon;

  GeoPointBuilder() {
    GeoPoint._defaults(this);
  }

  GeoPointBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _lat = $v.lat;
      _lon = $v.lon;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GeoPoint other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GeoPoint;
  }

  @override
  void update(void Function(GeoPointBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GeoPoint build() => _build();

  _$GeoPoint _build() {
    final _$result = _$v ?? new _$GeoPoint._(lat: lat, lon: lon);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
