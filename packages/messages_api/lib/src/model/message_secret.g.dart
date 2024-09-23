// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_secret.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MessageSecret extends MessageSecret {
  @override
  final String? from;
  @override
  final String? to;
  @override
  final String? subject;
  @override
  final String? text;
  @override
  final int? length;
  @override
  final int? lifetime;

  factory _$MessageSecret([void Function(MessageSecretBuilder)? updates]) =>
      (new MessageSecretBuilder()..update(updates))._build();

  _$MessageSecret._(
      {this.from, this.to, this.subject, this.text, this.length, this.lifetime})
      : super._();

  @override
  MessageSecret rebuild(void Function(MessageSecretBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MessageSecretBuilder toBuilder() => new MessageSecretBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MessageSecret &&
        from == other.from &&
        to == other.to &&
        subject == other.subject &&
        text == other.text &&
        length == other.length &&
        lifetime == other.lifetime;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, from.hashCode);
    _$hash = $jc(_$hash, to.hashCode);
    _$hash = $jc(_$hash, subject.hashCode);
    _$hash = $jc(_$hash, text.hashCode);
    _$hash = $jc(_$hash, length.hashCode);
    _$hash = $jc(_$hash, lifetime.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MessageSecret')
          ..add('from', from)
          ..add('to', to)
          ..add('subject', subject)
          ..add('text', text)
          ..add('length', length)
          ..add('lifetime', lifetime))
        .toString();
  }
}

class MessageSecretBuilder
    implements Builder<MessageSecret, MessageSecretBuilder> {
  _$MessageSecret? _$v;

  String? _from;
  String? get from => _$this._from;
  set from(String? from) => _$this._from = from;

  String? _to;
  String? get to => _$this._to;
  set to(String? to) => _$this._to = to;

  String? _subject;
  String? get subject => _$this._subject;
  set subject(String? subject) => _$this._subject = subject;

  String? _text;
  String? get text => _$this._text;
  set text(String? text) => _$this._text = text;

  int? _length;
  int? get length => _$this._length;
  set length(int? length) => _$this._length = length;

  int? _lifetime;
  int? get lifetime => _$this._lifetime;
  set lifetime(int? lifetime) => _$this._lifetime = lifetime;

  MessageSecretBuilder() {
    MessageSecret._defaults(this);
  }

  MessageSecretBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _from = $v.from;
      _to = $v.to;
      _subject = $v.subject;
      _text = $v.text;
      _length = $v.length;
      _lifetime = $v.lifetime;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MessageSecret other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$MessageSecret;
  }

  @override
  void update(void Function(MessageSecretBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MessageSecret build() => _build();

  _$MessageSecret _build() {
    final _$result = _$v ??
        new _$MessageSecret._(
            from: from,
            to: to,
            subject: subject,
            text: text,
            length: length,
            lifetime: lifetime);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
