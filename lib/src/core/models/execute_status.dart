/// Execution status model
enum ExecuteStatus {
  failed(),
  loading(),
  success(),
  undefined();

  bool get isFailed => this == failed;

  bool get isSuccess => this == success;

  bool get isLoading => this == loading;
}
