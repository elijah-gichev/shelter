// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$EventDto extends EventDto {
  @override
  final int? id;
  @override
  final DateTime? begDate;
  @override
  final DateTime? endDate;
  @override
  final String? title;
  @override
  final String? message;
  @override
  final String? region;
  @override
  final EventTypeDto? eventType;

  factory _$EventDto([void Function(EventDtoBuilder)? updates]) =>
      (new EventDtoBuilder()..update(updates))._build();

  _$EventDto._(
      {this.id,
      this.begDate,
      this.endDate,
      this.title,
      this.message,
      this.region,
      this.eventType})
      : super._();

  @override
  EventDto rebuild(void Function(EventDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  EventDtoBuilder toBuilder() => new EventDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is EventDto &&
        id == other.id &&
        begDate == other.begDate &&
        endDate == other.endDate &&
        title == other.title &&
        message == other.message &&
        region == other.region &&
        eventType == other.eventType;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, begDate.hashCode);
    _$hash = $jc(_$hash, endDate.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jc(_$hash, region.hashCode);
    _$hash = $jc(_$hash, eventType.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'EventDto')
          ..add('id', id)
          ..add('begDate', begDate)
          ..add('endDate', endDate)
          ..add('title', title)
          ..add('message', message)
          ..add('region', region)
          ..add('eventType', eventType))
        .toString();
  }
}

class EventDtoBuilder implements Builder<EventDto, EventDtoBuilder> {
  _$EventDto? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  DateTime? _begDate;
  DateTime? get begDate => _$this._begDate;
  set begDate(DateTime? begDate) => _$this._begDate = begDate;

  DateTime? _endDate;
  DateTime? get endDate => _$this._endDate;
  set endDate(DateTime? endDate) => _$this._endDate = endDate;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  String? _region;
  String? get region => _$this._region;
  set region(String? region) => _$this._region = region;

  EventTypeDtoBuilder? _eventType;
  EventTypeDtoBuilder get eventType =>
      _$this._eventType ??= new EventTypeDtoBuilder();
  set eventType(EventTypeDtoBuilder? eventType) =>
      _$this._eventType = eventType;

  EventDtoBuilder() {
    EventDto._defaults(this);
  }

  EventDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _begDate = $v.begDate;
      _endDate = $v.endDate;
      _title = $v.title;
      _message = $v.message;
      _region = $v.region;
      _eventType = $v.eventType?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(EventDto other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$EventDto;
  }

  @override
  void update(void Function(EventDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  EventDto build() => _build();

  _$EventDto _build() {
    _$EventDto _$result;
    try {
      _$result = _$v ??
          new _$EventDto._(
              id: id,
              begDate: begDate,
              endDate: endDate,
              title: title,
              message: message,
              region: region,
              eventType: _eventType?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'eventType';
        _eventType?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'EventDto', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
