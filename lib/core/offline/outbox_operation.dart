enum OutboxOperation {
  create('create'),
  update('update'),
  delete('delete');

  const OutboxOperation(this.value);
  final String value;

  static OutboxOperation? fromValue(String value) {
    for (final op in OutboxOperation.values) {
      if (op.value == value) return op;
    }
    return null;
  }
}
