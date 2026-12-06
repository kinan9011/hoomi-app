enum OutboxOperation {
  create('create'),
  update('update'),
  delete('delete');

  const OutboxOperation(this.value);
  final String value;

  /// True for operations on an entity that already exists server-side,
  /// the ones that carry an `If-Match` version.
  bool get mutatesExisting => this != create;

  static OutboxOperation? fromValue(String value) {
    for (final op in OutboxOperation.values) {
      if (op.value == value) return op;
    }
    return null;
  }
}
