class UrlResource {
  UrlResource({
    required this.id,
    required this.url,
    required this.name,
  });

  final String? id;
  final String? url;
  final String? name;

  @override
  // ignore: avoid_equals_and_hash_code_on_mutable_classes
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is UrlResource && other.id == id && other.url == url && other.name == name;
  }

  @override
  // ignore: avoid_equals_and_hash_code_on_mutable_classes
  int get hashCode => id.hashCode ^ url.hashCode ^ name.hashCode;
}
